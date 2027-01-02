"""Subprocess helpers with consistent diagnostics."""

from __future__ import annotations

import shlex
import subprocess
from pathlib import Path
from typing import Sequence

from .paths import ROOT


class VnError(RuntimeError):
    """A user-facing script failure."""


def format_cmd(cmd: Sequence[str | Path]) -> str:
    return " ".join(shlex.quote(str(part)) for part in cmd)


def run(
    cmd: Sequence[str | Path],
    *,
    cwd: Path = ROOT,
    capture: bool = False,
    check: bool = True,
    env: dict[str, str] | None = None,
) -> subprocess.CompletedProcess[str]:
    cmd_list = [str(part) for part in cmd]
    proc = subprocess.run(
        cmd_list,
        cwd=str(cwd),
        capture_output=capture,
        text=capture,
        env=env,
    )
    if check and proc.returncode != 0:
        detail = ""
        if capture:
            detail = (proc.stderr or proc.stdout or "").strip()
            if detail:
                detail = f"\n{detail}"
        raise VnError(
            f"command failed (exit {proc.returncode}): {format_cmd(cmd_list)}{detail}"
        )
    return proc
