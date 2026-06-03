// Example 3-1 (book p. 53) — Relaxed usage of variables.
//
// SystemVerilog lets the same `logic` (variable) be the destination of:
//   - any number of `initial`/`always` blocks (Verilog rule),
//   - a single `always_comb`/`always_ff`/`always_latch` block,
//   - a single continuous assignment, or
//   - a single module/primitive output port.
// It must still have only ONE source — multi-driver buses need a net.

module compare (
  output logic        lt, eq, gt,
  input  logic [63:0] a, b
);
  // procedural assignments to lt
  always @(a, b)
    if (a < b) lt = 1'b1;
    else       lt = 1'b0;

  assign gt = (a > b);                    // continuous assignment to gt

  comparator u1 (.eq(eq), .a(a), .b(b));  // module-instance drives eq
endmodule

module comparator (output logic eq, input logic [63:0] a, b);
  always @(a, b) eq = (a == b);
endmodule
