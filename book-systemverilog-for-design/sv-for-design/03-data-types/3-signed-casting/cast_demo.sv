// signed/unsigned modifiers and the compile-time cast operator
// (book §3.6 p. 55, §3.9 p. 67).
//
//   <type>'(expr)   cast value to that type   -- e.g. int'(2.0*3.0)
//   <size>'(expr)   cast to that vector size  -- e.g. 16'(2)
//   <sign>'(expr)   cast signed/unsigned      -- e.g. signed'({a, b})

module cast_demo;
  shortint a, b;        // signed 16-bit
  int      y;           // signed 32-bit
  logic [15:0] z;

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, cast_demo);

    // type cast: turn a real expression into an int before using it.
    y = 7 + int'(2.0 * 3.0);
    if (y !== 13) $fatal(1, "type cast wrong: %0d", y);

    // size cast: force the literal 2 to be 16 bits wide before raising.
    z = 16'(2) ** 8;     // 256
    if (z !== 16'd256) $fatal(1, "size cast wrong: %0d", z);

    // sign cast: bit-pattern is unchanged, but the interpretation flips.
    a = -16'sd1;         // all-ones
    b =  16'sd5;
    y = signed'({a, b}); // concat then reinterpret signed
    // {16'hFFFF, 16'h0005} = 32'hFFFF0005 = -65531 as signed int
    if (y !== -65531) $fatal(1, "sign cast wrong: %0d", y);

    $display("cast_demo PASS");
    $finish;
  end
endmodule
