# 8-1 · FSM with enumerated types

Book reference: **Example 8-1 — A finite state machine modeled with
enumerated types**, p. 208.

A "1011" overlapping sequence detector. The state is a `typedef enum`, so the
legal state set is constrained automatically and the waveform shows symbolic
names. State encoding is left to the tool (default) — examples 8-2 and 8-3
show how to pin it to one-hot.

Two-block style: `always_ff` for the state register, `always_comb` for
next-state + output decode.

[← back to chapter 8 README](../README.md)
