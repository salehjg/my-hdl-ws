# 8-4 · Legal vs illegal assignments to enum states

Book reference: **Example 8-4 — Code snippet with illegal assignments to
enumerated types**, p. 216.

Enums are strongly typed, so `state = 1;` or `state = state + 1;` are
**errors** (shown commented out). The legal ways to put a computed value into
an enum:

* assign a label or another value of the same enum type,
* `state_t'(expr)` — static cast, no run-time check (synthesizable),
* `$cast(dest, expr)` — dynamic cast that returns 1 on success / 0 on an
  out-of-range value, leaving `dest` unchanged on failure.

Simulator: **Verilator** (Icarus does not implement the `$cast` system
task/function).

[← back to chapter 8 README](../README.md)
