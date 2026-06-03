// Example 7-1 (book p. 175) — Using SystemVerilog assignment operators.
//
// SystemVerilog adds the C-style operators:
//   ++  --                       increment / decrement
//   +=  -=  *=  /=  %=           arithmetic assignment
//   &=  |=  ^=                   bitwise assignment
//   <<=  >>=  <<<=  >>>=         shift assignment
//
// They are procedural statements (not expressions inside other expressions),
// which keeps them synthesizable and unambiguous.

module ops;
  logic [7:0] a, b, count;

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, ops);

    a = 8'd10;
    a++;                 assert (a == 11) else $fatal(1, "++");
    a--;                 assert (a == 10) else $fatal(1, "--");

    a += 8'd5;           assert (a == 15) else $fatal(1, "+=");
    a -= 8'd3;           assert (a == 12) else $fatal(1, "-=");
    a *= 8'd2;           assert (a == 24) else $fatal(1, "*=");
    a /= 8'd4;           assert (a == 6)  else $fatal(1, "/=");
    a %= 8'd4;           assert (a == 2)  else $fatal(1, "%%=");

    b = 8'b1010_1010;
    b &= 8'b1100_1100;   assert (b == 8'b1000_1000) else $fatal(1, "&=");
    b |= 8'b0000_1111;   assert (b == 8'b1000_1111) else $fatal(1, "|=");
    b ^= 8'b1111_1111;   assert (b == 8'b0111_0000) else $fatal(1, "^=");

    b = 8'd1;
    b <<= 3;             assert (b == 8'd8) else $fatal(1, "<<=");
    b >>= 1;             assert (b == 8'd4) else $fatal(1, ">>=");

    // a typical use: a counter loop with ++
    count = 0;
    for (int i = 0; i < 16; i++) count++;
    assert (count == 16) else $fatal(1, "loop count=%0d", count);

    $display("ops PASS");
    $finish;
  end
endmodule
