"""Run the native test CLI for the workspace."""

from __future__ import annotations

import subprocess
from pathlib import Path

from .paths import ROOT
from .anchor import resolve_compiler


def run_tests(
    compiler: Path | None = None, jobs: int | None = None, backend: str | None = None
) -> int:
    compiler = resolve_compiler(compiler)
    cmd = [str(compiler), "test", str(ROOT)]
    if jobs is not None:
        cmd += ["--jobs", str(jobs)]
    if backend is not None:
        cmd += ["--backend", backend]
    proc = subprocess.run(cmd, cwd=str(ROOT))
    return proc.returncode
