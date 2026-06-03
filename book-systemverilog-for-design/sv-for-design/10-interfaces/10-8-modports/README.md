# 10-8 · Modports (direction views)

Book reference: **Example 10-6** (select modport at instance, p. 283),
**10-7** (select modport at module definition, p. 284), **10-8** (a design
using modports, p. 287).

A `modport` is a named direction view of an interface. `bus_if.master`
declares the bus signals as outputs (plus `rdata` input); `bus_if.slave` is
the mirror. The module declares which view it wants in its port type
(`bus_if.master b`) — the 10-7 style. The 10-6 alternative selects the
modport at the instance (`.b(b.master)`), noted in the source comments.

Modports restore the compile-time direction checking that a raw `interface`
port (10-2) gives up.

[← back to chapter 10 README](../README.md)
