#!/usr/bin/env python3
from __future__ import annotations

import argparse
import sys
from pathlib import Path

READ_ENCODINGS = ["utf-8-sig", "utf-8", "gb2312", "gbk", "cp936"]
DEFAULT_TARGET_ENCODING = "gb2312"


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Convert Chinese CSV/TSV files to a target encoding such as GB2312."
    )
    parser.add_argument("paths", nargs="+", help="Input file paths")
    parser.add_argument(
        "--target-encoding",
        default=DEFAULT_TARGET_ENCODING,
        help="Output encoding, default: gb2312",
    )
    parser.add_argument(
        "--suffix",
        default="_gb2312",
        help="Suffix to append before the file extension when not writing in place",
    )
    parser.add_argument(
        "--in-place",
        action="store_true",
        help="Rewrite the source file instead of creating a suffixed copy",
    )
    parser.add_argument(
        "--force",
        action="store_true",
        help="Convert even if the decoded text does not contain Chinese characters",
    )
    return parser.parse_args()


def read_text(path: Path) -> tuple[str, str]:
    data = path.read_bytes()
    last_error: Exception | None = None
    for encoding in READ_ENCODINGS:
        try:
            return data.decode(encoding), encoding
        except UnicodeDecodeError as exc:
            last_error = exc
    raise RuntimeError(f"Unable to decode {path} with supported encodings") from last_error


def has_chinese(text: str) -> bool:
    return any("\u4e00" <= ch <= "\u9fff" for ch in text)


def output_path(path: Path, suffix: str, in_place: bool) -> Path:
    if in_place:
        return path
    return path.with_name(f"{path.stem}{suffix}{path.suffix}")


def convert_one(path: Path, target_encoding: str, suffix: str, in_place: bool, force: bool) -> str:
    if not path.exists():
        return f"MISSING\t{path}"
    if path.suffix.lower() not in {".csv", ".tsv"}:
        return f"SKIP_EXT\t{path}"

    text, source_encoding = read_text(path)
    if not force and not has_chinese(text):
        return f"SKIP_NO_CHINESE\t{path}\tdecoded_as={source_encoding}"

    dest = output_path(path, suffix, in_place)
    dest.write_text(text, encoding=target_encoding)
    return f"OK\t{path}\tdecoded_as={source_encoding}\twrote={dest}\ttarget={target_encoding}"


def main() -> int:
    args = parse_args()
    exit_code = 0
    for raw in args.paths:
        path = Path(raw)
        try:
            print(convert_one(path, args.target_encoding, args.suffix, args.in_place, args.force))
        except Exception as exc:
            exit_code = 1
            print(f"ERROR\t{path}\t{exc}", file=sys.stderr)
    return exit_code


if __name__ == "__main__":
    raise SystemExit(main())
