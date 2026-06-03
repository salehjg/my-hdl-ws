module top_tb;
  logic       clk = 0, resetN = 1;
  logic [7:0] a, b, q;

  top dut (.clk(clk), .resetN(resetN), .a(a), .b(b), .q(q));
  always #5 clk = ~clk;

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, top_tb);
    resetN = 0; a = 8'd20; b = 8'd22; #12 resetN = 1;
    @(posedge clk); #1;            // q captures a+b = 42
    if (q !== 8'd42) $fatal(1, "q=%0d expected 42", q);
    $display("top_tb PASS (q=%0d)", q);
    $finish;
  end
endmodule
