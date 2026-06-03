# 8-2 · One-hot encoding with enumerated types

Book reference: **Example 8-2 — Specifying one-hot encoding with enumerated
types**, p. 210.

Same detector as 8-1, but the enum has an explicit `logic [3:0]` base type
and one-hot label values. The encoding is now baked into the model, so every
tool uses it. The testbench also asserts the state stays one-hot.

[← back to chapter 8 README](../README.md)
