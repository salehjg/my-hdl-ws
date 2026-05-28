module counter_tb;
  localparam int WIDTH = 4;
  logic clk = 0, rst, en;
  logic [WIDTH-1:0] count;

  counter #(.WIDTH(WIDTH)) dut (.clk(clk), .rst(rst), .en(en), .count(count));

  always #5 clk = ~clk;   // 100 MHz

  initial begin
    $dumpfile("counter.vcd");
    $dumpvars(0, counter_tb);
    rst = 1; en = 0;
    repeat (2) @(posedge clk);
    rst = 0; en = 1;
    repeat (10) @(posedge clk);
    assert (count != 0) else $fatal(1, "counter did not increment");
    $display("counter_tb PASS");
    $finish;
  end
endmodule
