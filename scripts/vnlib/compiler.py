"""Invoke the vuna compiler and compare generated LLVM artifacts."""

from __future__ import annotations

from pathlib import Path

from .paths import (
    COMPILER_MAIN_REL,
    COMPILER_ROOT_REL,
    STDLIB,
    STDLIB_REL,
    ROOT,
    RUNTIME,
)
from .proc import VnError, run


def emit_llvm_command(compiler: Path, out: Path) -> list[str]:
    return [
        str(compiler),
        "emit-llvm",
        COMPILER_MAIN_REL,
        "-o",
        str(out),
        "--root",
        COMPILER_ROOT_REL,
        "--stdlib",
        STDLIB_REL,
    ]


def emit_llvm(compiler: Path, out: Path) -> None:
    run(emit_llvm_command(compiler, out), cwd=ROOT, capture=True)


def build_command(
    compiler: Path,
    vuna: Path,
    exe: Path,
    emit_llvm_path: Path,
    root: Path,
    runtime_obj: Path,
) -> list[str]:
    return [
        str(compiler),
        "build",
        str(vuna.resolve()),
        "-o",
        str(exe),
        "--emit-llvm",
        str(emit_llvm_path),
        "--root",
        str(root.resolve()),
        "--stdlib",
        str(STDLIB),
        "--runtime",
        str(RUNTIME),
        "--runtime-obj",
        str(runtime_obj),
    ]


def assert_same_file(left: Path, right: Path, *, label: str) -> None:
    if not left.is_file():
        raise VnError(f"{label}: missing {left}")
    if not right.is_file():
        raise VnError(f"{label}: missing {right}")
    if left.read_bytes() != right.read_bytes():
        raise VnError(f"{label}: generated LLVM IR differs: {left} vs {right}")
