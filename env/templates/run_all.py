#!/usr/bin/env python3
"""Run (or clean) every example via its run.py — core toolchain only.

  ./run_all.py          run all examples
  ./run_all.py clean    clean all examples
"""
import subprocess, sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
DIRS = ["vhdl-counter", "verilog-adder", "sv-counter", "synth"]

if __name__ == "__main__":
    target = sys.argv[1] if len(sys.argv) > 1 else "run"
    for d in DIRS:
        print(f"==== {d} ====")
        subprocess.run([sys.executable, str(HERE / d / "run.py"), target], check=True)
