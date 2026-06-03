# Chapter 2 — SystemVerilog Declaration Spaces

Book pages 7–35. Covers `package…endpackage`, the `$unit` compilation-unit
scope, declarations in unnamed blocks, and the `timeunit`/`timeprecision`
controls that replace `\`timescale`.

[← back to master README](../README.md)

## Examples

| # | Folder | What it shows |
|---|---|---|
| 2-1 | [2-1-package-definition](2-1-package-definition/README.md) | A `definitions` package with parameters, an enum, a struct typedef and an automatic function. (book p. 9) |
| 2-2 | [2-2-scope-resolution](2-2-scope-resolution/README.md) | An ALU that references every package item with the `::` scope-resolution operator. (book p. 10) |
| 2-3 | [2-3-import-specific](2-3-import-specific/README.md) | The same ALU but importing each item it needs by name. (book p. 11) |
| 2-4 | [2-4-wildcard-import](2-4-wildcard-import/README.md) | The same ALU with a single wildcard `import definitions::*;`. (book p. 13) |
| 2-5 | [2-5-unit-declarations](2-5-unit-declarations/README.md) | External constants, variables, typedefs and functions declared in the `$unit` scope. (book p. 15 — *not synthesizable*) |
| 2-6 | [2-6-conditional-pkg](2-6-conditional-pkg/README.md) | A `definitions.pkg` file guarded with `\`ifndef DEFS_DONE` for safe multi-file inclusion. (book p. 21) |
| 2-7 | [2-7-design-includes-pkg](2-7-design-includes-pkg/README.md) | A design file that ``\`include``s the conditionally-compiled package. (book p. 23) |
| 2-8 | [2-8-testbench-includes-pkg](2-8-testbench-includes-pkg/README.md) | A testbench file that ``\`include``s the same package — paired with 2-7 to form a complete simulation. (book p. 23) |
| 2-9 | [2-9-time-units](2-9-time-units/README.md) | `timeunit`/`timeprecision` declarations and time values with unit suffixes (`#1ns`, `#3.75ns`). (book p. 34) |

## Running

```bash
make             # build/simulate every example in this chapter
make clean
make -C 2-1-package-definition wave   # open waveform for one example
```
