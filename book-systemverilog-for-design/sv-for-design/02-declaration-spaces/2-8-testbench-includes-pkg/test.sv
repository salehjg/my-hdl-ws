// Example 2-8 (book p. 23) — A testbench file that ``include``s the
// conditionally-compiled package file. The testbench file is compiled
// first in the file list, so this `include is what populates the shared
// $unit space. The DUT file (alu.sv) then sees instruction_t / ADD /
// multiplier without any further work.

`include "definitions.pkg"

module test;
  instruction_t test_word;
  logic [31:0]  alu_out;
  logic         clock = 0;

  alu dut (.IW(test_word), .result(alu_out), .clock(clock));

  always #10 clock = ~clock;

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, test);

    @(negedge clock);
    test_word.a = 5;
    test_word.b = 7;
    test_word.opcode = ADD;
    @(negedge clock);
    $display("alu_out = %0d (expected 12)", alu_out);
    if (alu_out != 32'd12) $fatal(1, "ADD failed");
    $display("test PASS");
    $finish;
  end
endmodule
