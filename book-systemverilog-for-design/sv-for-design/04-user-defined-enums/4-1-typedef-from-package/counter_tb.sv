module counter_tb;
  logic        clock = 0, resetN = 0;
  logic [15:0] count;

  counter dut (.count(count), .clock(clock), .resetN(resetN));
  always #5 clock = ~clock;

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, counter_tb);
    #12 resetN = 1;            // release reset between first and second posedge
    repeat (5) @(posedge clock); #1;
    if (count === 16'd0 || ^count === 1'bx)
      $fatal(1, "counter never advanced (count=%b)", count);
    $display("counter_tb PASS — count=%0d after 5 cycles", count);
    $finish;
  end
endmodule
