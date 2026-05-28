# Templates

Minimal, self-checking example projects — one per language/tool. Each has a
design, a testbench, and a `Makefile`. Install the toolchain first with
`../setup.env.arch.sh`.

| Folder | Design | Tool(s) | Run it |
|--------|--------|---------|--------|
| `vhdl-counter/`   | VHDL counter      | GHDL (+ NVC) | `make` · `make wave` · `make nvc` |
| `verilog-adder/`  | Verilog adder     | Icarus Verilog | `make` · `make wave` |
| `sv-counter/`     | SV counter        | Verilator; sv2v + Yosys | `make` · `make wave` · `make synth` |
| `synth/`          | Verilog ALU       | Yosys | `make` · `make show` |

Each `make` runs the simulation/synthesis and prints `... PASS` or cell stats.
`make wave` opens the generated VCD in GTKWave. `make clean` removes artifacts.

From this directory, `make` runs every example with the **core** tools
(GHDL, Icarus, Verilator, Yosys); `make clean` cleans them all.

**Prefer Python?** Every folder also has a `run.py` with the same targets, e.g.
`./run.py`, `./run.py wave`, `./run.py clean`. The top-level `./run_all.py`
(and `./run_all.py clean`) is the equivalent of the aggregate `make`.

The `nvc`, `synth` (sv2v) and `show` (graphviz) targets need the optional
`--extras` packages.

## Viewing waveforms

`make wave` (or `./run.py wave`) re-runs the sim, dumps a VCD, and opens
GTKWave. The clocked examples (`vhdl-counter`, `sv-counter`) give the nicest
traces. Note simulation is *not* wall-clock real-time — these tiny designs
finish in milliseconds, so you view the completed trace, not a live one.

Iteration loop that keeps your signal layout:

1. In GTKWave, drag signals from the **SST** tree (top-left) into the view.
2. Save the layout with **Ctrl+S** → e.g. `counter.gtkw` (the name the
   Makefile/`run.py` looks for). It's auto-reopened on the next `make wave`.
3. After editing RTL and re-running, press **Ctrl+Shift+R** in GTKWave to
   reload — your signals stay put.

For big/long traces, dump FST instead of VCD (smaller, faster): Verilator
`--trace-fst`, or convert with `vcd2fst in.vcd out.fst`. True *live* streaming
(only worth it for multi-second sims) is possible with Icarus +
`shmidcat dump.vcd | gtkwave -v -I` reading a FIFO.

## Common commands cheat sheet

```bash
# VHDL  (GHDL)
ghdl -a --std=08 *.vhd && ghdl -e --std=08 tb && ghdl -r --std=08 tb --vcd=w.vcd

# Verilog  (Icarus)
iverilog -g2012 -o sim *.v && vvp sim          # $dumpfile/$dumpvars -> VCD

# SystemVerilog  (Verilator)
verilator --binary --timing --trace -j 0 *.sv && ./obj_dir/V<top>

# Synthesis  (Yosys)
yosys -p "read_verilog design.v; synth -top <top>; stat"

# View waveforms
gtkwave w.vcd
```
