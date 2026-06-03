# 5-1 · Using structures and unions

Book reference: **Example 5-1 — Using structures and unions**, p. 112.

A small ALU built around two SystemVerilog aggregates:

* `instr_t` — a **packed struct** carrying the opcode, the operand-type flag,
  and the two operands as a single vector you can pass through a port.
* `data_t` — a **packed union** with a signed and an unsigned 32-bit view of
  the same storage. The ALU reads whichever view `op_type` selects, so one
  variable models both signed and unsigned operands.

Packed unions are synthesizable (all members are the same width); unpacked
unions are not (book §5.2.4).

[← back to chapter 5 README](../README.md)
