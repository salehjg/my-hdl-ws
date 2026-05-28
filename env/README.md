# HDL workspace (Arch Linux)

Open-source toolchain for practicing VHDL, Verilog and SystemVerilog —
compilation, simulation, and generic synthesis. No vendor tools, no FPGA
bitstreams.

## setup.env.arch.sh

Installs the toolchain and runs a self-checking smoke test for each tool.

```bash
./setup.env.arch.sh             # install core toolchain, then test
./setup.env.arch.sh --extras    # also install nvc + sv2v
./setup.env.arch.sh --test-only # re-run smoke tests only (no install)
./setup.env.arch.sh --no-test   # install only
./setup.env.arch.sh -y          # non-interactive (--noconfirm)
./setup.env.arch.sh -h          # help
```

Run as your normal user (not root) — it uses `sudo`/`yay` where needed.

### What installs what

| Package | Via | Role | Languages |
|---------|-----|------|-----------|
| `iverilog` | pacman | compile + simulate | Verilog, SV-2012 (partial) |
| `verilator` | pacman | fast compiled simulation | Verilog, SystemVerilog |
| `gtkwave` | pacman | waveform viewer | VCD / FST |
| `yosys` | pacman | generic RTL synthesis (no vendor target) | Verilog / SV |
| `ghdl` | yay (AUR) | compile + simulate | VHDL 87/93/2008 |
| `nvc` *(extras)* | yay (AUR) | fast modern VHDL simulator | VHDL-2008 |
| `sv2v` *(extras)* | yay (AUR) | SV → plain Verilog converter | SystemVerilog |

`ghdl` here is the **mcode** backend (x86_64). If `yay` is missing it is
bootstrapped automatically.

## Examples

`templates/` has minimal, self-checking example projects (counter, adder, ALU),
one per language/tool, each with a `Makefile` **and** a `run.py`:

```bash
cd templates && make          # build + simulate everything with the core tools
cd templates/sv-counter
make            # or ./run.py        — simulate (prints "... PASS")
make wave       # or ./run.py wave   — open the waveform in GTKWave
make synth      # or ./run.py synth  — sv2v -> Yosys synthesis (needs --extras)
```

See `templates/README.md` for the full per-folder rundown and the
waveform-viewing workflow.

## Quick start

```bash
# VHDL
ghdl -a --std=08 design.vhd && ghdl -e --std=08 tb && ghdl -r --std=08 tb
# Verilog
iverilog -g2012 -o sim tb.v design.v && vvp sim
# SystemVerilog
verilator --binary --timing -j 0 tb.sv && ./obj_dir/Vtb
# Synthesis
yosys -p "read_verilog design.v; synth; stat"
# Waveforms (after $dumpfile/$dumpvars in your testbench)
gtkwave dump.vcd
```
