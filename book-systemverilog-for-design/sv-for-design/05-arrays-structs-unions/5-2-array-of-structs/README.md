# 5-2 · Array of structures (instruction register)

Book reference: **Example 5-2 — Using arrays of structures to model an
instruction register**, p. 129.

`instr_t [0:31] instr_reg;` is a **packed array of 32 packed structs** — a
register file where each slot is a full instruction word. The model writes
one slot per `write_pointer`, choosing the signed or unsigned union view by
`op_type`. The testbench writes two different slots and checks they don't
interfere.

[← back to chapter 5 README](../README.md)
