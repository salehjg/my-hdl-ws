# Chapter 3 — Literal Values and Built-in Data Types

Book pages 37–73. Covers enhanced literal fills (`'0`, `'1`, `'z`),
`` `define`` enhancements, the `logic`/`bit`/`byte`/`int`/`longint` family,
2-state vs 4-state simulation, type relaxation, signed/unsigned modifiers,
static/automatic variables, and casting.

[← back to master README](../README.md)

## Examples

| # | Folder | What it shows |
|---|---|---|
| 3-1 | [3-1-relaxed-variables](3-1-relaxed-variables/README.md) | A module that uses `logic` for procedural, continuous and module-instance assignments — the relaxed SV type rules. (book p. 53) |
| 3-2 | [3-2-illegal-multi-driver](3-2-illegal-multi-driver/README.md) | Why you can't drive a `logic` from two sources — and how to do it correctly with a `wire`. (book p. 54) |
| 3-3 | [3-3-time-zero-reset](3-3-time-zero-reset/README.md) | Applying reset at simulation time zero using 2-state types and deterministic in-line initialization. (book p. 65) |
| — | [3-literal-fill](3-literal-fill/README.md) | The new `'0`/`'1`/`'z`/`'x` fill literals that scale with the LHS width. (§3.1, p. 38) |
| — | [3-2state-types](3-2state-types/README.md) | `bit`, `byte`, `shortint`, `int`, `longint` and signed/unsigned mixing. (§3.3.3, p. 44) |
| — | [3-signed-casting](3-signed-casting/README.md) | `signed`/`unsigned` modifiers + the `signed'(...)`/`unsigned'(...)` casts. (§3.6 / §3.9.4, p. 55) |
| — | [3-automatic-recursion](3-automatic-recursion/README.md) | A recursive balance-adder function using `automatic` variables. (§3.7, p. 57) |
