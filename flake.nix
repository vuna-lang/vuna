{
  description = "vuna — 函数式编程语言 vuna 的编译器";

  # nixpkgs 输入跟随 nixos-26.11 分支；flake.lock 固定具体 revision。
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  # 公开只读二进制缓存：CI 推 `.#prewarm-<warm>` 工具链产物；受信用户或启用
  # `accept-flake-config` 的环境自动命中，不受信环境仍用 `cachix use vuna-lang`。
  nixConfig = {
    extra-substituters = [ "https://vuna-lang.cachix.org" ];
    extra-trusted-public-keys = [
      "vuna-lang.cachix.org-1:ev2NdpUc0g168HjFRXL5l3+7bAxULY94mHrjJt2/pb4="
    ];
    connect-timeout = 10;
  };

  # 构建图按职责拆在 nix/ 下：
  #   build/   —— flake outputs：common / packages / run-tests / outputs
  #   checks/  —— 门禁登记表 + 入口脚本 + lib/ 实现 + data/ 基线
  #   bootstrap/ —— 自举闭包断言（forbidden.txt + closure-check.sh）
  #   tools/   —— 独立开发工具（metrics / context-budget / obs）
  outputs =
    { self, nixpkgs, ... }:
    import ./nix/build/outputs.nix { inherit nixpkgs self; };
}
