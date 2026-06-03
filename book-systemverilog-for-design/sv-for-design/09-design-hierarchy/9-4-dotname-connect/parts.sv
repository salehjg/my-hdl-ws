module adder (input logic [7:0] a, b, output logic [7:0] sum);
  assign sum = a + b;
endmodule

module reg8 (input logic clk, resetN, input logic [7:0] d, output logic [7:0] q);
  always_ff @(posedge clk, negedge resetN)
    if (!resetN) q <= '0;
    else         q <= d;
endmodule
