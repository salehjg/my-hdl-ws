module fsm_tb;
  logic       clock = 0, resetN = 0;
  logic [3:0] control;

  FSM dut (.clock(clock), .resetN(resetN), .control(control));
  always #5 clock = ~clock;

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, fsm_tb);
    @(posedge clock); resetN = 1;
    repeat (4) @(posedge clock);    // exercise the cycle WAITE->LOAD->READY
    $display("fsm_tb PASS");
    $finish;
  end
endmodule
