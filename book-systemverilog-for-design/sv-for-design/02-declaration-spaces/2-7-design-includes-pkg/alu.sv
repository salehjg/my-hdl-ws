// Example 2-7 (book p. 23) — A design file that ``include``s the
// conditionally-compiled package file from 2-6. Because the package is
// imported into $unit by the .pkg file, the port type `instruction_t` and
// the enum labels can be used here without any further `import` or `::`.

`include "definitions.pkg"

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
