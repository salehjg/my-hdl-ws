#!/usr/bin/env python3
import sys; from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "_common"))
from sim import main
main(top="instruction_register_tb",
     srcs=["definitions.sv", "instruction_register.sv",
           "instruction_register_tb.sv"])
