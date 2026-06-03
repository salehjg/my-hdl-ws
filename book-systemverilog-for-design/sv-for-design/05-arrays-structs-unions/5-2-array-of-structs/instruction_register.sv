import definitions::*;

module instruction_register (
  output instr_t [0:31]    instr_reg,    // packed array of 32 structures
  input  data_t            operand_a,
  input  data_t            operand_b,
  input  operand_type_t    op_type,
  input  opcode_t          opcode,
  input  logic [4:0]       write_pointer
);
  always @(write_pointer) begin
    instr_reg[write_pointer].op_type = op_type;
    instr_reg[write_pointer].opc     = opcode;

    // store the operands using the union view selected by op_type
    if (op_type == SIGNED) begin
      instr_reg[write_pointer].op_a.s_data = operand_a.s_data;
      instr_reg[write_pointer].op_b.s_data = operand_b.s_data;
    end
    else begin
      instr_reg[write_pointer].op_a.u_data = operand_a.u_data;
      instr_reg[write_pointer].op_b.u_data = operand_b.u_data;
    end
  end
endmodule
