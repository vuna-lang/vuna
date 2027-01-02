"""Measure self-host compiler and runtime performance (time + peak RSS).

Usage: ./scripts/vn.py perf [--runs N] [--only check|emit|build|tests|selfhost|size|runtime]
"""

from __future__ import annotations

import glob
import os
import re
import sys
import time
from pathlib import Path

from .cbuild import cc_command
from .compiler import emit_llvm_command
from .paths import (
    COMPILER_MAIN_REL,
    COMPILER_ROOT_REL,
    RUNTIME,
    STDLIB_REL,
    ROOT,
)
from .proc import VnError, run
from .anchor import resolve_compiler


def anchor_bin() -> str:
    return str(resolve_compiler())


OUT = "/tmp/vn-perf-out"
BENCH_DIR = str(ROOT / "benchmarks" / "perf")


def run_rss(cmd: list[str], cwd: str = str(ROOT)) -> tuple[float, int, int]:
    t0 = time.time()
    pid = os.fork()
    if pid == 0:
        os.chdir(cwd)
        fd = os.open(os.devnull, os.O_RDWR)
        os.dup2(fd, 1)
        os.dup2(fd, 2)
        os.execvp(cmd[0], cmd)
    _, status, ru = os.wait4(pid, 0)
    return time.time() - t0, ru.ru_maxrss, status


def fmt(vals: list[float]) -> str:
    return f"{min(vals):.3f}-{max(vals):.3f} (avg {sum(vals) / len(vals):.3f})"


def run_rss_capture(
    cmd: list[str], stderr_path: str, cwd: str = str(ROOT)
) -> tuple[float, int, int]:
    """Like run_rss, but redirect stdout to /dev/null and stderr to a file."""
    t0 = time.time()
    pid = os.fork()
    if pid == 0:
        os.chdir(cwd)
        fd = os.open(os.devnull, os.O_RDWR)
        os.dup2(fd, 1)
        efd = os.open(stderr_path, os.O_WRONLY | os.O_CREAT | os.O_TRUNC, 0o600)
        os.dup2(efd, 2)
        os.execvp(cmd[0], cmd)
    _, status, ru = os.wait4(pid, 0)
    return time.time() - t0, ru.ru_maxrss, status


_VN_STATS_RE = re.compile(r"^vn_stats (.*)$", re.M)


def parse_stats(path: str) -> dict[str, int]:
    try:
        text = Path(path).read_text(encoding="utf-8", errors="replace")
    except OSError:
        return {}
    match = _VN_STATS_RE.search(text)
    if not match:
        return {}
    out: dict[str, int] = {}
    for part in match.group(1).split():
        if "=" in part:
            key, value = part.split("=", 1)
            try:
                out[key] = int(value)
            except ValueError:
                pass
    return out


def measure(name: str, cmd, runs: int) -> None:
    ts: list[float] = []
    rs: list[float] = []
    for i in range(runs):
        t, rss, status = run_rss(cmd(i))
        if status != 0:
            print(f"{name}: FAILED rc={status} (run {i})", file=sys.stderr)
        ts.append(t)
        rs.append(rss / 1024.0)
    print(f"{name}: time {fmt(ts)} sec; rss {fmt(rs)} MiB")


