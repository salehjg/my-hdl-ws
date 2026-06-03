module register_reader_tb;
  logic       clk = 0, ready = 0, resetN = 0;
  logic [4:0] read_pointer;

  register_reader dut (.clk(clk), .ready(ready), .resetN(resetN),
                       .read_pointer(read_pointer));
  always #5 clk = ~clk;

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, register_reader_tb);
    #12 resetN = 1;

    // brief ready pulse
    @(negedge clk) ready = 1;
    @(negedge clk) ready = 0;

    // counter should run all the way around (0..31) then stop
    repeat (40) @(posedge clk);
    #1;
    // after overflow the counter must be parked at 0 with enable cleared
    if (read_pointer !== 5'd0)
      $fatal(1, "counter did not stop at wrap (read_pointer=%0d)", read_pointer);

    $display("register_reader_tb PASS");
    $finish;
  end
endmodule
