module nested_tb;
  logic       clk = 0, resetN = 1;
  logic [3:0] count;

  chip dut (.clk(clk), .resetN(resetN), .count(count));
  always #5 clk = ~clk;

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, nested_tb);
    resetN = 0; #12 resetN = 1;
    repeat (5) @(posedge clk); #1;
    if (count == 0) $fatal(1, "nested counter did not advance");
    $display("nested_tb PASS (count=%0d)", count);
    $finish;
  end
endmodule
