# Chapter 9 — SystemVerilog Design Hierarchy

Book pages 223–261. Module prototypes, nested (local) module declarations,
the simplified netlist port-connection shortcuts `.name` and `.*`, net
aliasing, passing any type through ports, `ref` ports, and parameterized
(type) parameters.

[← back to master README](../README.md)

## Examples

| # | Folder | What it shows |
|---|---|---|
| 9-1 | [9-1-nested-modules](9-1-nested-modules/README.md) | A module declared (nested) inside another module. (book p. 228) |
| 9-3 | [9-3-named-port-connect](9-3-named-port-connect/README.md) | Baseline netlist using classic Verilog `.port(net)` named connections. (book p. 235) |
| 9-4 | [9-4-dotname-connect](9-4-dotname-connect/README.md) | The same netlist using SystemVerilog `.name` implicit connections. (book p. 239) |
| 9-5 | [9-5-dotstar-connect](9-5-dotstar-connect/README.md) | The same netlist using `.*` implicit connections. (book p. 243) |
| — | [9-net-aliasing](9-net-aliasing/README.md) | Bidirectional `alias` statements connecting nets by name. (§9.5, p. 244) |
| 9-9 | [9-9-ref-ports](9-9-ref-ports/README.md) | Passing a reference to an array through a `ref` module port. (book p. 255) |
| 9-10 | [9-10-parameterized-types](9-10-parameterized-types/README.md) | A polymorphic adder using a `type` parameter. (book p. 261) |
