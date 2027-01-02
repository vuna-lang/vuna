#!/usr/bin/env python3
"""Repository management CLI for vuna-next.

Commands:
  anchor            Print the resolved bootstrap anchor compiler path
  check-selfhost    Verify LLVM IR fixed points and run tests with stage1/stage2
  test              Run the test suite (default: bootstrap anchor compiler)
  perf              Measure compiler/test performance and generated IR size
  asan              Run runtime stress tests under ASan/UBSan/LSan
"""

from __future__ import annotations

import argparse
from pathlib import Path
import sys

from vnlib import anchor, asan, perf
from vnlib.proc import VnError
from vnlib.testrunner import run_tests


def make_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(prog="vn.py", description=__doc__)
    sub = parser.add_subparsers(dest="command", required=True)

    sub.add_parser("anchor", help="print the resolved bootstrap anchor compiler path")
    sh_parser = sub.add_parser(
        "check-selfhost", help="verify LLVM IR fixed points and run full tests"
    )
    sh_parser.add_argument("--compiler", default=None, help="anchor compiler path")

    test_parser = sub.add_parser("test", help="run test suite")
    test_parser.add_argument(
        "--compiler",
        default=None,
        help="compiler binary to test (default: resolve bootstrap.lock anchor)",
    )
    test_parser.add_argument(
        "--jobs",
        type=int,
        default=None,
        help="parallel test workers (default: min(8, CPU count))",
    )
    test_parser.add_argument(
        "--backend",
        choices=["llvm", "llvm-tpde"],
        default=None,
        help="LLVM compilation mode (default: llvm/clang; "
        "llvm-tpde = fast dev via TPDe with clang -O0 fallback)",
    )

    perf_parser = sub.add_parser("perf", help="measure performance and size")
    perf_parser.add_argument("--runs", type=int, default=3)
    perf_parser.add_argument(
        "--only",
        choices=["check", "emit", "build", "tests", "selfhost", "size", "runtime"],
        default=None,
    )
    asan_parser = sub.add_parser(
        "asan", help="run runtime stress tests under ASan/UBSan/LSan"
    )
    asan_parser.add_argument("programs", nargs="*", default=None)
    return parser


def main(argv: list[str] | None = None) -> int:
    parser = make_parser()
    args = parser.parse_args(argv)
    try:
        if args.command == "anchor":
            print(anchor.resolve_compiler())
            return 0
        if args.command == "check-selfhost":
            return anchor.check_selfhost(args.compiler)
        if args.command == "test":
            return run_tests(
                compiler=args.compiler, jobs=args.jobs, backend=args.backend
            )
        if args.command == "perf":
            return perf.measure_perf(runs=args.runs, only=args.only)
        if args.command == "asan":
            return asan.run_asan(args.programs)
    except VnError as exc:
        print(f"error: {exc}", file=sys.stderr)
        return 1
    return 2


if __name__ == "__main__":
    raise SystemExit(main())
