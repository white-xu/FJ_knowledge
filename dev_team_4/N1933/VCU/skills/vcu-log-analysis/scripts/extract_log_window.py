#!/usr/bin/env python3
"""
Extract a focused window from a VCU serial log.

Supports:
- line-range extraction around the first keyword hit
- simple timestamp substring matching
- optional keyword filtering
"""

from __future__ import annotations

import argparse
from pathlib import Path
from typing import Iterable


def load_lines(path: Path) -> list[str]:
    return path.read_text(encoding="utf-8", errors="replace").splitlines()


def find_first_match(lines: list[str], keyword: str | None, timestamp: str | None) -> int | None:
    for index, line in enumerate(lines):
        if keyword and keyword in line:
            return index
        if timestamp and timestamp in line:
            return index
    return None


def slice_window(lines: list[str], center: int, before: int, after: int) -> list[str]:
    start = max(0, center - before)
    end = min(len(lines), center + after + 1)
    return lines[start:end]


def apply_filters(lines: Iterable[str], include_keywords: list[str]) -> list[str]:
    if not include_keywords:
        return list(lines)
    return [line for line in lines if any(keyword in line for keyword in include_keywords)]


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description="Extract a focused window from a serial log.")
    parser.add_argument("logfile", help="Path to the log file")
    parser.add_argument("--keyword", help="Center the window on the first line containing this keyword")
    parser.add_argument("--timestamp", help="Center the window on the first line containing this timestamp text")
    parser.add_argument("--before", type=int, default=80, help="Number of lines before the matched line")
    parser.add_argument("--after", type=int, default=120, help="Number of lines after the matched line")
    parser.add_argument(
        "--include",
        action="append",
        default=[],
        help="Keep only lines containing one of these keywords; can be repeated",
    )
    return parser


def main() -> int:
    parser = build_parser()
    args = parser.parse_args()

    if not args.keyword and not args.timestamp:
        parser.error("one of --keyword or --timestamp is required")

    path = Path(args.logfile)
    lines = load_lines(path)
    match_index = find_first_match(lines, args.keyword, args.timestamp)

    if match_index is None:
        print("No matching line found.")
        return 1

    window = slice_window(lines, match_index, args.before, args.after)
    filtered = apply_filters(window, args.include)

    for line in filtered:
        print(line)

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
