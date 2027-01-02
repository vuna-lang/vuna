"""Resolve and self-host-check the bootstrap anchor (stage0 vuna binary)."""

from __future__ import annotations

import os
from pathlib import Path
import shutil
import subprocess
import tempfile

from .compiler import assert_same_file, emit_llvm
from .cbuild import compile_llvm
from .paths import ANCHOR_CACHE, ROOT
from .proc import VnError


def _nix_bin() -> str | None:
    return shutil.which("nix") or (
        "/nix/var/nix/profiles/default/bin/nix"
        if Path("/nix/var/nix/profiles/default/bin/nix").is_file()
        else None
    )


def resolve_compiler(explicit: str | Path | None = None) -> Path:
    """Return a runnable compiler binary: explicit > env > cache > nix anchor."""
    if explicit:
        path = Path(explicit).resolve()
        if not path.is_file():
            raise VnError(f"compiler not found: {path}")
        return path
    env = os.environ.get("VUNA_COMPILER") or os.environ.get("VUNA_ANCHOR_BIN")
    if env:
        path = Path(env).resolve()
        if not path.is_file():
            raise VnError(f"VUNA_COMPILER is not a file: {path}")
        return path
    cache = ANCHOR_CACHE
    if cache.is_file() and os.access(cache, os.X_OK):
        return cache
    seed_bin = ROOT / "seed" / "bin" / "vuna-seed"
    if seed_bin.is_file() and os.access(seed_bin, os.X_OK):
        return seed_bin
    nix = _nix_bin()
    if nix:
        proc = subprocess.run(
            [nix, "build", "--no-link", "--print-out-paths", ".#release-vuna"],
            cwd=str(ROOT),
            capture_output=True,
            text=True,
        )
        if proc.returncode == 0:
            out = proc.stdout.strip().splitlines()[-1:] or [""]
            cand = Path(out[0]) / "bin" / "vuna"
            if cand.is_file():
                cache.parent.mkdir(parents=True, exist_ok=True)
                shutil.copy2(cand, cache)
                cache.chmod(0o755)
                return cache
        detail = (proc.stderr or proc.stdout or "").strip()
        if detail:
            raise VnError(f"nix build .#release-vuna failed: {detail}")
    raise VnError(
        "no bootstrap anchor compiler; set VUNA_COMPILER=<path> or run under nix "
        "(nix build .#release-vuna) after bootstrap.lock is pinned"
    )


def build_seed(opt: str = "-O1") -> Path:
    """Compatibility alias: ensure a runnable anchor compiler exists."""
    return resolve_compiler()


def check_selfhost(compiler: str | Path | None = None) -> int:
    """Verify LLVM IR self-compilation fixed point and run tests with two stages."""
    from .testrunner import run_tests

    anchor = resolve_compiler(compiler)
    with tempfile.TemporaryDirectory(prefix="vn-selfhost-") as tmp:
        tmp_dir = Path(tmp)
        ir0 = tmp_dir / "stage0.ll"
        stage1 = tmp_dir / "stage1"
        ir1 = tmp_dir / "stage1.ll"
        stage2 = tmp_dir / "stage2"
        ir2 = tmp_dir / "stage2.ll"

        emit_llvm(anchor, ir0)
        compile_llvm(ir0, stage1)
        emit_llvm(stage1, ir1)
        compile_llvm(ir1, stage2)
        emit_llvm(stage2, ir2)
        assert_same_file(ir1, ir2, label="self-compile LLVM IR fixed point")
        print("self-compile LLVM IR fixed point: ok")

        for compiler_path in (stage1, stage2):
            rc = run_tests(compiler=compiler_path)
            if rc != 0:
                raise VnError(f"test suite failed with {compiler_path}")
    return 0


def update_seed() -> int:
    raise VnError(
        "seed/llvm anchor removed; anchors are updated by scripts/release/pin-bootstrap.sh after release"
    )
