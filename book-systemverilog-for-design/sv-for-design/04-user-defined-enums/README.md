# Chapter 4 — User-Defined and Enumerated Types

Book pages 75–93. Covers `typedef` (local, in packages, in `$unit`),
naming conventions, the `enum` type, label sequences, base types,
strong-typing rules, casting to enums, and the `.first`/`.next`/`.name`
methods.

[← back to master README](../README.md)

## Examples

| # | Folder | What it shows |
|---|---|---|
| 4-1 | [4-1-typedef-from-package](4-1-typedef-from-package/README.md) | A package `typedef` (`bit` vs `logic` swap via `` `ifdef``) referenced through `pkg::dtype_t`. (book p. 77) |
| 4-2 | [4-2-typedef-into-unit](4-2-typedef-into-unit/README.md) | Same idea but imported once into `$unit` so the module ports can use the bare type name. (book p. 78) |
| 4-3 | [4-3-fsm-define-param](4-3-fsm-define-param/README.md) | Verilog-style FSM with `` `define`` opcodes and `parameter` state labels — for contrast with 4-4. (book p. 79) |
| 4-4 | [4-4-fsm-enum](4-4-fsm-enum/README.md) | The same FSM rewritten with SystemVerilog `enum` types and `always_ff`/`always_comb`. (book p. 81) |
| 4-5 | [4-5-enum-iteration](4-5-enum-iteration/README.md) | A 0–15 *confidence counter* that drives its next-state with `State.next`/`State.first`/`State.prev(2)`. (book p. 91) |
| 4-6 | [4-6-enum-printing](4-6-enum-printing/README.md) | Printing enums by `.name` (label string) and by their numeric value. (book p. 92) |
