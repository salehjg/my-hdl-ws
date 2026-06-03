# 10-2 · The same bus, built with an `interface`

Book reference: **Example 10-2** (interfaces, p. 270), **10-4** (`.*` with
interfaces, p. 275), **10-5** (referencing interface signals, p. 280).

`interface bus_if; … endinterface` bundles `addr/wdata/rdata/read/write`.
`master` and `mem` each declare a single `bus_if b` port and reference its
members as `b.addr`, `b.wdata`, etc. The interface is instantiated once at the
top (`bus_if b();`) and connected to both modules.

Compare with 10-1: the per-signal boilerplate is gone. Modports (10-8) add
direction checking on top of this.

[← back to chapter 10 README](../README.md)
