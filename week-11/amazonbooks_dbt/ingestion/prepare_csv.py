#!/usr/bin/env python3
"""Znormalizuje kódovanie CSV z datasetu AmazonBooks na UTF-8.

Dataset obsahuje zmes UTF-8 a Windows-1252 (4 riadky v books.csv).
Skript dekóduje každý riadok ako UTF-8 a pri chybe padne na cp1252.
"""
from pathlib import Path

DATA = Path(__file__).parent / "data"


def fix_line(raw: bytes) -> str:
    try:
        return raw.decode("utf-8")
    except UnicodeDecodeError:
        return raw.decode("cp1252")


def main() -> None:
    for path in sorted(DATA.glob("*.csv")):
        raw = path.read_bytes()
        fixed = "\n".join(
            fix_line(line) for line in raw.split(b"\n")
        )
        path.write_text(fixed, encoding="utf-8")
        print(f"{path.name}: normalized")


if __name__ == "__main__":
    main()
