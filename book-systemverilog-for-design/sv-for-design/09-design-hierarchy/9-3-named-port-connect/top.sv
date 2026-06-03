// Example 9-3 (book p. 235) — netlist using Verilog's named port connections.
//
// Every connection is spelled out as .port(net). Verbose, but the most
// explicit. Examples 9-4 and 9-5 shrink this with .name and .* .

module top (
  input  logic       clk, resetN,
  input  logic [7:0] a, b,
  output logic [7:0] q
);
  logic [7:0] sum;

  adder a1 (.a(a), .b(b), .sum(sum));
  reg8  r1 (.clk(clk), .resetN(resetN), .d(sum), .q(q));
endmodule
