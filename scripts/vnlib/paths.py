"""Repository paths and compiler invocation defaults."""

from __future__ import annotations

from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]

COMPILER_MAIN_REL = "packages/vuna/apps/Main.vuna"
COMPILER_ROOT_REL = "packages/compiler"
STDLIB_REL = "packages/base/lib"

COMPILER_ROOT = ROOT / COMPILER_ROOT_REL
STDLIB = ROOT / STDLIB_REL
RUNTIME = ROOT / "runtime"
ANCHOR_CACHE = ROOT / ".local" / "anchor" / "vuna"
ANCHOR_BOOTSTRAP = ROOT / "bootstrap.lock"
