#!/usr/bin/env python3
import sys; from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "_common"))
from sim import main
main(top="controller_tb", srcs=["chip_types.sv", "controller.sv", "controller_tb.sv"])
