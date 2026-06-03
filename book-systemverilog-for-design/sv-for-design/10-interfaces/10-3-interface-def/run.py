#!/usr/bin/env python3
import sys; from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "_common"))
from sim import main
main(top="main_bus_tb", srcs=["main_bus.sv", "main_bus_tb.sv"])
