// Example 10-12 (book p. 297) — using parameters in an interface.
//
// An interface can be parameterized just like a module. Here the bus data
// width is a parameter, so the same interface serves an 8-bit and a 32-bit
// connection from one definition.

interface data_bus #(parameter int WIDTH = 8);
  logic [WIDTH-1:0] data;
  logic             valid;

  modport src (output data, valid);
  modport dst (input  data, valid);
endinterface

module producer #(parameter int WIDTH = 8) (data_bus.src b, input logic [WIDTH-1:0] val);
  always_comb begin
    b.data  = val;
    b.valid = 1'b1;
  end
endmodule

module consumer #(parameter int WIDTH = 8) (data_bus.dst b, output logic [WIDTH-1:0] seen);
  always_comb seen = b.valid ? b.data : '0;
endmodule

module top (
  input  logic [7:0]  in8,
  input  logic [31:0] in32,
  output logic [7:0]  out8,
  output logic [31:0] out32
);
  data_bus #(.WIDTH(8))  b8 ();
  data_bus #(.WIDTH(32)) b32();

  producer #(.WIDTH(8))  p8 (.b(b8),  .val(in8));
  consumer #(.WIDTH(8))  c8 (.b(b8),  .seen(out8));

  producer #(.WIDTH(32)) p32(.b(b32), .val(in32));
  consumer #(.WIDTH(32)) c32(.b(b32), .seen(out32));
endmodule
