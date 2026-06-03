# 8-2state-reset · Resetting a 2-state enum FSM

Book reference: **§8.2.1 Resetting FSMs with 2-state and enumerated types**,
p. 219.

A 2-state enum (`enum bit [1:0] {…}`) powers up at the first label (value 0).
For an asynchronous active-low reset to actually fire at time zero, the
testbench initializes `resetN` to its **inactive** value (1) and then drives
it to 0 — the same time-zero technique as example 3-3. Without that, a
2-state reset signal that's already 0 produces no edge and the reset branch
never triggers.

[← back to chapter 8 README](../README.md)
