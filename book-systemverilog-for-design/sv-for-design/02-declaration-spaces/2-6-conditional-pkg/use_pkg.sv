// Tiny module + testbench that `includes the conditionally-compiled package
// and uses every item in it, so this folder is runnable standalone.

`include "definitions.pkg"

module use_pkg_tb;
  instruction_t IW;
  logic [31:0]  product;

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, use_pkg_tb);

    $display("VERSION = %s", VERSION);
    IW.a = 32'd6; IW.b = 32'd7; IW.opcode = MUL;
    product = multiplier(IW.a, IW.b);

    if (product != 32'd42) $fatal(1, "multiplier returned %0d", product);
    $display("use_pkg_tb PASS");
    $finish;
  end
endmodule
