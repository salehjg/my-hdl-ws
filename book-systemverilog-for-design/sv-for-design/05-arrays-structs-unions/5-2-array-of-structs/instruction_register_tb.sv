module instruction_register_tb;
  import definitions::*;
  instr_t [0:31]  instr_reg;
  data_t          operand_a, operand_b;
  operand_type_t  op_type;
  opcode_t        opcode;
  logic [4:0]     write_pointer;

  instruction_register dut (.instr_reg(instr_reg),
                            .operand_a(operand_a), .operand_b(operand_b),
                            .op_type(op_type), .opcode(opcode),
                            .write_pointer(write_pointer));

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, instruction_register_tb);

    // write a signed MULT instruction at slot 5
    operand_a.s_data = -4; operand_b.s_data = 8;
    op_type = SIGNED; opcode = MULT; write_pointer = 5; #1;
    assert (instr_reg[5].opc == MULT)            else $fatal(1, "opc");
    assert (instr_reg[5].op_a.s_data == -4)      else $fatal(1, "op_a");
    assert (instr_reg[5].op_b.s_data ==  8)      else $fatal(1, "op_b");

    // write an unsigned ADD at slot 17
    operand_a.u_data = 100; operand_b.u_data = 23;
    op_type = UNSIGNED; opcode = ADD; write_pointer = 17; #1;
    assert (instr_reg[17].op_a.u_data == 100)    else $fatal(1, "u op_a");
    // slot 5 must be unchanged
    assert (instr_reg[5].opc == MULT)            else $fatal(1, "slot 5 clobbered");

    $display("instruction_register_tb PASS");
    $finish;
  end
endmodule
