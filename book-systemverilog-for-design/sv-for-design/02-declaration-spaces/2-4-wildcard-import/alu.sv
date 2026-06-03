// Example 2-4 (book p. 13) — Using a wildcard package import.
//
// `import definitions::*;` adds the package to the search path. Items are
// only "really" imported when first referenced, so unused names from the
// package don't end up in the local scope. Local declarations and explicit
// imports always win over wildcard imports.

module alu (
  input  definitions::instruction_t IW,
  input  logic                       clock,
  output logic [31:0]                result
);
  import definitions::*;

  always_ff @(posedge clock) begin
    case (IW.opcode)
      ADD : result <= IW.a + IW.b;
      SUB : result <= IW.a - IW.b;
      MUL : result <= multiplier(IW.a, IW.b);
    endcase
  end
endmodule
