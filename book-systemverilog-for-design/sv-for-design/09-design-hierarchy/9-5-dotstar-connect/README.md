# 9-5 · `.*` implicit port connections

Book reference: **Example 9-5 — Simple netlist using SystemVerilog's .* port
connections**, p. 243.

`.*` connects every remaining port to a same-named net automatically — the
most compact netlist style. Any port that needs a differently-named net is
listed explicitly and `.*` fills in the rest (`reg8 r1 (.d(sum), .*);`).

Same adder→register design as 9-3/9-4.

[← back to chapter 9 README](../README.md)
