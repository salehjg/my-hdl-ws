# 2-5 · External declarations in `$unit` (not synthesizable)

Book reference: **Example 2-5 — External declarations in the
compilation-unit scope (not synthesizable)**, p. 15.

`$unit` is everything declared outside of any module, interface, package or
program. The book recommends *never* using it for real designs (use a
package instead) — file-order dependencies make this dangerous in multi-file
flows. But the language does allow it, and this example shows what it looks
like.

`external_decls.sv` declares a parameter (`VERSION`), a variable (`resetN`,
the asynchronous active-low reset), a packed `typedef` and an automatic
`log2` function — all in $unit. `register.sv` uses the typedef on its ports
and the `resetN` variable as its reset; `register_tb.sv` exercises both.

Simulator: **Icarus** (Verilator is much stricter about $unit-scope and
won't accept this without packing everything into a package).

[← back to chapter 2 README](../README.md)
