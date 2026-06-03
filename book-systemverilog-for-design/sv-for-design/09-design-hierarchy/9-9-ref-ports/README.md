# 9-9 · Passing an array through a `ref` port

Book reference: **Example 9-9 — Passing a reference to an array through a
module ref port**, p. 255.

A `ref` port is an alias to the parent's actual variable, so a sub-module can
access the parent's storage directly (a shared variable) instead of copying a
whole array through the port. The `monitor` here sums the parent's `mem`
array through a `ref` port.

**Tool note:** `ref` *module ports* are **not supported by either Verilator
or Icarus** ("sorry: Reference ports not supported yet"). The runnable
`ref_port.sv` therefore passes the array through an ordinary input port; the
book's exact `ref`-port syntax is preserved in a comment at the top of the
file. Reference ports model shared variables — see book §9.7 for the
semantics and synthesis caveats.

[← back to chapter 9 README](../README.md)
