# ATM squat — the chapter 11 capstone design

Book reference: **Chapter 11 — A Complete Design Modeled with SystemVerilog**,
pp. 301–327 (Examples 11-1 … 11-8).

A simplified Utopia-ATM **squat** (cell forwarder) that brings together the
features from chapters 2–9: packages, packed structs, enumerated FSMs, the
specialized `always_ff`/`always_comb` blocks, functions, and design
hierarchy.

| File | Book example | Role |
|---|---|---|
| `atm_pkg.sv` | 11-1 (data abstraction, §11.2) | packed structs for the ATM cell header/cell |
| `receiver.sv` | 11-4 (§11.5.1) | input state machine: accepts a cell, raises `cell_rdy` |
| `squat.sv` | 11-2/11-3 (§11.4) | top level: routing table + combinational VPI/VCI header rewrite, wiring receiver → transmitter |
| `transmitter.sv` | 11-5 (§11.5.2) | output state machine: drives the rewritten cell out with a valid/ready handshake |
| `squat_tb.sv` | 11-6/11-7/11-8 (§11.6) | testbench: injects a cell, sinks the output, checks the header was rewritten |

### What it does

The cell header is a packed struct (`atm_header_t`); a whole cell
(`atm_cell_t`) is header + payload, passed **through module ports as a
struct**. The squat holds a small routing table and rewrites each incoming
cell's VPI/VCI to the configured output values, leaving the payload intact —
the essence of ATM cell forwarding. The testbench sends a cell tagged
`VPI=0x10 / VCI=0x0100`, which the table maps to `VPI=0x20 / VCI=0x0200`, and
verifies the rewrite.

> **Two simplifications for the open-source toolchain.** (1) The book wraps
> the ports in a SystemVerilog **interface** (Utopia interface with modports).
> Verilator's current interface support rejects modports that reference the
> interface's own clock/reset and a few related constructs, so this design
> connects the blocks with **plain struct ports** instead. Interfaces and
> modports themselves are demonstrated, working, in
> [chapter 10](../../10-interfaces/README.md). (2) A real Utopia link streams
> a 53-byte cell byte-by-byte over many cycles and a real squat has many
> ports; here the payload is shortened to 4 bytes and a whole cell crosses in
> one beat, so the example stays readable and fully simulatable.

```bash
make        # prints "squat_tb PASS (cell routed ...)"
make wave   # view the handshake + header rewrite in GTKWave
```

[← back to chapter 11 README](../README.md)
