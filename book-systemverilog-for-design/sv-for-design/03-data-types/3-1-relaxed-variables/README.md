# 3-1 · Relaxed usage of variables

Book reference: **Example 3-1 — Relaxed usage of variables**, p. 53.

In Verilog you had to pick the right *kind* of identifier for the context:
`reg` for procedural targets, `wire` for assign/instance targets. In
SystemVerilog a `logic` variable can be assigned from procedural blocks,
continuous assignments, or instance outputs — provided it has only one
source. Multi-driver buses still need a net type (`wire`/`wand`/`wor`).

`compare.sv` writes `lt` from an `always`, `gt` from `assign`, and lets a
sub-module drive `eq`. All three outputs are plain `logic`.

[← back to chapter 3 README](../README.md)
