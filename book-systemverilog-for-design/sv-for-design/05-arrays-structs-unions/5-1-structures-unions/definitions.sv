// Example 5-1 (book p. 111-113) — Using structures and unions.
//
// The instruction word is a packed struct. The operand is a packed *union*
// of a signed and an unsigned 32-bit view, so one storage element can be
// read either way depending on op_type.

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
