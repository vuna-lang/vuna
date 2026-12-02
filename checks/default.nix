# CI 门槛定义。源集合按目录命名后组合，mkCheck 用 fileset 暂存成最小工作树，
# 然后执行 checks/<name>.sh（主体脚本），并由 Nix 注入工具路径。
#
# 约定：脚本以 cwd = 仓库根布局运行，$1 是输出目录；需要 vuna 二进制的 check 用
# vunaCheck（默认注入 $VUNA），纯静态扫描用 mkCheck。
{
  pkgs,
  packages,
  ocamlTools,
  e2eTools,
  # 源的 git 根（flake `self.outPath`）：与包派生同一份，未跟踪 / 被忽略的文件不进 check。
  srcRoot,
  # 自动化工具面：CLI + 插件目录（`${automation.cli}` / `$VUNA_EXEC_PATH`）。
  automation,
}:
let
  inherit (pkgs) lib;

  inherit (packages)
    vuna-ocaml-seed
    vuna-native-seed
    vuna-ocaml-compiler
    vuna-native-compiler-with-native
    vuna-target-native
    vuna-web-cli
    vuna-lib-compiler
    ;

  repo = /. + srcRootStr;
  # 仓库内某个路径的 store 路径：所有 check 源都从 git 源取，避免本地 `.vuna` /
  # `.output` 等生成物把派生打散。
  at = rel: /. + "${srcRootStr}/${rel}";

  # `srcRoot` 是带 store 引用的字符串，不能直接与路径拼接；复制出来的子树才是依赖。
  srcRootStr = builtins.unsafeDiscardStringContext srcRoot;

  # PR 增量 suite 切片（area → 选择器）；area 词表以 pr-gates 的 area 名为准，
  # 注入给 suite runner 做 `audit/areas` 一致性检查。
  slices = import ./slices.nix;
  prGates = import ./pr-gates.nix;
  registry = builtins.fromTOML (builtins.readFile ./registry.toml);
  knownAreas = lib.concatStringsSep " " registry.meta.areas;

  # 可复用的源集合；check 处只组合，不重复写路径。
  src = {
    seed = at "seed-ocaml";
    seedNative = at "seed-native";
    compiler = at "packages/compiler";
    compilerBase = at "packages/compiler-base";
    ir = at "packages/ir";
    targetOcaml = at "packages/target-ocaml";
    targetNative = at "packages/target-native";
    targetWasm = at "packages/target-wasm";
    pluginWeb = at "packages/plugin-web";
    dev = at "packages/dev";
    base = at "packages/base";
    obs = at "packages/obs";
    testPkg = at "packages/test";
    pluginKit = at "packages/plugin-kit";
    toolchain = at "packages/toolchain";
    cli = at "packages/cli";
    http = at "packages/http";
    web = at "packages/web";
    webCli = at "packages/web-cli";
    test = at "test";
    examples = at "examples";
    docs = at "docs";
    corpus = at "packages/compiler/test/corpus";
    corpusBase = at "packages/base/test/corpus";
    corpusCli = at "packages/cli/test/corpus";
    corpusWebCli = at "packages/web-cli/test/corpus";
    codegenCorpus = at "packages/compiler/test/corpus/codegen";
    stepsCli = at "packages/cli/test/steps";
    stepsCompiler = at "packages/compiler/test/steps";
    stepsWebCli = at "packages/web-cli/test/steps";
    processBound = at "test/suite/process-bound.txt";
    manifest = at "vuna.toml";
    agents = at "AGENTS.md";
    readme = at "README.md";
    seedFiles = at "nix/seed/files.txt";
    seedRotation = at "nix/seed/rotation.txt";
    seedNativeFiles = at "nix/seed/files-native.txt";
    seedNativeRotation = at "nix/seed/rotation-native.txt";
  };

  workspace = [
    src.base
    src.obs
    src.testPkg
    src.compiler
    src.compilerBase
    src.ir
    src.targetOcaml
    src.targetNative
    src.targetWasm
    src.pluginWeb
    src.dev
    src.pluginKit
    src.toolchain
    src.cli
    src.http
    src.web
    src.webCli
    src.manifest
  ];

  testTree = workspace ++ [
    src.test
    src.examples
    # wasm 后端的执行宿主（跨后端 matrix 与 steps 通过 `$VUNA_SUITE_ROOT/wasm-host` 调用）。
    (at "wasm-host")
    # 83_vscode_grammar 的 keyword/soft-keyword 同源对拍需要这两份源文件
    # （steps 的 cwd 是 test/，路径走 $VUNA_SUITE_ROOT）。
    (at "vscode/scripts")
    (at "vscode/syntaxes")
  ];

  vscodeSrcs = [
    (at "vscode/package.json")
    (at "vscode/package-lock.json")
    (at "vscode/tsconfig.json")
    (at "vscode/src")
    (at "vscode/scripts")
    (at "vscode/dist")
    (at "vscode/syntaxes")
    (at "vscode/language-configuration.json")
    (at "vscode/snippets")
    (at "vscode/README.md")
    (at "vscode/LICENSE")
    (at "vscode/.vscodeignore")
    (at "vscode/check.sh")
    (at "vscode/dev")
  ];

  sourceOf =
    srcs:
    lib.fileset.toSource {
      root = repo;
      fileset = lib.fileset.unions srcs;
    };

  exportEnv =
    env:
    lib.concatStringsSep "\n" (
      lib.mapAttrsToList (name: value: "export ${name}=${lib.escapeShellArg value}") env
    );

  mkCheck =
    {
      name,
      srcs,
      script,
      env ? { },
      nativeBuildInputs ? [ ],
    }:
    pkgs.runCommand name
      {
        inherit nativeBuildInputs;
        # checks 不进二进制缓存：同树命中会跳过实跑，掩盖抖动。
        allowSubstitutes = false;
      }
      ''
        mkdir -p "$out"
        cp -r ${sourceOf srcs}/. .
        chmod -R u+w .
        ${exportEnv env}
        t0=$(date +%s%3N)
        sh ${script} "$out"
        t1=$(date +%s%3N)
        echo "=== check-timing name=${name} ms=$((t1 - t0))"
        touch "$out/ok"
      '';

  # 需要 vuna 二进制的 check：默认注入 CLI + 插件目录（`VUNA_EXEC_PATH`），其余环境按需追加。
  # `pkgState` 给需要在沙箱里预热的 check 用：列出的库包派生（含自身依赖闭包）的 `store/`
  # 由脚本拷进私有 `VUNA_PKG_STATE`，接口按地址命中，不必现场重跑 `vuna check`。
  # 默认空 = 现状；只有显式传的 check 会拿到 `VUNA_PKG_STATE_SEED`（派生输入不因它变化）。
  vunaCheck =
    {
      name,
      srcs,
      script,
      env ? { },
      pkgState ? [ ],
      nativeBuildInputs ? [ ],
    }:
    mkCheck {
      inherit
        name
        srcs
        script
        nativeBuildInputs
        ;
      env = {
        VUNA = "${automation.cli}/bin/vuna";
        VUNA_DEV = "${automation.dev}/bin/vuna-dev";
        VUNA_EXEC_PATH = automation.execPath;
        # 自动化没有产品捆绑包的 `<exe>/../share/vuna/wasm-host` 布局：显式给宿主路径。
        VUNA_WASM_RUNNER = "${at "wasm-host/run.mjs"}";
      }
      // lib.optionalAttrs (pkgState != [ ]) {
        VUNA_PKG_STATE_SEED = lib.concatMapStringsSep ":" (p: "${p}/store") pkgState;
      }
      // env;
    };

  # PR 增量切片：按 area 组合选择器跑同一份 suite（`slices.nix`）。
  # `VUNA_SUITE_AREAS` 是 runner `audit/areas` 的词表（area 名 ⊆ pr-gates 的 area 名）。
  sliceCheck =
    name: spec:
    vunaCheck {
      name = "vuna-tests-${name}";
      srcs = testTree;
      # 进程内 case 会写模块状态；冷 store 下并行桶写同一路径会撞原子写的 pid 级临时文件名。
      pkgState = [ vuna-lib-compiler ];
      env = {
        VUNA_SEED = "${vuna-ocaml-seed}/bin/vuna-seed";
        VUNA_TEST_AREAS = lib.concatStringsSep " " spec.areas;
        VUNA_TEST_TIERS = lib.concatStringsSep " " spec.tiers;
        VUNA_TEST_MIN_CASES = toString spec.minCases;
        VUNA_TEST_UNIT_PKGS = lib.concatStringsSep " " spec.unitTests;
        VUNA_SUITE_AREAS = knownAreas;
      };
      nativeBuildInputs = e2eTools;
      script = ./vuna-tests.sh;
    };

  # PR area smoke：在 area 切片之外再跑一小批 e2e（账本见 `data/smoke-cases.tsv`）。
  # 和切片分开成独立 check：PR 计划器按 area 并行构建；完整 e2e 仍只在 nightly 的
  # `suite` 组。`VUNA_TEST_MIN_CASES` 用账本行数做下限，case 改名 / 删除会直接失败。
  smokeCheck =
    name: spec:
    vunaCheck {
      name = "vuna-tests-smoke-${name}";
      srcs = testTree;
      # smoke 全是 e2e steps，和完整 e2e 分片共用同一份已预热包状态。
      pkgState = [ vuna-lib-compiler ];
      env = {
        VUNA_SEED = "${vuna-ocaml-seed}/bin/vuna-seed";
        VUNA_TEST_ONLY_IDS = lib.concatStringsSep " " (lib.unique spec.smokeCases);
        VUNA_TEST_TIERS = "e2e";
        VUNA_TEST_TIMEOUT = "60";
        VUNA_TEST_MIN_CASES = toString (lib.length (lib.unique spec.smokeCases));
        VUNA_TEST_UNIT_PKGS = "";
        VUNA_SUITE_AREAS = knownAreas;
        VUNA_WEB_CLI = "${vuna-web-cli}/bin/vuna-web-cli";
      };
      nativeBuildInputs = e2eTools;
      script = ./vuna-tests.sh;
    };

  # seed → stage0 → stage1 → stage2，逐字节 fixed point（alias 已并入 seed-selfhost）。
  # rotation 按需：seed 落后于源码只报告滞后，不失败；元数据在 nix/seed/rotation.txt。
  seed-selfhost = mkCheck {
    name = "vuna-ocaml-seed-selfhost";
    srcs = [
      src.seed
      src.compiler
      src.compilerBase
      src.ir
      src.targetOcaml
      src.targetNative
      src.targetWasm
      src.pluginWeb
      src.dev
      src.base
      src.obs
      src.testPkg
      src.cli
      src.pluginKit
      src.toolchain
      # 行为抽查在仓库根编译：根清单是 workspace，成员清单必须齐全。
      src.http
      src.web
      src.webCli
      src.manifest
      (at "packages/compiler/test/corpus/run/12_fact.vuna")
      (at "packages/compiler/test/corpus/dt/01_id.vuna")
      (at "nix/seed/tcb-check.sh")
      (at "nix/seed/tcb-allowlist.sh")
      (at "nix/seed/forbidden.txt")
      src.seedFiles
      src.seedRotation
    ];
    env = {
      VUNA_SEED = "${vuna-ocaml-seed}/bin/vuna-seed";
    };
    nativeBuildInputs = ocamlTools;
    script = ./seed-selfhost.sh;
  };

  # seed-native → stage0 → stage1 → stage2 的 fixed point；rotation 按需。
  seed-native-selfhost = mkCheck {
    name = "vuna-native-seed-selfhost";
    srcs = [
      src.seedNative
      src.compiler
      src.compilerBase
      src.ir
      src.targetOcaml
      src.targetNative
      src.targetWasm
      src.pluginWeb
      src.dev
      src.base
      src.obs
      src.testPkg
      src.cli
      src.pluginKit
      src.toolchain
      src.http
      src.web
      src.webCli
      src.manifest
      (at "nix/seed/tcb-check.sh")
      (at "nix/seed/tcb-allowlist.sh")
      (at "nix/seed/forbidden.txt")
      src.seedNativeFiles
      src.seedNativeRotation
    ];
    env = {
      VUNA_SEED = "${vuna-native-seed}/bin/vuna-seed";
      VUNA_TARGET_NATIVE = "${vuna-target-native}/bin";
    };
    nativeBuildInputs = [
      pkgs.stdenv.cc
      pkgs.binutils
    ];
    script = ./seed-native-selfhost.sh;
  };
