// Bare-bones DUT for the testbench-side example. No `include here — the
// testbench file does that work.
module alu (
  input  instruction_t  IW,
  input  logic           clock,
  output logic [31:0]    result
);
  always_comb begin
    case (IW.opcode)
      ADD : result = IW.a + IW.b;
      SUB : result = IW.a - IW.b;
      MUL : result = multiplier(IW.a, IW.b);
      default: result = '0;
    endcase
  end
endmodule
