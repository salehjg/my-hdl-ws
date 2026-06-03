# Chapter 6 — Procedural Blocks, Tasks and Functions

Book pages 137–166. The specialized `always_comb` / `always_latch` /
`always_ff` blocks (vs the general-purpose `always`), and the many task /
function enhancements: implicit grouping, `return`, void functions,
named-argument passing, default argument values, and `ref` arguments.

[← back to master README](../README.md)

## Examples

| # | Folder | What it shows |
|---|---|---|
| 6-1 | [6-1-always-fsm](6-1-always-fsm/README.md) | An FSM written with the general-purpose `always @(State)` — and the time-zero "locked FSM" anomaly it suffers with 2-state enums. (book p. 145) |
| 6-2 | [6-2-always-comb](6-2-always-comb/README.md) | The same FSM with `always_comb`, which executes at time zero and fixes the lock-up. (book p. 147) |
| 6-3 | [6-3-always-latch](6-3-always-latch/README.md) | A latched input pulse: `always_latch` holds an internal enable for a 5-bit counter. (book p. 151) |
| — | [6-void-functions](6-void-functions/README.md) | A `void` function with `output` args (`fill_packet`), called like a task. (§6.3.4, p. 155) |
| — | [6-named-args-defaults](6-named-args-defaults/README.md) | Named argument passing and default argument values. (§6.3.5/§6.3.9) |
| — | [6-ref-arguments](6-ref-arguments/README.md) | Passing arrays/structs by `ref` (and `const ref`) instead of by copy. (§6.3.11, p. 161) |
