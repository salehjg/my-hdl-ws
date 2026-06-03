# 2-6 · Package with conditional compilation

Book reference: **Example 2-6 — Package with conditional compilation (file
name: definitions.pkg)**, p. 21.

`definitions.pkg` wraps the package body in `` `ifndef DEFS_DONE … `endif ``
so multiple `` `include "definitions.pkg" `` statements (typical in a multi-file
flow where each file wants the package visible) won't redefine it. The
trailing `import definitions::*;` adds the package's items to `$unit` so the
following source code sees them without further work.

Examples 2-7 and 2-8 then demonstrate `` `include``-ing this file from a
design file and a testbench file respectively.

This folder is runnable on its own — `use_pkg.sv` `` `include``s the package
and verifies every item works.

Simulator: **Icarus** (Verilator's package model doesn't fit this `` `include`` +
`$unit` pattern).

[← back to chapter 2 README](../README.md)
