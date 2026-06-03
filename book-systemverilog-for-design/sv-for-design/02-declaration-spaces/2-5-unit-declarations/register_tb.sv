module register_tb;
  // VERSION, instruction_word_t, log2 and resetN all come from $unit.

  logic              clock = 0;
  instruction_word_t d, q;

  register dut (.q(q), .d(d), .clock(clock));
  always #5 clock = ~clock;

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, register_tb);

    $display("VERSION = %s", VERSION);
    $display("log2(64) = %0d", log2(64));     // expect 6
    if (log2(64) != 6) $fatal(1, "log2 broken");

    // pulse external reset
    resetN = 0; @(posedge clock); resetN = 1;
    if (q !== '0) $fatal(1, "reset did not clear q");

    d.address = 32'hCAFEF00D;
    d.data    = 32'hDEADBEEF;
    d.opcode  = 8'h5A;
    @(posedge clock); #1;
    if (q !== d) $fatal(1, "register did not capture");

    $display("register_tb PASS");
    $finish;
  end
endmodule
