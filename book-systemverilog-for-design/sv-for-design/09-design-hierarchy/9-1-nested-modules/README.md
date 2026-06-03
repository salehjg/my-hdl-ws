# 9-1 · Nested module declarations

Book reference: **Example 9-1 — Nested module declarations**, p. 228.

A module defined *inside* another module is local to that enclosing module —
it isn't visible at the top level, which keeps helper blocks private and the
global namespace clean.

**Tool note:** neither Verilator nor Icarus currently supports true
module-within-module declarations, so the runnable `nested.sv` keeps
`counter` as an ordinary module instantiated by `chip` (identical hierarchy
`chip.u_cnt`). The book's exact nested syntax is preserved in a comment at
the top of the file.

[← back to chapter 9 README](../README.md)
