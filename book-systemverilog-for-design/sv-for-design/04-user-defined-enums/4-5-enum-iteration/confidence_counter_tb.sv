module confidence_counter_tb;
  logic synced=0, compare=0, resetN=0, clock=0;
  logic in_sync;

  confidence_counter dut (.synced(synced), .compare(compare),
                          .resetN(resetN), .clock(clock),
                          .in_sync(in_sync));
  always #5 clock = ~clock;

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, confidence_counter_tb);
    @(posedge clock); resetN = 1;
    compare = 1; synced = 1;
    // Need 8 ticks to get from cnt0 to cnt8 (in_sync set)
    repeat (10) @(posedge clock);
    if (in_sync !== 1'b1) $fatal(1, "in_sync should be 1 after 8 advances");
    $display("confidence_counter_tb PASS — in_sync asserted");
    $finish;
  end
endmodule
