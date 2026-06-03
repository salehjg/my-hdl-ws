# 12-1 · Memory subsystem with read/write tasks

Book reference: **Example 12-1 — Simple memory subsystem with read and write
tasks**, p. 333.

At the transaction level the memory exposes `write(addr,data)` and
`read(addr,data)` **tasks**. One call moves a complete transaction — no
clock, no address/data/strobe pins to wiggle. This models the *function* of
the memory while skipping the pin-level timing, which makes system models
fast to write and fast to simulate.

[← back to chapter 12 README](../README.md)
