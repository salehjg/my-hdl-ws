# 6-void-functions · `void` functions with output args

Book reference: **§6.3.4 Void functions**, p. 155.

A `void` function returns nothing and can have `output`/`inout` arguments,
so it's called like a task — but it still obeys function rules (no `#`
delays, no event control), which keeps it synthesizable. `fill_packet`
computes per-byte parity and writes a struct back through an output arg.

The book's tip: *in synthesizable models, use void functions in place of
tasks.*

[← back to chapter 6 README](../README.md)
