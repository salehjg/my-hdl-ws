// Example 2-1 (book p. 9) — A package definition.
//
// A SystemVerilog package gives a single place to put parameters, typedefs,
// enums and (automatic) functions that need to be shared across modules.

package definitions;
  parameter VERSION = "1.1";

  typedef enum {ADD, SUB, MUL} opcodes_t;

  typedef struct {
    logic [31:0] a, b;
    opcodes_t    opcode;
  } instruction_t;

  // automatic so multiple modules can reference it after synthesis (see
  // book p. 14 — synthesis duplicates the function into each caller).
  function automatic [31:0] multiplier (input [31:0] a, b);
    // For a real design, replace this with a custom multiplier.
    return a * b;
  endfunction
endpackage
