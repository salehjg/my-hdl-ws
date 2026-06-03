#!/usr/bin/env python3
import sys; from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "_common"))
from sim import main
main(top="register_tb",
     srcs=["external_decls.sv", "register.sv", "register_tb.sv"],
     sim="iverilog")
