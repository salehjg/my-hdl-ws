module top_tb;
  logic ok;
  top dut (.ok(ok));

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, top_tb);
    #10;
    if (!ok) $fatal(1, "TLM interface read-back failed");
    $display("top_tb PASS (TLM across an interface)");
    $finish;
  end
endmodule
