`timescale 1ns/1ps
module adder_tb;
  localparam WIDTH = 4;
  reg  [WIDTH-1:0] a, b;
  reg              cin;
  wire [WIDTH-1:0] sum;
  wire             cout;
  integer i, errors;

  adder #(.WIDTH(WIDTH)) dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

  initial begin
    $dumpfile("adder.vcd");
    $dumpvars(0, adder_tb);
    errors = 0;
    for (i = 0; i < 20; i = i + 1) begin
      a = $random; b = $random; cin = $random;
      #1;
      if ({cout, sum} !== (a + b + cin)) begin
        $display("MISMATCH a=%0d b=%0d cin=%0d -> {cout,sum}=%0d expected=%0d",
                 a, b, cin, {cout, sum}, a + b + cin);
        errors = errors + 1;
      end
    end
    if (errors == 0) $display("adder_tb PASS");
    else             $display("adder_tb FAIL (%0d errors)", errors);
    $finish;
  end
endmodule
