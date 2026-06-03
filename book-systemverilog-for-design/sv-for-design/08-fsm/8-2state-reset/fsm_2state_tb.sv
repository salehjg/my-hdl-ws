module fsm_2state_tb;
  bit clk = 0, resetN = 1, go = 0;   // resetN initialized to its INACTIVE value
  bit busy, done;

  fsm_2state dut (.clk(clk), .resetN(resetN), .go(go), .busy(busy), .done(done));
  always #5 clk = ~clk;

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, fsm_2state_tb);
    // assert reset at time 0 (1 -> 0 produces a real event for async reset)
    resetN = 0;
    #12 resetN = 1;                  // release reset between clock edges

    go = 1;                          // request before the next posedge
    @(posedge clk); #1; go = 0;      // this edge: IDLE -> RUN
    if (!busy) $fatal(1, "expected busy in RUN");
    @(posedge clk); #1;             // this edge: RUN -> FIN
    if (!done) $fatal(1, "expected done in FIN");
    $display("fsm_2state_tb PASS");
    $finish;
  end
endmodule
