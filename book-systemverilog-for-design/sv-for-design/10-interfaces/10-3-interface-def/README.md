# 10-3 · An interface with external ports (`main_bus`)

Book reference: **Example 10-3 — The interface definition for `main_bus`,
with external inputs**, p. 274.

An interface can take its own ports, just like a module. Here `clock` and
`resetN` come in from the top level (external inputs) while the bus signals
(`address`, `data`, `request`, `grant`, `ready`) are declared inside. The
interface even contains a little combinational logic (`active = request &
grant`), showing interfaces can hold behavior, not just wires.

[← back to chapter 10 README](../README.md)
