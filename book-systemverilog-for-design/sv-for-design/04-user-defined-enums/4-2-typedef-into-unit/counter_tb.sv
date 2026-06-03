module counter_tb;
  logic        clock = 0, resetN = 0;
  logic [15:0] count;

  counter dut (.count(count), .clock(clock), .resetN(resetN));
  always #5 clock = ~clock;

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, counter_tb);
    // Hold reset across the first posedge, then release before the second.
    // Releasing reset *between* clock edges avoids racing the DUT's always
    // block (which is what setting resetN inside an @(posedge clock) line
    // would do).
    #12 resetN = 1;            // first posedge was at t=5, second at t=15
    repeat (5) @(posedge clock); #1;
    if (^count === 1'bx)
      $fatal(1, "counter has X — package/port-type binding broke (count=%b)", count);
    if (count == 0)
      $fatal(1, "counter never advanced");
    $display("counter_tb PASS — count=%0d after 5 cycles", count);
    $finish;
  end
endmodule
