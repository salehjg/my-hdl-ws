// Example 9-4 (book p. 239) — netlist using SystemVerilog .name connections.
//
// `.a` is shorthand for `.a(a)` — it connects the port to a net of the same
// name in the instantiating scope. Ports whose nets differ in name still use
// the explicit `.port(net)` form (here `.d(sum)`).

module top (
  input  logic       clk, resetN,
  input  logic [7:0] a, b,
  output logic [7:0] q
);
  logic [7:0] sum;

  adder a1 (.a, .b, .sum);                 // .name: ports a,b,sum -> nets a,b,sum
  reg8  r1 (.clk, .resetN, .d(sum), .q);   // mix: .d(sum) explicit, rest .name
endmodule
