# 6-3 · Latched input pulse with `always_latch`

Book reference: **Example 6-3 — Latched input pulse using an `always_latch`
procedural block**, p. 151.

`always_latch` declares the designer's intent to model level-sensitive
storage. Like `always_comb` it infers its sensitivity list and runs once at
time zero, but tools apply *latch* checks (an incomplete `if` without `else`
is expected, not a warning).

Here a momentary `ready` pulse is captured into an internal `enable` that
holds the counter running until it wraps at 31, then self-clears. The
testbench pulses `ready` once and confirms the counter runs a full lap and
parks.

[← back to chapter 6 README](../README.md)
