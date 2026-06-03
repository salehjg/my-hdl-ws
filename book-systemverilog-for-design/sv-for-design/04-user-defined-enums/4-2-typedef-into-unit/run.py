#!/usr/bin/env python3
import sys; from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "_common"))
from sim import main
main(top="counter_tb", srcs=["chip_types_unit.sv", "counter_tb.sv"], sim="iverilog")
