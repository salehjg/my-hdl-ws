// Tiny 4-bit ALU — something for Yosys to chew on.
module alu (
  input      [3:0] a, b,
  input      [1:0] op,
  output reg [3:0] y
);
  always @(*) begin
    case (op)
      2'b00:   y = a + b;   // add
      2'b01:   y = a - b;   // sub
      2'b10:   y = a & b;   // and
      default: y = a | b;   // or
    endcase
  end
endmodule
