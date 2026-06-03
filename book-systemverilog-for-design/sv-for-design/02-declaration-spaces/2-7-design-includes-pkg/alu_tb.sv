// Testbench paired with the include-style design above. The package is
// already in $unit thanks to alu.sv `including it first, so this file
// doesn't have to `include it again — the `ifndef guard would skip it
// anyway.

module alu_tb;
  instruction_t test_word;
  logic [31:0]  alu_out;

  alu dut (.IW(test_word), .result(alu_out), .clock(1'b0));

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, alu_tb);

    test_word.a = 32'd5;
    test_word.b = 32'd7;
    test_word.opcode = ADD; #1;
    if (alu_out != 32'd12) $fatal(1, "ADD: got %0d", alu_out);

    test_word.opcode = MUL; #1;
    if (alu_out != 32'd35) $fatal(1, "MUL: got %0d", alu_out);

    $display("alu_tb PASS (alu_out = %0d, expected 35)", alu_out);
    $finish;
  end
endmodule
