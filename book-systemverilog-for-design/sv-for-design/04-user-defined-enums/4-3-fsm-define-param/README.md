# 4-3 · Verilog-style FSM with `` `define`` and `parameter`

Book reference: **Example 4-3 — State machine modeled with Verilog `define
and parameter constants**, p. 79.

The plain-Verilog way of giving names to opcodes and states: `` `define``
macros for the opcodes, `parameter` constants for the state labels, plain
`reg` variables for `State`/`NextState`. It works, but the model itself has
to ensure `State` never escapes `{WAITE, LOAD, STORE}` — tools see only a
2-bit reg, and waveform viewers display numeric values, not symbolic names.

Compare with **4-4**, which is the exact same FSM in SV `enum` form.

[← back to chapter 4 README](../README.md)
