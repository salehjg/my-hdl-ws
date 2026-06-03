# Chapter 8 — Modeling Finite State Machines

Book pages 207–221. How to code FSMs cleanly with enumerated types: state
encoding (binary, one-hot), the reversed-case style for one-hot, using
`unique case`, specifying unused states, legal vs illegal assignments to
enum state variables, and resetting FSMs that use 2-state/enum types.

[← back to master README](../README.md)

## Examples

| # | Folder | What it shows |
|---|---|---|
| 8-1 | [8-1-enum-fsm](8-1-enum-fsm/README.md) | A baseline FSM modeled with enumerated types (default encoding). (book p. 208) |
| 8-2 | [8-2-onehot-enum](8-2-onehot-enum/README.md) | Specifying explicit one-hot state encoding on the enum. (book p. 210) |
| 8-3 | [8-3-reversed-case](8-3-reversed-case/README.md) | One-hot FSM written in the reversed `case (1'b1)` style. (book p. 212) |
| 8-4 | [8-4-enum-cast](8-4-enum-cast/README.md) | Why direct integer assignment to an enum is illegal, and the legal `'(…)`/`$cast` ways. (book p. 216) |
| — | [8-2state-reset](8-2state-reset/README.md) | Resetting an FSM that uses 2-state enum types. (§8.2.1, p. 219) |
