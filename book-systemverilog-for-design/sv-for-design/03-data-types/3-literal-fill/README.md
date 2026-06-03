# 3-literal-fill · Width-scaling fill literals

Book reference: **§3.1 Enhanced literal value assignments**, p. 38.

`'0`, `'1`, `'z`, `'x` automatically expand to fit the LHS, so
parameterized-width vectors don't need ad-hoc tricks like `~0` or `-1`. Run
this and the assertions verify all four for a 64-bit vector.

Simulator: **Icarus**.

[← back to chapter 3 README](../README.md)
