module poly_adder_tb;
  // byte-wide instance
  logic [7:0]  a8, b8, s8;
  // 32-bit instance from the very same module
  logic [31:0] a32, b32, s32;

  poly_adder #(.T(logic [7:0]))  u8  (.a(a8),  .b(b8),  .sum(s8));
  poly_adder #(.T(logic [31:0])) u32 (.a(a32), .b(b32), .sum(s32));

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, poly_adder_tb);

    a8  = 8'd200;  b8  = 8'd100;   #1;   // 300 wraps to 44 in 8 bits
    if (s8  !== 8'd44)        $fatal(1, "8-bit sum=%0d", s8);

    a32 = 32'd200; b32 = 32'd100;  #1;   // 300, no wrap in 32 bits
    if (s32 !== 32'd300)      $fatal(1, "32-bit sum=%0d", s32);

    $display("poly_adder_tb PASS (one module, two widths)");
    $finish;
  end
endmodule
