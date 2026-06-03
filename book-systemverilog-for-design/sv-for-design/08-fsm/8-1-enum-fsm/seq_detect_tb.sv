module seq_detect_tb;
  logic clk = 0, resetN = 0, din = 0, found;
  int   hits = 0;
  logic [6:0] stream = 7'b1011011;   // sent MSB first

  seq_detect dut (.clk(clk), .resetN(resetN), .din(din), .found(found));
  always #5 clk = ~clk;

  // drive one bit per clock, count detections
  task automatic send (input logic b);
    din = b;
    @(posedge clk);
    #1 if (found) hits++;
  endtask

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, seq_detect_tb);
    #12 resetN = 1;
    for (int i = 6; i >= 0; i--) send(stream[i]);
    // "1011011" contains "1011" twice (overlapping): bits[6:3] and bits[3:0]
    if (hits != 2) $fatal(1, "expected 2 detections, got %0d", hits);
    $display("seq_detect_tb PASS (%0d detections)", hits);
    $finish;
  end
endmodule
