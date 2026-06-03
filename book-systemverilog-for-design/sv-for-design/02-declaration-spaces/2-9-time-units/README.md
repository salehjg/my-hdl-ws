# 2-9 · Mixed time units and precision

Book reference: **Example 2-9 — Mixed declarations of time units and
precision (not synthesizable)**, p. 34.

SystemVerilog adds `timeunit` and `timeprecision` declarations that can live
in a module, an interface, a program block, or the `$unit` scope — replacing
or augmenting the file-order-sensitive `` `timescale`` directive.

Demonstrates the search order for resolving a time value's units:

1. units suffixed onto the literal (e.g. `#3.75ns`) — highest precedence
2. local `timeunit`/`timeprecision` inside the module/interface/program
3. inherited from a parent (nested module — see Chapter 9)
4. `` `timescale`` directive in effect for this file
5. `timeunit`/`timeprecision` in `$unit`
6. simulator default — lowest precedence

The included `timing_demo.sv` checks the resulting `$realtime` values with
asserts so the test fails loudly if a tool's resolution differs.

Simulator: **Icarus** ($unit-scope `timeunit` isn't supported by Verilator).

[← back to chapter 2 README](../README.md)
