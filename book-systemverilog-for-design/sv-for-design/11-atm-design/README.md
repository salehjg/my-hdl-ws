# Chapter 11 — A Complete Design Modeled with SystemVerilog

Book pages 301–327. The book's capstone: a Utopia-ATM "squat" cell-forwarding
chip built from interfaces, structs/unions, enumerated FSMs, and interface
methods — everything from chapters 2–10 brought together. Examples 11-1…11-8
cover the interface, the squat top level, the receiver and transmitter state
machines, and the testbench.

This chapter is presented as **one cohesive design** (`atm-squat/`) rather
than fragment-by-fragment, because the pieces only make sense wired together.
The folder README maps each source file back to the book's examples.

[← back to master README](../README.md)

## Example

| Folder | Covers | What it shows |
|---|---|---|
| [atm-squat](atm-squat/README.md) | 11-1 … 11-8 | A simplified Utopia-ATM cell forwarder: receiver → squat router (header rewrite) → transmitter, connected by interfaces, with a self-checking testbench. |
