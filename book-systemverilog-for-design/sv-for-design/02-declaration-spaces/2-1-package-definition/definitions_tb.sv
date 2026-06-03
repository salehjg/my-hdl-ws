// Self-checking testbench that just exercises every item declared in
// `definitions`. Each subsequent example (2-2..2-4) shows a different way
// to reference these items from inside a synthesizable module.

module definitions_tb;
  import definitions::*;

  instruction_t IW;
  logic [31:0]  product;

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, definitions_tb);

    // exercise the parameter, struct, enum and function
    $display("VERSION = %s", VERSION);

    IW.a      = 32'd6;
    IW.b      = 32'd7;
    IW.opcode = MUL;
    product   = multiplier(IW.a, IW.b);

    assert (IW.opcode == MUL)    else $fatal(1, "enum label mismatch");
    assert (product   == 32'd42) else $fatal(1, "multiplier returned %0d", product);
    assert (VERSION   == "1.1")  else $fatal(1, "VERSION parameter mismatch");

    $display("definitions_tb PASS");
    $finish;
  end
endmodule
