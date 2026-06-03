module seq_detect_tb;
  logic clk = 0, resetN = 0, din = 0, found;
  int   hits = 0;
  logic [6:0] stream = 7'b1011011;

  seq_detect dut (.clk(clk), .resetN(resetN), .din(din), .found(found));
  always #5 clk = ~clk;

  task automatic send (input logic b);
    din = b; @(posedge clk); #1 if (found) hits++;
  endtask

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, seq_detect_tb);
    #12 resetN = 1;
    for (int i = 6; i >= 0; i--) send(stream[i]);
    // one-hot check: state must always have exactly one bit set after reset
    if (hits != 2) $fatal(1, "expected 2 detections, got %0d", hits);
    if ($countones(dut.state) != 1) $fatal(1, "state not one-hot: %b", dut.state);
    $display("seq_detect_tb PASS (one-hot, %0d detections)", hits);
    $finish;
  end
endmodule
