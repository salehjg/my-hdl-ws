# 6-2 · FSM with `always_comb`

Book reference: **Example 6-2 — A state machine modeled with `always_comb`
procedural blocks**, p. 147.

Identical FSM to 6-1, but the next-state and output decode logic use
`always_comb`. Two properties matter:

1. **Auto sensitivity** — `always_comb` infers the complete list, including
   signals read by any function it calls (unlike `@*`, see book p. 149).
2. **Time-zero execution** — it runs once at time zero after all blocks are
   activated, so `NextState` is computed from `State`'s reset value and the
   lock-up anomaly of 6-1 cannot occur.

`always_comb` also forbids other blocks from writing the same variables,
which catches accidental multi-driver bugs.

[← back to chapter 6 README](../README.md)
