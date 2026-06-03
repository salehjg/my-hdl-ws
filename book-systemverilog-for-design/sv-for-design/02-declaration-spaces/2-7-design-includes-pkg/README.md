# 2-7 · Design file that ``include``s the conditionally-compiled package

Book reference: **Example 2-7 — A design file that includes the
conditionally-compiled package file**, p. 23.

Pairs with 2-6. `alu.sv` ``include``s `definitions.pkg` once at the top; the
package's `import definitions::*;` (inside the `.pkg`) makes every name
visible to whatever `$unit` scope this file is compiled into.

Simulator: **Icarus**.

[← back to chapter 2 README](../README.md)
