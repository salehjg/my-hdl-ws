# 7-2/7-3 · Named blocks and hierarchical reference

Book reference: **Example 7-2 — unnamed nested begin…end blocks** (p. 192)
and **Example 7-3 — named begin and named end blocks** (p. 193).

A `begin : name … end : name` block:

* opens its own scope, so a local `i` shadows a module-level `i` of the same
  name (protecting against accidental cross-talk),
* gets a hierarchical path (`dut.loop.i`) that testbenches and waveform
  tools can reference — an unnamed block has no such path.

SystemVerilog also lets the closing `end` repeat the name for readability.

Simulator: **Icarus** (the hierarchical reference into a named block's local
variable is most portable there).

[← back to chapter 7 README](../README.md)
