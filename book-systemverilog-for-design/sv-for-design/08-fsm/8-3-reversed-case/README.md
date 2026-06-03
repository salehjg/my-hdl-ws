# 8-3 · One-hot FSM with reversed `case` style

Book reference: **Example 8-3 — One-hot encoding with reversed case statement
style**, p. 212.

`unique case (1'b1)` with the individual state bits as case items. For a
one-hot machine each branch tests just one bit, which synthesizes to compact,
fast next-state logic. `unique` documents that exactly one branch should be
active at a time.

Functionally identical to 8-1/8-2 (same "1011" detector).

[← back to chapter 8 README](../README.md)
