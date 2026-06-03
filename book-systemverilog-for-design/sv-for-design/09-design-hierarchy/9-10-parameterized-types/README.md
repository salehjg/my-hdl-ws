# 9-10 · Parameterized (type) parameters

Book reference: **Example 9-10 — Polymorphic adder using parameterized
variable types**, p. 261.

`parameter type T = logic [7:0]` makes the data type itself a parameter, so a
single module body is reused for any width or type. The testbench builds an
8-bit and a 32-bit adder from the *same* `poly_adder` module and shows the
8-bit one wrapping (200+100 → 44) while the 32-bit one doesn't (→ 300).

[← back to chapter 9 README](../README.md)
