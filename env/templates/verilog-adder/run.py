#!/usr/bin/env python3
"""Verilog adder — Icarus Verilog simulation (Python equivalent of the Makefile)."""
import argparse, glob, shutil, subprocess, sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
TOP = "adder_tb"
SRCS = ["adder.v", "adder_tb.v"]
SIM, WAVE = "sim.vvp", "adder.vcd"
SESS = "adder.gtkw"   # saved GTKWave layout (Ctrl+S in GTKWave); optional


def sh(*cmd):
    print("+", " ".join(map(str, cmd)))
    subprocess.run(list(map(str, cmd)), cwd=HERE, check=True)


def rm(*patterns):
    for pat in patterns:
        for p in glob.glob(str(HERE / pat)):
            path = Path(p)
            shutil.rmtree(path) if path.is_dir() else path.unlink()
            print("rm", path.name)


def run():
    sh("iverilog", "-g2012", "-s", TOP, "-o", SIM, *SRCS)
    sh("vvp", SIM)
def wave():
    run()
    sh("gtkwave", WAVE, *( [SESS] if (HERE / SESS).exists() else [] ))
def clean(): rm(SIM, WAVE)


CMDS = {"run": run, "wave": wave, "clean": clean}

if __name__ == "__main__":
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("target", nargs="?", default="run", choices=CMDS)
    CMDS[ap.parse_args().target]()
