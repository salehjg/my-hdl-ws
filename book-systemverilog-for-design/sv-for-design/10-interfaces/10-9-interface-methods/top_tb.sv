module top_tb;
  logic done;
  top dut (.done(done));

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, top_tb);
    #1;
    if (!done) $fatal(1, "interface methods read/write mismatch");
    $display("top_tb PASS (interface methods)");
    $finish;
  end
endmodule
