# 10-12 · Parameterized interface

Book reference: **Example 10-12 — Using parameters in an interface**, p. 297.

`interface data_bus #(parameter int WIDTH = 8);` makes the bus width a
parameter. The top level instantiates the *same* interface twice — once at
8 bits, once at 32 bits — each with its own producer/consumer pair, all from
one interface and one module definition.

[← back to chapter 10 README](../README.md)
