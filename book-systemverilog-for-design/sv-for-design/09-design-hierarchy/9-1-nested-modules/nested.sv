// Example 9-1 (book p. 228) — Nested module declarations.
//
// The book declares `counter` *inside* `chip` (a true nested module
// declaration), so the sub-module is private to its parent. That exact
// syntax is shown in the comment below.
//
// IMPORTANT: as of this writing neither Verilator nor Icarus supports
// module-within-module declarations, so the runnable version keeps `counter`
// as an ordinary module instantiated by `chip`. The behavior and hierarchy
// (chip.u_cnt) are identical; only the textual nesting differs.
//
//   // ---- book's nested form (needs a fuller tool) ----
//   module chip (input logic clk, resetN, output logic [3:0] count);
//     module counter (input logic clk, resetN, output logic [3:0] q);
//       always_ff @(posedge clk, negedge resetN)
//         if (!resetN) q <= '0; else q <= q + 1'b1;
//     endmodule
//     counter u_cnt (.clk, .resetN, .q(count));
//   endmodule

module counter (
  input  logic       clk, resetN,
  output logic [3:0] q
);
  always_ff @(posedge clk, negedge resetN)
    if (!resetN) q <= '0;
    else         q <= q + 1'b1;
endmodule

module chip (
  input  logic       clk, resetN,
  output logic [3:0] count
);
  counter u_cnt (.clk(clk), .resetN(resetN), .q(count));
endmodule
