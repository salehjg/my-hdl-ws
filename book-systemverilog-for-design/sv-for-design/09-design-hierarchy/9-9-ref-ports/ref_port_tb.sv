module ref_port_tb;
  logic [7:0] total;

  top dut (.total(total));

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, ref_port_tb);
    #1;
    if (total !== 8'd10) $fatal(1, "ref-port sum=%0d expected 10", total);
    $display("ref_port_tb PASS (sum=%0d via ref port)", total);
    $finish;
  end
endmodule
