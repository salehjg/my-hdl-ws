module main_bus_tb;
  logic clock = 0, resetN = 1, active;
  top dut (.clock(clock), .resetN(resetN), .active(active));
  always #5 clock = ~clock;

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, main_bus_tb);
    resetN = 0; #12 resetN = 1;
    repeat (4) @(posedge clock); #1;
    // after request asserts and grant follows, active (req&grant) should be 1
    if (!active) $fatal(1, "interface external-port wiring failed");
    $display("main_bus_tb PASS (interface with external ports)");
    $finish;
  end
endmodule
