# 2-2 · Explicit package references with `::`

Book reference: **Example 2-2 — Explicit package references using the `::`
scope resolution operator**, p. 10.

The `definitions::name` form lets a module reference a package item without
ever importing it. It's the most verbose style but also the most explicit —
a reader can see immediately where each name comes from.

`alu.sv` references `definitions::instruction_t` on its port list and
`definitions::ADD`, `definitions::SUB`, `definitions::MUL` and
`definitions::multiplier` inside the `case` statement.

Run:

```bash
make            # prints "alu_tb PASS"
make wave       # open VCD in GTKWave
```

[← back to chapter 2 README](../README.md)
