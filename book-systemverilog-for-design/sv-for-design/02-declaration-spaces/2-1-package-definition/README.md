# 2-1 · A package definition

Book reference: **Example 2-1 — A package definition**, p. 9.

A `package…endpackage` block is its own declaration space. It can contain
synthesizable items (`parameter`/`localparam`, `const`, `typedef`, automatic
`task`/`function`, `import` of other packages) plus a few non-synth ones
(global variables, static tasks/functions).

`definitions.sv` mirrors the book exactly: a `VERSION` parameter, an
`opcodes_t` enum, an `instruction_t` struct, and an automatic 32-bit
`multiplier` function.

The accompanying `definitions_tb.sv` is a self-checking exerciser — it
wildcard-imports the package and verifies the parameter, struct, enum label
and function all behave as expected.

Run it:

```bash
make           # prints "definitions_tb PASS"
make wave      # open wave.vcd in GTKWave
make clean
# or:  ./run.py [run|wave|clean]
```

[← back to chapter 2 README](../README.md)
