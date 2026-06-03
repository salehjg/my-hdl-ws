# 7-jump-statements · `break` / `continue` / `return`

Book reference: **§7.6 New jump statements — break, continue, return**,
p. 188.

The three C-style jumps replace Verilog's `disable`-based idioms:

* `break` exits the innermost loop,
* `continue` skips to the next iteration,
* `return` exits a task or function (carrying a value for functions).

`find` returns early on a match; `sum_even_until_neg` uses `continue` to skip
odds and `break` to stop at the first negative.

[← back to chapter 7 README](../README.md)
