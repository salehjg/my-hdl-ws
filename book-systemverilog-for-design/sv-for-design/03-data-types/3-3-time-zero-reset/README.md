# 3-3 · Applying reset at simulation time zero (2-state)

Book reference: **Example 3-3 — Applying reset at simulation time zero with
2-state types**, p. 65.

A 2-state `bit` defaults to logic 0 at time 0. If a testbench wants to
*assert* an active-low reset (`resetN = 0`) at time 0, it has to first
initialize `resetN` to 1, so the `0 -> 1 -> 0` produces an event the DUT's
sensitivity list can catch.

SystemVerilog's deterministic in-line initialization (initializers run
*before* time 0) is what makes this reliable across simulators — under plain
Verilog rules the order of `resetN = 1` (init) vs. `resetN = 0` (initial
block) was nondeterministic.

[← back to chapter 3 README](../README.md)
