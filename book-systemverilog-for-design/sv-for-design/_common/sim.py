"""Shared simulation helper for sv-for-design examples.

Each example's run.py is a 3-liner:

    from pathlib import Path
    import sys; sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "_common"))
    from sim import main; main(top="counter_tb", srcs=["counter.sv", "counter_tb.sv"])

main(target=...) picks up the first CLI arg (run|wave|clean) if not given.
"""
from __future__ import annotations
import argparse, glob, shutil, subprocess, sys
from pathlib import Path


def _sh(cwd: Path, *cmd: str) -> None:
    print("+", " ".join(map(str, cmd)))
    subprocess.run(list(map(str, cmd)), cwd=cwd, check=True)


def _rm(cwd: Path, *patterns: str) -> None:
    for pat in patterns:
        for p in glob.glob(str(cwd / pat)):
            path = Path(p)
            shutil.rmtree(path) if path.is_dir() else path.unlink()
            print("rm", path.name)


def run(cwd: Path, top: str, srcs: list[str], sim: str) -> None:
    if sim == "verilator":
        _sh(cwd, "verilator", "--binary", "--timing", "--trace", "--assert",
            "-Wno-fatal", "-j", "0", "--top-module", top, *srcs)
        _sh(cwd, f"./obj_dir/V{top}")
    elif sim == "iverilog":
        _sh(cwd, "iverilog", "-g2012", "-o", "sim.vvp", "-s", top, *srcs)
        _sh(cwd, "vvp", "sim.vvp")
    else:
        raise SystemExit(f"unknown sim={sim!r}")


def wave(cwd: Path, top: str, srcs: list[str], sim: str,
         vcd: str = "wave.vcd", sess: str = "wave.gtkw") -> None:
    run(cwd, top, srcs, sim)
    extras = [sess] if (cwd / sess).exists() else []
    _sh(cwd, "gtkwave", vcd, *extras)


def clean(cwd: Path, vcd: str = "wave.vcd") -> None:
    _rm(cwd, "obj_dir", "sim.vvp", vcd)


def main(top: str, srcs: list[str], sim: str = "verilator",
         vcd: str = "wave.vcd", sess: str = "wave.gtkw",
         target: str | None = None) -> None:
    cwd = Path(sys.argv[0]).resolve().parent
    ap = argparse.ArgumentParser(description=f"{top} — {sim} simulation")
    ap.add_argument("target", nargs="?", default=target or "run",
                    choices=["run", "wave", "clean"])
    t = ap.parse_args().target
    if   t == "run":   run(cwd, top, srcs, sim)
    elif t == "wave":  wave(cwd, top, srcs, sim, vcd, sess)
    elif t == "clean": clean(cwd, vcd)
