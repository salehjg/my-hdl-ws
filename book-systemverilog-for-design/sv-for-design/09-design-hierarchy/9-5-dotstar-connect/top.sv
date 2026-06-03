// Example 9-5 (book p. 243) — netlist using SystemVerilog .* connections.
//
// `.*` implicitly connects every port to a same-named net in this scope.
// Ports needing a different net are still listed explicitly; `.*` fills in
// the rest. This is the most compact netlist form.

module top (
  input  logic       clk, resetN,
  input  logic [7:0] a, b,
  output logic [7:0] q
);
  logic [7:0] sum;

  adder a1 (.*);              // a,b,sum all connect by name
  reg8  r1 (.d(sum), .*);     // d->sum explicit; clk,resetN,q via .*
endmodule
