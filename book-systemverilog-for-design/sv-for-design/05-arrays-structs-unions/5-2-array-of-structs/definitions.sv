// Example 5-2 (book p. 129) — Using arrays of structures to model an
// instruction register.

package definitions;
  typedef enum {ADD, SUB, MULT, DIV, SL, SR} opcode_t;
  typedef enum {UNSIGNED, SIGNED}            operand_type_t;

  typedef union packed {
    logic        [31:0] u_data;
    logic signed [31:0] s_data;
  } data_t;

  typedef struct packed {
    opcode_t       opc;
    operand_type_t op_type;
    data_t         op_a;
    data_t         op_b;
  } instr_t;
endpackage
