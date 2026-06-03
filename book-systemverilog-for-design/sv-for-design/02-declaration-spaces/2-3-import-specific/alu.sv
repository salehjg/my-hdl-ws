// Example 2-3 (book p. 11) — Importing specific package items into a module.
//
// The port type still needs to be referenced with the full `definitions::`
// prefix because the import statements come after the module declaration.
// Inside the module body the imported names can be used as if locally
// declared.
//
// NOTE (book p. 12): importing the enum typedef does NOT also import the
// enum *labels*. Each label (ADD, SUB, MUL) has to be imported on its own.

module alu (
  input  definitions::instruction_t IW,
  input  logic                       clock,
  output logic [31:0]                result
);
  import definitions::ADD;
  import definitions::SUB;
  import definitions::MUL;
  import definitions::multiplier;

  always_ff @(posedge clock) begin
    case (IW.opcode)
      ADD : result <= IW.a + IW.b;
      SUB : result <= IW.a - IW.b;
      MUL : result <= multiplier(IW.a, IW.b);
    endcase
  end
endmodule
