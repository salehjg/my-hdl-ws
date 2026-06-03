// Example 3-2 (book p. 54) — Illegal use of variables.
//
// The book's `add_and_increment` module is intentionally broken: it tries
// to drive a single `logic` (variable) from both `always @(a, b) sum = a+b;`
// and `assign sum = sum + 1;`, AND wires up two sub-modules to the same
// `carry` variable. Both are compile errors in SystemVerilog because
// variables only allow one source.
//
// This file shows the *fix*: declare anything with multiple drivers as a
// `wire` net type (which Verilog has always allowed for multi-driver
// resolution), and use `wand`/`wor` if you want wired-AND/OR resolution.

// ----- BROKEN VERSION (kept here as a comment for reference) ---------------
// module add_and_increment (output logic [63:0] sum,
//                           output logic        carry,
//                           input  logic [63:0] a, b);
//   always @(a, b) sum = a + b;     // procedural assignment to sum
//   assign sum = sum + 1;           // ERROR! sum already has a driver
//   look_ahead     i1 (carry, a, b);
//   overflow_check i2 (carry, a, b);// ERROR! second driver of carry
// endmodule
// ----------------------------------------------------------------------------

// ----- CORRECT VERSION ------------------------------------------------------
module add_and_increment (
  output logic [63:0] sum,
  output wire         carry,        // wire allows multiple drivers
  input  logic [63:0] a, b
);
  always @(a, b) sum = a + b + 1;   // fold the +1 into the single driver

  look_ahead     i1 (.carry(carry), .a(a), .b(b));
  overflow_check i2 (.carry(carry), .a(a), .b(b));   // legal: both drive a wire
endmodule

module look_ahead (output wire carry, input logic [63:0] a, b);
  // Both sub-modules see the same a/b so they agree on carry; this is just
  // to demonstrate that two output ports can drive the same wire.
  assign carry = (a + b) >> 64;
endmodule

module overflow_check (output wire carry, input logic [63:0] a, b);
  assign carry = (a + b) >> 64;
endmodule
