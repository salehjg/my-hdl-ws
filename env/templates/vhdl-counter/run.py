#!/usr/bin/env python3
"""VHDL counter — GHDL/NVC simulation (Python equivalent of the Makefile)."""
import argparse, glob, shutil, subprocess, sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
STD, TOP = "08", "counter_tb"
SRCS = ["counter.vhd", "counter_tb.vhd"]
WAVE = "counter.vcd"
SESS = "counter.gtkw"   # saved GTKWave layout (Ctrl+S in GTKWave); optional


def sh(*cmd):
    print("+", " ".join(map(str, cmd)))
    subprocess.run(list(map(str, cmd)), cwd=HERE, check=True)


def rm(*patterns):
    for pat in patterns:
        for p in glob.glob(str(HERE / pat)):
            path = Path(p)
            shutil.rmtree(path) if path.is_dir() else path.unlink()
            print("rm", path.name)


def _ghdl(vcd=None):
    sh("ghdl", "-a", f"--std={STD}", *SRCS)
    sh("ghdl", "-e", f"--std={STD}", TOP)
    sh("ghdl", "-r", f"--std={STD}", TOP, *( [f"--vcd={vcd}"] if vcd else [] ))


def run():   _ghdl()
def wave():
    _ghdl(WAVE)
    sh("gtkwave", WAVE, *( [SESS] if (HERE / SESS).exists() else [] ))
def nvc():
    sh("nvc", "--std=2008", "-a", *SRCS)
    sh("nvc", "--std=2008", "-e", TOP)
    sh("nvc", "--std=2008", "-r", TOP)
def clean(): rm("*.o", "*.cf", WAVE, TOP, "work")


CMDS = {"run": run, "wave": wave, "nvc": nvc, "clean": clean}

if __name__ == "__main__":
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("target", nargs="?", default="run", choices=CMDS)
    CMDS[ap.parse_args().target]()
