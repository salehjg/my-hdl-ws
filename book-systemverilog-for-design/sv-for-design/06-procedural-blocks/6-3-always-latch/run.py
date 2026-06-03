#!/usr/bin/env python3
import sys; from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "_common"))
from sim import main
main(top="register_reader_tb",
     srcs=["register_reader.sv", "register_reader_tb.sv"])
