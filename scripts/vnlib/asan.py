"""Build and run runtime stress programs with ASan/UBSan/LSan."""

from __future__ import annotations

import os
from pathlib import Path
import shutil
import tempfile

from .cbuild import cc_command
from .anchor import resolve_compiler
from .paths import ROOT, RUNTIME, STDLIB_REL
from .proc import VnError, run

DEFAULT_PROGRAMS = [
    "packages/compiler-codegen/tests/run/effect_reclaim.vuna",
    "packages/compiler-codegen/tests/run/effect_abort_reclaim.vuna",
    "packages/compiler-codegen/tests/run/deep_release.vuna",
    "packages/compiler-codegen/tests/run/refcount.vuna",
    "packages/compiler-codegen/tests/run/map_reclaim.vuna",
    "benchmarks/perf/alloc_rc.vuna",
    "benchmarks/perf/map_churn.vuna",
    "benchmarks/perf/effect_loop.vuna",
]


def run_asan(programs: list[str] | None = None) -> int:
    compiler = resolve_compiler()
    targets = programs if programs else DEFAULT_PROGRAMS
    cc = cc_command()
    san = ["-O0", "-g", "-fsanitize=address,undefined", "-fno-omit-frame-pointer"]
    with tempfile.TemporaryDirectory(prefix="vn-asan-") as tmp:
        tmp_dir = Path(tmp)
        rt_obj = tmp_dir / "vn_rt.o"
        run(
            cc
            + san
            + [
                "-std=gnu11",
                "-w",
                "-I",
                str(RUNTIME),
                "-c",
                str(RUNTIME / "vn_rt.c"),
                "-o",
                str(rt_obj),
            ],
            cwd=ROOT,
            capture=True,
        )
        env = dict(os.environ)
        env["ASAN_OPTIONS"] = "detect_leaks=1"
        env["LSAN_OPTIONS"] = f"suppressions={RUNTIME / 'lsan.supp'}"
        env["UBSAN_OPTIONS"] = "halt_on_error=1"
        # Clang LSan matches suppressions by symbol name; without a symbolizer
        # the vn_init suppression is ignored and the static roots are reported.
        symbolizer = (
            shutil.which("llvm-symbolizer")
            or shutil.which("llvm-symbolizer-21")
            or shutil.which("llvm-symbolizer-20")
        )
        if symbolizer is not None:
            env.setdefault("ASAN_SYMBOLIZER_PATH", symbolizer)
        for rel in targets:
            src = (ROOT / rel).resolve()
            if not src.is_file():
                raise VnError(f"missing ASan target: {rel}")
            ll_path = tmp_dir / (src.stem + ".ll")
            exe = tmp_dir / src.stem
            run(
                [
                    str(compiler),
                    "emit-llvm",
                    str(src),
                    "-o",
                    str(ll_path),
                    "--stdlib",
                    STDLIB_REL,
                ],
                cwd=ROOT,
                capture=True,
            )
            run(
                cc
                + san
                + [
                    "-Wno-override-module",
                    "-I",
                    str(RUNTIME),
                    str(ll_path),
                    str(rt_obj),
                    "-lm",
                    "-o",
                    str(exe),
                ],
                cwd=ROOT,
                capture=True,
            )
            run([str(exe)], cwd=ROOT, capture=True, env=env)
            print(f"asan ok: {rel}")
    return 0
