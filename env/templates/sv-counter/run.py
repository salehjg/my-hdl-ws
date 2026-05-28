#!/usr/bin/env python3
"""SystemVerilog counter — Verilator sim; sv2v+Yosys synth (Python equivalent of the Makefile)."""
import argparse, glob, shutil, subprocess, sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
TOP, DUT = "counter_tb", "counter"
SRCS = ["counter.sv", "counter_tb.sv"]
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


def run():
    sh("verilator", "--binary", "--timing", "--trace", "--assert",
       "-j", "0", "--top-module", TOP, *SRCS)
    sh(f"./obj_dir/V{TOP}")
def wave():
    run()
    sh("gtkwave", WAVE, *( [SESS] if (HERE / SESS).exists() else [] ))
def synth():
    with (HERE / f"{DUT}.v").open("w") as f:
        print(f"+ sv2v {DUT}.sv > {DUT}.v")
        subprocess.run(["sv2v", f"{DUT}.sv"], cwd=HERE, check=True, stdout=f)
    sh("yosys", "-p", f"read_verilog {DUT}.v; synth -top {DUT}; stat")
def clean(): rm("obj_dir", WAVE, f"{DUT}.v")


CMDS = {"run": run, "wave": wave, "synth": synth, "clean": clean}

if __name__ == "__main__":
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("target", nargs="?", default="run", choices=CMDS)
    CMDS[ap.parse_args().target]()
