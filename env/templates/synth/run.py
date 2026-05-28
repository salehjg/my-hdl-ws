#!/usr/bin/env python3
"""ALU — generic RTL synthesis with Yosys (Python equivalent of the Makefile)."""
import argparse, glob, shutil, subprocess, sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
TOP, SRC = "alu", "alu.v"


def sh(*cmd):
    print("+", " ".join(map(str, cmd)))
    subprocess.run(list(map(str, cmd)), cwd=HERE, check=True)


def rm(*patterns):
    for pat in patterns:
        for p in glob.glob(str(HERE / pat)):
            path = Path(p)
            shutil.rmtree(path) if path.is_dir() else path.unlink()
            print("rm", path.name)


def synth():
    sh("yosys", "-p", f"read_verilog {SRC}; hierarchy -check -top {TOP}; "
                      f"synth -top {TOP}; stat; write_json {TOP}.json")
def show():
    sh("yosys", "-p", f"read_verilog {SRC}; hierarchy -check -top {TOP}; "
                      f"proc; opt; show -prefix {TOP} -format svg")
def clean(): rm(f"{TOP}.json", f"{TOP}.svg", f"{TOP}.dot")


CMDS = {"run": synth, "synth": synth, "show": show, "clean": clean}

if __name__ == "__main__":
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("target", nargs="?", default="synth", choices=CMDS)
    CMDS[ap.parse_args().target]()