def measure_runtime(runs: int) -> None:
    """Build and run runtime micro-benchmarks with VN_STATS instrumentation."""
    os.makedirs(OUT, exist_ok=True)
    stats_obj = os.path.join(OUT, "vn_rt_stats.o")
    run(
        cc_command()
        + [
            "-O2",
            "-DVN_STATS",
            "-std=gnu11",
            "-w",
            "-I",
            str(RUNTIME),
            "-c",
            str(RUNTIME / "vn_rt.c"),
            "-o",
            stats_obj,
        ],
        cwd=ROOT,
        capture=True,
    )
    sources = sorted(glob.glob(os.path.join(BENCH_DIR, "*.vuna")))
    if not sources:
        raise VnError(f"no runtime benchmarks in {BENCH_DIR}")
    leaks: list[str] = []
    for src in sources:
        stem = Path(src).stem
        exe = os.path.join(OUT, f"bench-{stem}")
        gen = os.path.join(OUT, f"bench-{stem}.ll")
        err = os.path.join(OUT, f"bench-{stem}.stats")
        if os.path.exists(gen):
            os.remove(gen)
        run(
            [
                anchor_bin(),
                "build",
                src,
                "-o",
                exe,
                "--emit-llvm",
                gen,
                "--stdlib",
                STDLIB_REL,
                "--runtime",
                str(RUNTIME),
                "--runtime-obj",
                stats_obj,
            ],
            cwd=ROOT,
            capture=True,
        )
        ts: list[float] = []
        rs: list[float] = []
        stats: dict[str, int] = {}
        for i in range(runs):
            t, rss, status = run_rss_capture([exe], err)
            if status != 0:
                raise VnError(f"runtime benchmark {stem} failed (rc={status})")
            ts.append(t)
            rs.append(rss / 1024.0)
            stats = parse_stats(err)
        line = f"runtime/{stem}: time {fmt(ts)} sec; rss {fmt(rs)} MiB"
        if stats:
            line += (
                f"; alloc={stats.get('malloc_calls', 0)}"
                f" free={stats.get('free_calls', 0)}"
                f" retain={stats.get('retains', 0)}"
                f" release={stats.get('releases', 0)}"
                f" peak_live={stats.get('peak_live_bytes', 0)} B"
                f" handles={stats.get('handles_finished', 0)}"
                f" conts_live={stats.get('conts_live', 0)}"
                f" stacks_live={stats.get('handler_stacks_live', 0)}"
            )
            checks = {
                "conts_live": stats.get("conts_live", 0),
                "handler_stacks_live": stats.get("handler_stacks_live", 0),
                "handler_stack_bytes_live": stats.get("handler_stack_bytes_live", 0),
                "handles_unfinished": (
                    stats.get("handles_started", 0) - stats.get("handles_finished", 0)
                ),
            }
            bad = {k: v for k, v in checks.items() if v != 0}
            if bad:
                leaks.append(
                    f"runtime/{stem}: " + ", ".join(f"{k}={v}" for k, v in bad.items())
                )
        print(line)
    if leaks:
        raise VnError("runtime resource leak checks failed:\n" + "\n".join(leaks))


def measure_perf(runs: int = 3, only: str | None = None) -> int:
    def want(k: str) -> bool:
        return only is None or only == k

    if want("check"):

        def check_file_cmd(i: int) -> list[str]:
            return [
                anchor_bin(),
                "check",
                COMPILER_MAIN_REL,
                "--root",
                COMPILER_ROOT_REL,
                "--stdlib",
                STDLIB_REL,
            ]

        def check_dir_cmd(i: int) -> list[str]:
            return [
                anchor_bin(),
                "check",
                COMPILER_ROOT_REL,
                "--root",
                COMPILER_ROOT_REL,
                "--stdlib",
                STDLIB_REL,
            ]

        measure("check compiler (file, full import closure)", check_file_cmd, runs)
        measure("check compiler (directory, all .vuna)", check_dir_cmd, runs)

    if want("emit"):

        def emit_cmd(i: int) -> list[str]:
            out = os.path.join(OUT, f"emit{i}.ll")
            os.makedirs(OUT, exist_ok=True)
            return emit_llvm_command(anchor_bin(), Path(out))

        measure("emit-llvm default", emit_cmd, runs)

    if want("build"):

        def build_cmd(i: int) -> list[str]:
            os.makedirs(OUT, exist_ok=True)
            return [
                anchor_bin(),
                "build",
                COMPILER_MAIN_REL,
                "-o",
                os.path.join(OUT, f"seedbin{i}"),
                "--root",
                COMPILER_ROOT_REL,
                "--stdlib",
                STDLIB_REL,
            ]

        measure("build default (llvm + clang)", build_cmd, runs)

    if want("tests"):
        vn_py = str(ROOT / "scripts" / "vn.py")
        measure("vn.py test", lambda i: [sys.executable, vn_py, "test"], runs)

    if want("selfhost"):
        vn_py = str(ROOT / "scripts" / "vn.py")
        measure(
            "vn.py check-selfhost",
            lambda i: [sys.executable, vn_py, "check-selfhost"],
            runs,
        )

    if want("runtime"):
        measure_runtime(runs)

    if want("size"):
        print(f"anchor compiler: {anchor_bin()} (bootstrap.lock)")
        for rel in [
            "packages/vuna/apps/Main.vuna",
            "packages/compiler-core/lib/Compiler/Core/Types.vuna",
            "packages/compiler-core/lib/Compiler/Core/Infer.vuna",
            "packages/base/lib/Base/Prelude.vuna",
        ]:
            fp = os.path.join(str(ROOT), rel)
            data = open(fp, "rb").read()
            print(f"{rel}: {len(data)} bytes, {len(data.splitlines())} lines")
    return 0
