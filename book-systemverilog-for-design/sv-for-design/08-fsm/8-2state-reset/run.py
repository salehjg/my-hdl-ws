#!/usr/bin/env python3
import sys; from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "_common"))
from sim import main
main(top="fsm_2state_tb", srcs=["fsm_2state.sv", "fsm_2state_tb.sv"])