in
{
  # 构建产物同时暴露为 checks：`nix flake check` 会显式构建它们。
  # 产品捆绑包 `vuna` 不在这里：自动化不为它付费，只在用户安装时构建。
  inherit
    vuna-ocaml-seed
    vuna-ocaml-compiler
    ;

  inherit seed-selfhost seed-native-selfhost;

  # 测试分两层：gate 只跑 fast+integration，e2e（steps/长 case）单独一个 derivation。
  # CI 里 gate 拆 4 片、e2e 拆 8 片（matrix 并行）；本地 `nix run .#ci -- gate|suite` 跑未分片形态。
  # suite 用 legacy 引擎（worker 子进程）：`--engine next` 的进程内并行桶会在冷包状态下
  # 并发写同一 `writeFileAtomic` 临时文件（gh#499）。
  vuna-tests-gate = vunaCheck {
    name = "vuna-tests-gate";
    srcs = testTree;
    pkgState = [ vuna-lib-compiler ];
    env = {
      VUNA_SEED = "${vuna-ocaml-seed}/bin/vuna-seed";
      VUNA_TEST_TIERS = "fast integration";
      VUNA_SUITE_AREAS = knownAreas;
      # 包内单测是独立 check，不挂在 gate 的尾巴上串行。
      VUNA_TEST_UNIT_PKGS = "";
    };
    nativeBuildInputs = e2eTools;
    script = ./vuna-tests.sh;
  };

  vuna-tests-e2e = vunaCheck {
    name = "vuna-tests-e2e";
    srcs = testTree;
    # e2e 的预热不再在沙箱里跑 `vuna check base/compiler`：直接拷库包派的包状态
    # （`vuna-lib-compiler` 含 base / compiler-base / ir / target-ocaml 的接口闭包）。
    pkgState = [ vuna-lib-compiler ];
    env = {
      VUNA_SEED = "${vuna-ocaml-seed}/bin/vuna-seed";
      VUNA_TEST_TIERS = "e2e";
      VUNA_SUITE_AREAS = knownAreas;
      VUNA_TEST_UNIT_PKGS = "";
      # 109_web_static 的 smoke 需要 web-cli 产物；`nix run .#vuna-run-tests` 已注入，
      # 派生环境必须同样提供，否则 step 拿到空路径。
      VUNA_WEB_CLI = "${vuna-web-cli}/bin/vuna-web-cli";
    };
    nativeBuildInputs = e2eTools;
    script = ./vuna-tests.sh;
  };

  # 包内单测：与 suite 解耦成独立 derivation（不随 shard 重复、不挂在 gate 尾部）。
  vuna-tests-units = vunaCheck {
    name = "vuna-tests-units";
    srcs = testTree;
    env = {
      VUNA_SEED = "${vuna-ocaml-seed}/bin/vuna-seed";
    };
    nativeBuildInputs = e2eTools;
    script = ./vuna-units.sh;
  };

  # 后端矩阵：同一份 suite 在两个非默认目标上跑它声明允许的用例
  # （`matrix = pure-cross / effect-common / effect-wasm`，见 testing.md）。
  # ocaml 由 gate 覆盖；这里只跑 fast+integration，e2e/steps 仍由 ocaml 承担。
  # wasm 的执行宿主是 Node/V8（`wasm-host/run.mjs`），即「浏览器可跑面」的行为门禁；
  # allowlist 里的条目命中且失败按 `allow` 计（不算 skip，`--strict-skips` 不抓）。
  vuna-tests-wasm = vunaCheck {
    name = "vuna-tests-wasm";
    srcs = testTree;
    env = {
      VUNA_SEED = "${vuna-ocaml-seed}/bin/vuna-seed";
      VUNA_TEST_TIERS = "fast integration";
      VUNA_SUITE_AREAS = knownAreas;
      VUNA_TEST_BACKENDS = "wasm";
      VUNA_TEST_ALLOW_FAIL = "test/suite/wasm-allow-fail.txt";
    };
    nativeBuildInputs = e2eTools;
    script = ./vuna-tests.sh;
  };

  # 浏览器可跑面：默认特性 validate 是硬门。Chromium 冒烟故意**不进** derivation：
  # `pkgs.chromium` 的闭包约 336 个路径 / 1.8 GB（命中 cache.nixos.org，但会进入每个
  # check 的输入闭包与构建期沙箱），普通 check 不背这个体积。
  # 需要跑浏览器冒烟时按 testing.md 里的命令显式给 `VUNA_CHROMIUM`（本地/夜间）。
  vuna-wasm-browser = mkCheck {
    name = "vuna-wasm-browser";
    srcs = testTree;
    env = {
      VUNA = "${automation.cli}/bin/vuna";
      VUNA_EXEC_PATH = automation.execPath;
      VUNA_WASM_RUNNER = "${at "wasm-host/run.mjs"}";
    };
    nativeBuildInputs = e2eTools;
    script = ./wasm-browser-smoke.sh;
  };

  vuna-tests-native = vunaCheck {
    name = "vuna-tests-native";
    srcs = testTree;
    env = {
      VUNA_SEED = "${vuna-ocaml-seed}/bin/vuna-seed";
      VUNA_TEST_TIERS = "fast integration";
      VUNA_SUITE_AREAS = knownAreas;
      VUNA_TEST_BACKENDS = "native";
    };
    nativeBuildInputs = e2eTools;
    script = ./vuna-tests.sh;
  };

  vuna-metrics = vunaCheck {
    name = "vuna-metrics";
    srcs = [
      src.codegenCorpus
      src.base
      (at "nix/tools/metrics.sh")
      (at "checks/data/codegen.baseline")
    ];
    script = ./vuna-metrics.sh;
  };

  # native 平台面（syscall 号 / 宿主缓冲上限 / 内核路径）的结构基线：这张表长在
  # `Runtime.vuna` 里，摊平成基线后任何平台面变化都在 diff 里显形（见 native.md §2）。
  vuna-native-surface = mkCheck {
    name = "vuna-native-surface";
    srcs = [
      src.targetNative
      (at "checks/data/native-surface.baseline")
    ];
    nativeBuildInputs = [
      pkgs.gawk
      pkgs.gnugrep
    ];
    script = ./native-surface.sh;
  };

  # native 产物（`.s` 文件集）逐字节基线：`runtime.s` 与程序无关，覆盖全部运行时
  # 函数与 syscall 站点，是纯重构（平台表数据化、符号别名归一）的零行为变化判据。
  vuna-native-artifact = vunaCheck {
    name = "vuna-native-artifact";
    srcs = [
      src.base
      (at "checks/data/native-artifact.sha")
    ];
    script = ./native-artifact.sh;
  };

  # native 分配点的边际文本成本：同一夹具跑 8 / 264 个分配点，字节斜率必须留在
  # 共享运行时叶子（`call rt_alloc16/32`）的范围内，挡「每个调用点再展开一遍
  # 检查 + 空闲链 + bump」的回归。
  vuna-native-alloc-size = vunaCheck {
    name = "vuna-native-alloc-size";
    srcs = [ src.base ];
    nativeBuildInputs = [
      pkgs.coreutils
      pkgs.findutils
    ];
    script = ./native-alloc-size.sh;
  };

  # native codegen 的增长率门槛：右深标量链与多顶层闭包各 100/400/800 档，
  # 每档在硬上限内完成且相邻档墙钟 ≤6×+5s（挡这两类形状的指数级回溯）。
  vuna-native-codegen-growth = vunaCheck {
    name = "vuna-native-codegen-growth";
    srcs = [
      src.base
      src.manifest
    ];
    nativeBuildInputs = e2eTools;
    script = ./native-codegen-growth.sh;
  };

  # native 编译器的 IR payload 稳定性（gh#296 的回归探针）：同一份输入反复编排，
  # payload 摘要必须唯一。缺陷只在特定分配形状下复现，所以必须走与门禁同一条
  # `backend-check --scope parity` 命令、共享 store/pkg-state、逐轮递增输出目录名。
  vuna-native-ir-stability = vunaCheck {
    name = "vuna-native-ir-stability";
    srcs = workspace ++ [
      src.test
      (at "wasm-host")
      (at "nix/tools/backend-check.sh")
      (at "checks/native-ir-stability.sh")
    ];
    env = {
      VUNA_ALT_NATIVE = "${vuna-native-compiler-with-native}/bin/vuna-compiler";
    };
    nativeBuildInputs = e2eTools ++ [
      vuna-native-compiler-with-native
      pkgs.bash
      pkgs.coreutils
      pkgs.jq
    ];
    script = ./native-ir-stability.sh;
  };

  # native 自举 conformance 的 PR 档：逐成员 `selfhost` + `pure_cross` 对拍。
  # 改动落在 `packages/target-native` / `packages/ir` 时由 `pr-gates` 选进 PR 计划；
  # 完整 `--scope all`（含 900+ 夹具的 corpus）留在 `native` 组，定时 / 手动跑。
  vuna-native-conformance-pr = vunaCheck {
    name = "vuna-native-conformance-pr";
    srcs = [
      src.base
      src.obs
      src.testPkg
      src.compiler
      src.compilerBase
      src.ir
      src.targetOcaml
      src.targetNative
      src.targetWasm
      src.dev
      src.pluginWeb
      src.pluginKit
      src.toolchain
      src.cli
      src.http
      src.web
      src.webCli
      src.test
      src.examples
      src.manifest
      (at "wasm-host")
      (at "nix/tools/backend-check.sh")
      (at "checks/native-conformance-pr.sh")
    ];
    env = {
      VUNA_ALT_NATIVE = "${vuna-native-compiler-with-native}/bin/vuna-compiler";
    };
    nativeBuildInputs = e2eTools ++ [
      vuna-native-compiler-with-native
      pkgs.bash
      pkgs.coreutils
      pkgs.jq
    ];
    script = ./native-conformance-pr.sh;
  };

  # native codegen 的绝对预算：同一台机器上 native 与 OCaml 目标的 codegen 比值 ≤2×。
  # 绝对秒数随编译器源码规模增长、不可跨机器比；比值可比，且能挡住「产物规模不变而
  # 耗时数量级回退」（`native.inline` 的改写预算曾按路径复制成指数级）。
  vuna-native-codegen-budget = vunaCheck {
    name = "vuna-native-codegen-budget";
    srcs = [
      src.base
      src.compiler
      src.compilerBase
      src.ir
      src.targetOcaml
      src.targetNative
      src.targetWasm
      src.dev
      src.pluginWeb
      src.obs
      src.testPkg
      src.pluginKit
      src.toolchain
      src.cli
      src.http
      src.web
      src.webCli
      src.manifest
    ];
    nativeBuildInputs = e2eTools;
    script = ./native-codegen-budget.sh;
  };

  # 编译器增长率门槛（合成 N 个同形定义，相邻档墙钟比有上界）。
  # 绝对时间不可跨机器比；增长率可比，用来挡「某次改动把线性路径退化成 n²」。
  vuna-compiler-growth = vunaCheck {
    name = "vuna-compiler-growth";
    srcs = [
      src.base
      src.manifest
    ];
    script = ./compiler-growth.sh;
  };

  # 构造子密集 + 反向依赖探针：挡「构造子/类型参数表按名字线性查」与组间定序退化。
  vuna-compiler-growth-ctor = vunaCheck {
    name = "vuna-compiler-growth-ctor";
    srcs = [
      src.base
      src.manifest
    ];
    script = ./compiler-growth-ctor.sh;
  };

  # 包路径**增量** check 的增长率门槛：单文件探针走全量精化，覆盖不到包级增量收尾
  # （globals 去重 / 写接口 / 终止性 own 判定）的 O(n²) 回归。
  vuna-compiler-growth-incremental = vunaCheck {
    name = "vuna-compiler-growth-incremental";
    srcs = [
      src.base
      src.manifest
    ];
    script = ./compiler-growth-pkg.sh;
  };

  # 前端增长率门槛：合成 2000/4000/8000 个同形定义。`fmt --check` 的 CPU 时间按相邻档
  # ≤2.5×；trace 的 `vuna.parse.lex` / `vuna.parse.syntax` 聚合了整个 base 闭包的解析
  # （固定成本 + 16MB minor heap 的回收台阶），只断言 2000→8000 的 4x 窗口 ≤8×。
  # 与 compiler-growth 互补：那边看整条 check（前端只占几个百分点），这边直接看前端读数。
  vuna-frontend-growth = vunaCheck {
    name = "vuna-frontend-growth";
    srcs = [
      src.base
      src.manifest
    ];
    nativeBuildInputs = [ pkgs.gawk ];
    script = ./frontend-growth.sh;
  };

  # 名字收集对**长中缀链**的增长率门槛：重排后的左结合链是左嵌套
  # （`((a+b)+c)+…`），按层 `append (左子结果) …` 是 O(n²)。合成 `g = 1 + 1 + …`，
  # 按 N→2N 看 `vuna.resolve.warn`（来自 trace）；真实源码链短，别的探针看不见它。
  vuna-resolve-chain-growth = vunaCheck {
    name = "vuna-resolve-chain-growth";
    srcs = [
      src.base
      src.manifest
    ];
    script = ./resolve-chain-growth.sh;
  };

  # 容器增长率门槛：HashMap / Queue / TreeMap / PriorityQueue / Sort 的合成探针，
  # 按 N→2N 只测**运行 CPU**（借 ocamlopt 出产物，不测编译）。挡「O(1)/O(log n)
  # 退化成线性/二次」（size 退回 O(n)、队列用 append、平衡树丢平衡、排序退回插入）。
  vuna-container-growth = vunaCheck {
    name = "vuna-container-growth";
    srcs = [
      src.base
      src.manifest
    ];
    script = ./container-growth.sh;
    nativeBuildInputs = e2eTools ++ [ pkgs.gawk ];
  };

  # 效应机器的**深度**增长率门槛：frames（嵌套 handler 帧 + 非尾 resume，OCaml，
  # 100k/200k/400k，相邻档 ≤3.0×）与 answer-row（handler 的答案再派发，native，
  # N=40000 单档 10s 上限）。只测运行墙钟（编译不计），挡 msUsed / 帧链一类按深度退化的
  # 形状（小尺寸版本是 effect/perf/51_eff_nested）。
  vuna-effect-machine-growth = vunaCheck {
    name = "vuna-effect-machine-growth";
    srcs = [
      src.base
      src.manifest
    ];
    script = ./effect-machine-growth.sh;
    nativeBuildInputs = e2eTools;
  };

  vuna-typecheck = vunaCheck {
    name = "vuna-typecheck";
    srcs = workspace;
    script = ./vuna-typecheck.sh;
  };

  # 带导出面的包必须一遍精化写全包接口（否则 check 静默跑两遍，依赖方回退全量）。
  vuna-single-pass = vunaCheck {
    name = "vuna-single-pass";
    srcs = [
      src.compiler
      src.compilerBase
      src.ir
      src.targetOcaml
      src.targetNative
      src.targetWasm
      src.pluginWeb
      src.dev
      src.base
      src.obs
      src.testPkg
      src.pluginKit
      src.toolchain
      src.http
      src.manifest
    ];
    script = ./vuna-single-pass.sh;
  };

  # 接口载荷必须能重算出记录里的 iface 哈希（写侧自证；漂移会让增量复用错接口）。
  vuna-iface-selftest = vunaCheck {
    name = "vuna-iface-selftest";
    srcs = [
      src.compiler
      src.compilerBase
      src.ir
      src.targetOcaml
      src.targetNative
      src.targetWasm
      src.pluginWeb
      src.dev
      src.base
      src.obs
      src.testPkg
      src.pluginKit
      src.toolchain
      src.http
      src.manifest
    ];
    script = ./vuna-iface-selftest.sh;
  };

  vuna-lint = vunaCheck {
    name = "vuna-lint";
    srcs = workspace;
    script = ./vuna-lint.sh;
  };

  vuna-fmt = vunaCheck {
    name = "vuna-fmt";
    srcs = workspace ++ [ src.examples ];
    script = ./vuna-fmt.sh;
  };

  context-budget = mkCheck {
    name = "vuna-context-budget";
    srcs = workspace ++ [
      src.docs
      src.agents
      src.readme
      (at "nix/tools/context-budget.sh")
      (at "checks/data/context.budget")
    ];
    script = ./context-budget.sh;
  };

  # VSCode 扩展的离线自检。srcs 显式列出扩展的提交文件，避免把 dev 用
  # node_modules 带进 Nix store；只校验已构建的 dist/（重新构建见 vscode/README）。
  vscode-ext = mkCheck {
    name = "vuna-vscode-ext";
    srcs = vscodeSrcs;
    nativeBuildInputs = [ pkgs.nodejs ];
    script = ./vscode-ext.sh;
  };

  # 诊断策略三件套（码覆盖 / 位置 / 文案）；实现见 checks/lib/。
  vuna-diag = vunaCheck {
    name = "vuna-diag";
    srcs = [
      src.corpus
      src.corpusBase
      src.corpusCli
      src.corpusWebCli
      src.stepsCli
      src.stepsCompiler
      src.stepsWebCli
      ./lib
      (at "checks/data/diag-coverage-allow.txt")
      (at "checks/data/diag-coverage.min")
      (at "checks/data/diag-unreachable.txt")
      (at "checks/data/diag-located.allow")
      (at "checks/data/diag-style-allow.txt")
    ];
    nativeBuildInputs = [
      pkgs.findutils
      pkgs.gnugrep
      pkgs.jq
    ];
    script = ./diag.sh;
  };

  # 静态结构守卫（诊断码 / IR 边界 / 进程绑定岛 / 隐藏效果）；实现见 checks/lib/。
  vuna-static = mkCheck {
    name = "vuna-static";
    srcs = [
      src.compiler
      src.compilerBase
      src.ir
      src.targetOcaml
      src.targetNative
      src.targetWasm
      src.pluginWeb
      src.dev
      src.cli
      src.base
      src.pluginKit
      src.toolchain
      src.webCli
      src.stepsCli
      src.stepsCompiler
      src.stepsWebCli
      src.processBound
      (at "test/suite.toml")
      (at "packages/compiler/test/suite.toml")
      (at "packages/base/test/suite.toml")
      (at "packages/cli/test/suite.toml")
      (at "packages/web-cli/test/suite.toml")
      ./lib
      (at "checks/data/eff-boundary.allowlist")
      (at "checks/data/steps-inproc.max")
      (at "checks/data/store-domains.txt")
    ];
    nativeBuildInputs = [
      pkgs.gnugrep
      pkgs.gnused
    ];
    script = ./static.sh;
  };

  # 可观测性结构门禁（`docs/reference/observability.md` §9）：关闭不产 trace；`VUNA_OBS=2`
  # 的 check 产出可被 `vuna-dev obs validate` 接受的 trace；`summarize --json` 单行且结构化；
  # 编译器自观测必须仍产出 `vuna.elab` / `vuna.codegen.check` 两个阶段跨度。
  vuna-obs-schema = vunaCheck {
    name = "vuna-obs-schema";
    srcs = [
      src.compiler
      src.compilerBase
      src.ir
      src.targetOcaml
      src.targetNative
      src.targetWasm
      src.pluginWeb
      src.dev
      src.base
    ];
    nativeBuildInputs = [
      pkgs.findutils
      pkgs.gnugrep
    ];
    script = ./vuna-obs-schema.sh;
  };

  # `#line` 注入门禁（规范 §5）：split 产物的指令是包相对 `.vuna` 路径，且 `-g` 编出的
  # 可执行文件在 DWARF `.debug_line` 里真的指向 `.vuna`（不需要 gdb/perf）。
  vuna-obs-dwarf = vunaCheck {
    name = "vuna-obs-dwarf";
    # 依赖包（vuna-base）也要可写状态目录：把 base 拷进 check 工作树，
    # 脚本里再把 VUNA_BASE / VUNA_PKG_STATE 指到可写位置。
    srcs = [
      src.codegenCorpus
      src.base
    ];
    env = {
      VUNA_BASE = "${repo}/packages/base";
    };
    nativeBuildInputs = ocamlTools ++ [
      pkgs.binutils
      pkgs.findutils
      pkgs.gnugrep
    ];
    script = ./vuna-obs-dwarf.sh;
  };

  # 关闭口径门禁（规范 §6）：`VUNA_OBS=0` 与不设观测的产物逐字节一致、关闭时不写 trace
  # 文件、生成运行时的 obs 入口都以关闭快速路径开头（不在关闭路径读时钟/分配）。
  vuna-obs-overhead = vunaCheck {
    name = "vuna-obs-overhead";
    srcs = [
      src.codegenCorpus
      src.base
      src.obs
    ];
    env = {
      VUNA_BASE = "${repo}/packages/base";
      VUNA_OBS_PKG = "${repo}/packages/obs";
    };
    nativeBuildInputs = ocamlTools ++ [
      pkgs.findutils
      pkgs.gnugrep
    ];
    script = ./vuna-obs-overhead.sh;
  };

  # flake.nix、nix/ 与 checks/ 的 Nix 文件必须与 nixfmt 输出一致。
  vuna-nix-fmt = mkCheck {
    name = "vuna-nix-fmt";
    srcs = [
      (at "flake.nix")
      (at "nix")
      (at "checks")
    ];
    nativeBuildInputs = [ pkgs.nixfmt ];
    script = ./nix-fmt.sh;
  };

  # 覆盖率账本 / 文档数字 / 切片下限的生成物一致性（#382/#383）。
  vuna-test-ledger = vunaCheck {
    name = "vuna-test-ledger";
    srcs = testTree ++ [
      (at "nix/tools/test-inventory.sh")
      (at "checks/data/area-counts.json")
      (at "checks/data/smoke-cases.tsv")
      (at "checks/registry.toml")
      (at "docs/reference/testing.md")
    ];
    nativeBuildInputs = [ pkgs.jq ];
    script = ./vuna-test-ledger.sh;
  };

  # 顶层 checks/*.sh 与 checks/registry.toml 的登记必须一一对应，防止 orphan 脚本。
  vuna-checks-inventory = mkCheck {
    name = "vuna-checks-inventory";
    srcs = [ ./. ];
    nativeBuildInputs = [ pkgs.gnugrep ];
    script = ./inventory.sh;
  };
}
// lib.mapAttrs' (name: spec: lib.nameValuePair "vuna-tests-${name}" (sliceCheck name spec)) slices
// lib.mapAttrs' (name: spec: lib.nameValuePair "vuna-tests-smoke-${name}" (smokeCheck name spec)) (
  lib.filterAttrs (_name: spec: spec.smokeCases != [ ]) slices
)
# CI 分片：每个 shard 是独立 derivation，job 之间并行；`--shard i/N` 在 runner 内按耗时
# 把选中 case 均分成 N 份，每份仍跑完整 case 集合的一部分（不是采样）。分片数量与
# 每片下限同 `checks/vuna-tests.sh` 的 `VUNA_TEST_SHARD` / `VUNA_TEST_MIN_CASES`。
# e2e 用 8 片：它的 case 总耗时是 gate 的两倍多，而单片 4 lane 的实测并行只有 ~2x
# （I/O 与进程启动吃掉一半），所以横向多开 shard（每片独占一台 4 核 runner）比在片内
# 加并发有效。
// builtins.listToAttrs (
  map (
    i:
    lib.nameValuePair "vuna-tests-gate-shard-${toString i}" (vunaCheck {
      name = "vuna-tests-gate-shard-${toString i}";
      srcs = testTree;
      pkgState = [ vuna-lib-compiler ];
      env = {
        VUNA_SEED = "${vuna-ocaml-seed}/bin/vuna-seed";
        VUNA_TEST_TIERS = "fast integration";
        VUNA_SUITE_AREAS = knownAreas;
        VUNA_TEST_SHARD = "${toString i}/4";
        VUNA_TEST_MIN_CASES = "150";
        VUNA_TEST_UNIT_PKGS = "";
      };
      nativeBuildInputs = e2eTools;
      script = ./vuna-tests.sh;
    })
  ) (lib.range 0 3)
)
// builtins.listToAttrs (
  map (
    i:
    lib.nameValuePair "vuna-tests-e2e-shard-${toString i}" (vunaCheck {
      name = "vuna-tests-e2e-shard-${toString i}";
      srcs = testTree;
      pkgState = [ vuna-lib-compiler ];
      env = {
        VUNA_SEED = "${vuna-ocaml-seed}/bin/vuna-seed";
        VUNA_TEST_TIERS = "e2e";
        VUNA_SUITE_AREAS = knownAreas;
        VUNA_TEST_SHARD = "${toString i}/8";
        VUNA_TEST_MIN_CASES = "6";
        VUNA_TEST_UNIT_PKGS = "";
        VUNA_WEB_CLI = "${vuna-web-cli}/bin/vuna-web-cli";
      };
      nativeBuildInputs = e2eTools;
      script = ./vuna-tests.sh;
    })
  ) (lib.range 0 7)
)
