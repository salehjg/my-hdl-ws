# 6-named-args-defaults · Named args + default values

Book reference: **§6.3.5 Passing arguments by name** (p. 156) and **§6.3.9
Default formal argument values** (p. 159).

* **Named passing** — `divide(.denominator(4), .numerator(20))` — same
  syntax as named port connections; order no longer matters and the call
  documents itself.
* **Default values** — `incrementer(int count = 0, step = 1)` lets a call
  omit trailing arguments; SystemVerilog also relaxes the rule that a call
  must supply exactly as many arguments as there are formals.

[← back to chapter 6 README](../README.md)
