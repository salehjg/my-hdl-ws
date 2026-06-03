#!/usr/bin/env python3
"""Run (or clean) every sv-for-design example.

  ./run_all.py                       run every example in every chapter
  ./run_all.py clean                 clean every example
  ./run_all.py 06-procedural-blocks  run just one chapter
"""
import subprocess, sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
CHAPTERS = [
    "02-declaration-spaces", "03-data-types", "04-user-defined-enums",
    "05-arrays-structs-unions", "06-procedural-blocks",
    "07-procedural-statements", "08-fsm", "09-design-hierarchy",
    "10-interfaces", "11-atm-design", "12-tlm",
]


def run_chapter(chapter: str, target: str) -> None:
    chdir = HERE / chapter
    for ex in sorted(p for p in chdir.iterdir() if p.is_dir()):
        if not (ex / "run.py").exists():
            continue
        print(f"---- {chapter}/{ex.name} ----")
        subprocess.run([sys.executable, str(ex / "run.py"), target], check=True)


if __name__ == "__main__":
    args = sys.argv[1:]
    target = "run"
    chapters = CHAPTERS
    for a in args:
        if a in ("run", "wave", "clean"):
            target = a
        elif a in CHAPTERS:
            chapters = [a]
        else:
            raise SystemExit(f"unknown arg: {a}")
    for c in chapters:
        print(f"==== {c} ====")
        run_chapter(c, target)
