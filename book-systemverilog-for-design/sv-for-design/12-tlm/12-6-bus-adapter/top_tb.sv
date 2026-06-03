module top_tb;
  logic clk = 0;
  always #5 clk = ~clk;

  top dut (.clk(clk));

  logic [31:0] d;

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, top_tb);

    // drive the RTL slave entirely through transaction-level task calls
    dut.u_m.bus_write(8'h05, 32'hFEED_FACE);
    dut.u_m.bus_write(8'h0A, 32'h0BAD_C0DE);

    dut.u_m.bus_read(8'h05, d);
    if (d !== 32'hFEED_FACE) $fatal(1, "read @0x05 = %h", d);
    dut.u_m.bus_read(8'h0A, d);
    if (d !== 32'h0BAD_C0DE) $fatal(1, "read @0x0A = %h", d);

    $display("top_tb PASS (adapter drove RTL slave via transactions)");
    $finish;
  end
endmodule
