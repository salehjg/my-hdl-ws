# 7-do-while · The `do…while` loop

Book reference: **§7.4 Bottom testing do…while loop**, p. 186.

`do … while (cond)` runs the body once before evaluating the condition — the
opposite of `while`. The `sig_bits` function uses it to count significant
bits by shifting until the value reaches zero (even an input of 0 executes
the body once).

[← back to chapter 7 README](../README.md)
