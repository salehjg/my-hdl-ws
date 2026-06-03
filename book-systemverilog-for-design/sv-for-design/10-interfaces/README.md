# Chapter 10 — SystemVerilog Interfaces

Book pages 263–299. Interfaces bundle related signals (and the tasks/
functions that operate on them) into a single connection, replacing long
repeated port lists. Covers interface declaration, `.*` with interfaces,
referencing interface signals, modports (direction views), interface
methods (tasks/functions), import/export of methods, and parameterized
interfaces.

[← back to master README](../README.md)

## Examples

The book has examples 10-1 … 10-12. They're grouped here into coherent
runnable designs, each folder noting which book examples it covers.

| Folder | Covers | What it shows |
|---|---|---|
| [10-1-no-interface](10-1-no-interface/README.md) | 10-1 | Baseline: a design wired with classic module ports (no interface), for contrast. (p. 264) |
| [10-2-with-interface](10-2-with-interface/README.md) | 10-2, 10-4, 10-5 | The same design rebuilt with an `interface`; `.*` connection and signal references. (pp. 270–280) |
| [10-3-interface-def](10-3-interface-def/README.md) | 10-3 | A standalone `main_bus` interface definition with external ports. (p. 274) |
| [10-8-modports](10-8-modports/README.md) | 10-6, 10-7, 10-8 | `modport`s giving each module its own direction view; selecting the modport at instance and at definition. (pp. 283–287) |
| [10-9-interface-methods](10-9-interface-methods/README.md) | 10-9, 10-10, 10-11 | Tasks/functions inside an interface (interface methods), imported via modport. (pp. 291–294) |
| [10-12-parameterized-interface](10-12-parameterized-interface/README.md) | 10-12 | Parameters in an interface (configurable bus width). (p. 297) |
