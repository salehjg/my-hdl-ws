# 10-1 · Module interconnections without an interface

Book reference: **Example 10-1 — Verilog module interconnections for a simple
design**, p. 264.

A small memory bus: a `master` FSM writes `0xA5` to address 3 of a `mem`
slave, reads it back, and asserts `done` if it matches. Every bus signal is
declared in three places (master ports, mem ports, top-level nets) — the
boilerplate that interfaces (10-2) eliminate.

[← back to chapter 10 README](../README.md)
