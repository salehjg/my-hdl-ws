# 3-2 · Illegal use of variables (and the legal fix)

Book reference: **Example 3-2 — Illegal use of variables**, p. 54.

The book's broken `add_and_increment` module assigns the same `logic [63:0]
sum` from both an `always` block and a continuous `assign`, and connects the
output ports of two sub-modules to the same `carry` variable. Both errors
have the same root cause: SystemVerilog variables can have **at most one
source** (because variables, unlike nets, have no resolution function).

The fix is to declare any signal with multiple drivers as a `wire` net type
(or `wand`/`wor` for wired-AND/OR resolution). `illegal_legal.sv` shows the
original broken version in a comment and the corrected one as live code: the
`carry` output is now a `wire`, so two sub-modules can drive it without
error.

[← back to chapter 3 README](../README.md)
