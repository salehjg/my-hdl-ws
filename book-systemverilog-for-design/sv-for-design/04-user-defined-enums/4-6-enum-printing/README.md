# 4-6 · Printing enum values by name and by value

Book reference: **Example 4-6 — Printing enumerated types by value and by
name**, p. 92.

`State.name` returns the label as a string (e.g. `"WAITE"`). Printing
`State` by itself gives the numeric base-type value (here a 3-bit one-hot).

Note the explicit base-type declaration:
`enum logic [2:0] {WAITE = 3'b001, ...}` — see book §4.2.4. The label
sizes must match the declared base type.

[← back to chapter 4 README](../README.md)
