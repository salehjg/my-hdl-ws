# 9-net-aliasing · Bidirectional `alias`

Book reference: **§9.5 Net aliasing**, p. 244 (Examples 9-6/9-7).

`alias a = b;` makes `a` and `b` the *same* net — a bidirectional
connection, unlike the one-way `assign`. It's handy for joining sub-blocks
that gave the same physical wire different names, and works together with
`.name`/`.*` connections.

**Tool note:** `alias` is an advanced construct whose support differs between
open-source simulators. This folder defaults to Verilator. If your tool
rejects `alias`, the README still documents what the statement guarantees:
the two nets carry identical values in both directions.

[← back to chapter 9 README](../README.md)
