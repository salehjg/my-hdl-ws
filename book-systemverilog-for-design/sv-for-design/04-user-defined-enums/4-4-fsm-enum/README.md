# 4-4 · FSM with SystemVerilog enumerated types

Book reference: **Example 4-4 — State machine modeled with enumerated
types**, p. 81.

Same functionality as **4-3** but with:

* `typedef enum {…} instr_t;` in a package — every label is part of a
  strongly-typed family,
* a local anonymous `enum {WAITE, LOAD, STORE} State, NextState;` —
  tools (sim, synth, formal) can constrain the state set automatically,
* the specialized `always_ff` / `always_comb` blocks (introduced in
  Chapter 6).

Waveform viewers can display the symbolic state names instead of raw
2-bit values.

[← back to chapter 4 README](../README.md)
