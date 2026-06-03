module alu_tb;
  import definitions::*;   // testbench may use wildcard freely

  instruction_t IW;
  logic         clock = 0;
  logic [31:0]  result;

  alu dut (.IW(IW), .clock(clock), .result(result));

  always #5 clock = ~clock;

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, alu_tb);

    // ADD
    IW.a = 32'd3; IW.b = 32'd4; IW.opcode = ADD;
    @(posedge clock); #1;
    assert (result == 32'd7)  else $fatal(1, "ADD: got %0d", result);

    // SUB
    IW.a = 32'd9; IW.b = 32'd2; IW.opcode = SUB;
    @(posedge clock); #1;
    assert (result == 32'd7)  else $fatal(1, "SUB: got %0d", result);

    // MUL
    IW.a = 32'd6; IW.b = 32'd7; IW.opcode = MUL;
    @(posedge clock); #1;
    assert (result == 32'd42) else $fatal(1, "MUL: got %0d", result);

    $display("alu_tb PASS");
    $finish;
  end
endmodule
