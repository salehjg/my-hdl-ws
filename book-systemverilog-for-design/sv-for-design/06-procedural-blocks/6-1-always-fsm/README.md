# 6-1 · FSM with general-purpose `always`

Book reference: **Example 6-1 — A state machine modeled with `always`
procedural blocks**, p. 145.

The book uses this to illustrate a *simulation anomaly*: with the
combinational next-state logic in a plain `always @(State)` block and 2-state
enum variables (which default to value 0 = `WAITE`), the block never fires at
time zero — `State` equals its reset value, so `NextState` is never computed
and the FSM can lock up. See p. 146 for the full explanation.

**6-2** fixes this by switching to `always_comb`, which automatically
executes once at time zero. This folder's testbench applies an explicit
reset edge so the design still demonstrates correct stepping.

[← back to chapter 6 README](../README.md)
