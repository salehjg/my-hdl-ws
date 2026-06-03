# 9-4 · `.name` implicit port connections

Book reference: **Example 9-4 — Simple netlist using SystemVerilog's .name
port connections**, p. 239.

`.a` means "connect port `a` to the net also called `a`". It removes the
redundant `.a(a)` repetition while still listing every port (so the netlist
is self-documenting). Ports whose net name differs keep the explicit form,
e.g. `.d(sum)`.

Same adder→register design as 9-3.

[← back to chapter 9 README](../README.md)
