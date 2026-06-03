// Example 9-10 (book p. 261) — Polymorphic adder using a parameterized
// variable type (a `type` parameter).
//
// `parameter type T` lets one module body work for many data types. Each
// instance picks the type it needs — the same adder serves bytes, words, etc.

module poly_adder #(parameter type T = logic [7:0]) (
  input  T a, b,
  output T sum
);
  assign sum = a + b;
endmodule
