module top_tb;
  logic [7:0]  in8,  out8;
  logic [31:0] in32, out32;

  top dut (.in8(in8), .in32(in32), .out8(out8), .out32(out32));

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, top_tb);
    in8 = 8'hC3; in32 = 32'hDEAD_BEEF; #1;
    if (out8  !== 8'hC3)        $fatal(1, "8-bit bus: %h", out8);
    if (out32 !== 32'hDEAD_BEEF) $fatal(1, "32-bit bus: %h", out32);
    $display("top_tb PASS (parameterized interface, 8b & 32b)");
    $finish;
  end
endmodule
