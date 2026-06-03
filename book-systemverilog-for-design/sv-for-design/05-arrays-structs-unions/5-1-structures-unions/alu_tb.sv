module alu_tb;
  import definitions::*;
  instr_t IW;
  data_t  alu_out;

  alu dut (.IW(IW), .alu_out(alu_out));

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, alu_tb);

    // signed: -10 + 3 = -7
    IW.op_type = SIGNED; IW.opc = ADD;
    IW.op_a.s_data = -10; IW.op_b.s_data = 3; #1;
    assert (alu_out.s_data == -7) else $fatal(1, "signed ADD: %0d", alu_out.s_data);

    // signed shift right arithmetic: -16 >>> 2 = -4
    IW.opc = SR; IW.op_a.s_data = -16; #1;
    assert (alu_out.s_data == -4) else $fatal(1, "signed SR: %0d", alu_out.s_data);

    // unsigned: 10 * 5 = 50
    IW.op_type = UNSIGNED; IW.opc = MULT;
    IW.op_a.u_data = 10; IW.op_b.u_data = 5; #1;
    assert (alu_out.u_data == 50) else $fatal(1, "unsigned MULT: %0d", alu_out.u_data);

    $display("alu_tb PASS");
    $finish;
  end
endmodule
