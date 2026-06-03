# SystemVerilog for Design — runnable examples

Runnable, self-checking SystemVerilog examples that mirror the chapters and
examples of:

> **SystemVerilog for Design, Second Edition — A Guide to Using SystemVerilog
> for Hardware Design and Modeling**
> Stuart Sutherland, Simon Davidmann, Peter Flake, foreword by Phil Moorby.
> Springer, 2006. ISBN 978-0-387-33399-1.
> [Embedic mirror (PDF)](https://www.embedic.com/uploads/files/20201009/SystemVerilog%20for%20Design%20Second%20Edition%20A%20Guide%20to%20Using%20SystemVerilog%20for%20Hardware%20Design%20and%20Modeling%20by%20Stuart%20Sutherland,%20Simon%20Davidmann,%20Peter%20Flake,%20P.%20Moorby%20(z-lib.org).pdf)

The book's examples are mostly snippets — the folders here turn them into
**complete, self-checking** designs with testbenches you can compile, simulate,
and view waveforms for using the open-source toolchain installed by
[`../env/setup.env.arch.sh`](../env/setup.env.arch.sh) (Verilator, Icarus
Verilog, GTKWave, Yosys, sv2v).

## Layout

```
sv-for-design/
├── README.md                this file
├── Makefile                 build/clean every example
├── run_all.py               same, in Python
├── _common/example.mk       shared make rules (kept tiny on purpose)
├── 02-declaration-spaces/   one folder per chapter, with its own README
│   ├── README.md
│   └── <example-name>/      one folder per example
│       ├── README.md        explains the example + cites book page
│       ├── *.sv             design + testbench
│       ├── Makefile         `make`, `make wave`, `make clean`
│       └── run.py           Python equivalent
└── ...
```

## Quick start

Toolchain (one-time): `../env/setup.env.arch.sh --extras`

```bash
# run every example, every chapter
make                         # or ./run_all.py

# just one chapter
make -C 06-procedural-blocks # or ./run_all.py 06-procedural-blocks

# just one example
make -C 06-procedural-blocks/6-2-always-comb        # compile + sim, prints PASS
make -C 06-procedural-blocks/6-2-always-comb wave   # open VCD in GTKWave
make -C 06-procedural-blocks/6-2-always-comb clean
```

## Simulating

Every example has three make targets (and the identical `run.py` commands):

| Command | What it does |
|---|---|
| `make`        | compile + simulate; prints `<top> PASS` (or `$fatal`s on a mismatch) |
| `make wave`   | re-run the sim, dump `wave.vcd`, open it in GTKWave |
| `make clean`  | delete build artifacts (`obj_dir/`, `*.vvp`, `*.vcd`) |

Run them from inside an example folder, or with `-C <path>` from anywhere:

```bash
cd 06-procedural-blocks/6-2-always-comb
make                 # ./run.py        — compile + simulate, prints PASS
make wave            # ./run.py wave   — simulate then open GTKWave
make clean           # ./run.py clean  — remove artifacts
```

The default simulator is **Verilator**; examples that need event-driven
features Verilator doesn't implement set `SIM=iverilog` (noted at the top of
their `Makefile` and README). Simulation is *not* wall-clock real time — these
tiny designs finish in microseconds, so you view the **completed** trace, not
a live one.

Under the hood `make` runs one of:

```bash
# SystemVerilog — Verilator (compiled binary)
verilator --binary --timing --trace --assert -j 0 --top-module <top> *.sv
./obj_dir/V<top>

# SystemVerilog / Verilog — Icarus
iverilog -g2012 -o sim.vvp -s <top> *.sv && vvp sim.vvp
```

Each testbench contains `$dumpfile("wave.vcd"); $dumpvars(0, <tb>);`, so the
VCD is written automatically when the sim runs (the dump lives in the
testbench, never the DUT, so synthesis stays clean).

## Viewing waveforms

```bash
make wave            # re-simulates, writes wave.vcd, launches GTKWave
```

GTKWave opens with the design hierarchy in the **SST** pane (top-left).

1. Expand the tree, select signals, and drag them into the **Signals** list
   (or select + **Insert**).
2. Arrange/zoom: **Zoom Fit** (the magnifier-with-`=` button) shows the whole
   run; scroll-wheel or the `+`/`-` buttons zoom in/out.
3. **Save your layout** with **Ctrl+S** as `wave.gtkw` next to the design.
   The Makefile auto-loads `wave.gtkw` on the next `make wave`, so your signal
   selection and zoom persist.
4. After editing RTL, re-run `make wave` (or just `make` then, in GTKWave,
   **File → Reload Waveform** / **Ctrl+Shift+R**) to refresh with your layout
   intact.

The clocked examples (e.g. `06-procedural-blocks/6-3-always-latch`,
`08-fsm/*`, `11-atm-design`) give the most interesting traces. To open a VCD
by hand without re-simulating:

```bash
gtkwave wave.vcd                 # or:  gtkwave wave.vcd wave.gtkw
```

For very long traces, FST is smaller/faster than VCD: convert with
`vcd2fst wave.vcd wave.fst` and open `wave.fst`, or have Verilator emit FST
directly with `--trace-fst`.

## Chapters

Each chapter README lists every example it contains with a one-line
description and links to the example folder. The book pages cited are from
the second edition (2006). Examples flagged "not synthesizable" in the book
are still simulatable — they're included so you can step through the
behavior in GTKWave.

| Chapter | Folder | Book pp. | Topic |
|---:|---|---:|---|
|  2 | [02-declaration-spaces](02-declaration-spaces/README.md)   |   7 | Packages, `$unit`, time units |
|  3 | [03-data-types](03-data-types/README.md)                   |  37 | Literals, 2-state types, casting |
|  4 | [04-user-defined-enums](04-user-defined-enums/README.md)   |  75 | `typedef`, enumerated types |
|  5 | [05-arrays-structs-unions](05-arrays-structs-unions/README.md) |  95 | Structs, unions, packed/unpacked arrays |
|  6 | [06-procedural-blocks](06-procedural-blocks/README.md)     | 137 | `always_comb`/`always_ff`/`always_latch`, tasks/functions |
|  7 | [07-procedural-statements](07-procedural-statements/README.md) | 169 | `++`/`+=`, `inside`, `unique`/`priority`, jumps |
|  8 | [08-fsm](08-fsm/README.md)                                 | 207 | FSM coding with enumerated types |
|  9 | [09-design-hierarchy](09-design-hierarchy/README.md)       | 223 | Nested modules, `.name`/`.*`, `ref` ports |
| 10 | [10-interfaces](10-interfaces/README.md)                   | 263 | Interfaces, modports, interface methods |
| 11 | [11-atm-design](11-atm-design/README.md)                   | 301 | A complete Utopia-ATM "squat" design |
| 12 | [12-tlm](12-tlm/README.md)                                 | 329 | Transaction-level modeling, bus adapters |

Chapter 1 is an introduction and has no code examples.

## Conventions

* Each example folder is named `<example-number>-<slug>/` (e.g.
  `6-2-always-comb/`), matching the book's "Example N-N" numbering from the
  List of Examples (pp. xviii–xix).
* Testbenches print `<example>_tb PASS` on success and `$fatal` on failure,
  so `make` exits non-zero if anything regresses.
* Default simulator is **Verilator** (modern SV support); a few examples that
  rely on event-driven semantics Verilator does not implement use **Icarus**.
  Each example's `Makefile` documents which it uses.
* `make wave` dumps `wave.vcd` and opens GTKWave. The wave dump is in the
  testbench, not the DUT, so synthesis stays clean.
