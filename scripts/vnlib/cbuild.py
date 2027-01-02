"""Compile the C runtime and LLVM IR compiler output with clang."""

from __future__ import annotations

from concurrent.futures import ThreadPoolExecutor
import os
from pathlib import Path
import shlex
import tempfile

from .paths import RUNTIME
from .proc import VnError, format_cmd, run

DEFAULT_OPT = "-O1"
RUNTIME_OPT = "-O2"


def cc_command() -> list[str]:
    cc = shlex.split(os.environ.get("CC", "clang"))
    if not cc:
        raise VnError("CC environment variable is empty")
    return cc


def compile_llvm(
    ll_path: Path, out: Path, *, opt: str = DEFAULT_OPT, runtime_opt: str = RUNTIME_OPT
) -> Path:
    """Compile an LLVM IR file and the C runtime into an executable at out."""
    if opt not in ("-O0", "-O1", "-O2"):
        raise VnError(f"unsupported LLVM optimization flag: {opt}")
    if runtime_opt not in ("-O0", "-O1", "-O2"):
        raise VnError(f"unsupported runtime optimization flag: {runtime_opt}")
    ll_path = Path(ll_path).resolve()
    if not ll_path.is_file():
        raise VnError(f"missing LLVM IR file: {ll_path}")
    out = Path(out).resolve()
    out.parent.mkdir(parents=True, exist_ok=True)
    cc = cc_command()
    runtime_src = RUNTIME / "vn_rt.c"

    with tempfile.TemporaryDirectory(prefix="vn-ll-") as tmp:
        tmp_dir = Path(tmp)
        gen_obj = tmp_dir / "gen.o"
        runtime_obj = tmp_dir / "vn_rt.o"
        jobs = [
            (
                "LLVM IR",
                cc
                + [opt, "-Wno-override-module", "-c", str(ll_path), "-o", str(gen_obj)],
            ),
            (
                "runtime",
                cc
                + [
                    runtime_opt,
                    "-std=gnu11",
                    "-w",
                    "-I",
                    str(RUNTIME),
                    "-c",
                    str(runtime_src),
                    "-o",
                    str(runtime_obj),
                ],
            ),
        ]

        def compile_one(job: tuple[str, list[str]]) -> None:
            label, cmd = job
            proc = run(cmd, capture=True, check=False)
            if proc.returncode != 0:
                detail = (proc.stderr or proc.stdout or "").strip()
                if detail:
                    detail = f"\n{detail}"
                raise VnError(
                    f"{label} compilation failed (exit {proc.returncode}): "
                    f"{format_cmd(cmd)}{detail}"
                )

        with ThreadPoolExecutor(max_workers=2) as pool:
            list(pool.map(compile_one, jobs))

        run(
            cc + [opt, str(gen_obj), str(runtime_obj), "-lm", "-o", str(out)],
            capture=True,
        )
    return out
