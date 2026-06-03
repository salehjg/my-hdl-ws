module top_tb;
  logic clk = 0, resetN = 1, done;
  top dut (.clk(clk), .resetN(resetN), .done(done));
  always #5 clk = ~clk;

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, top_tb);
    resetN = 0; #12 resetN = 1;
    repeat (12) @(posedge clk);
    if (!done) $fatal(1, "write/read-back through plain ports failed");
    $display("top_tb PASS (no-interface bus)");
    $finish;
  end
endmodule
