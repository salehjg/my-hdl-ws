// 2-state vs 4-state built-in types (book §3.3, p. 42-46).
//
// SystemVerilog adds C-style 2-state types alongside Verilog's 4-state ones.
// 4-state types start at X at time 0; 2-state types start at 0 deterministically.
//
//   1-bit  4-state : logic, reg
//   1-bit  2-state : bit
//   8-bit  2-state : byte
//  16-bit  2-state : shortint
//  32-bit  2-state : int       (signed by default)
//  64-bit  2-state : longint
//
// `var` is an optional prefix that documents "this is a variable, not a net".

module types_demo;
  logic    [3:0]  l4;     // 4-state
  bit      [3:0]  b4;     // 2-state
  byte     by;
  shortint sh;
  int      i;
  longint  li;

  // unsigned override on the otherwise-signed C-like types
  int      unsigned u;

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, types_demo);

    // 2-state defaults to 0; 4-state would have started X.
    if (b4 !== 4'd0) $fatal(1, "bit did not init to 0");

    // assign a 4-state X to a 2-state -> gets mapped to 0 (Table 3-1, p. 49)
    l4 = 4'bx1z0;
    b4 = l4;
    if (b4 !== 4'b0100)
      $fatal(1, "4->2-state mapping wrong: l4=%b b4=%b", l4, b4);

    // size + sign sanity
    by = -8'sd1;     // byte is signed
    sh = 16'sd32767;
    i  = -32'sd1;
    li = 64'd1 << 40;
    u  = i;          // bit-cast: signed -1 becomes 0xFFFFFFFF unsigned

    if (by !== -1)         $fatal(1, "byte sign broken: %0d", by);
    if (li !== (1 << 40))  $fatal(1, "longint bad");
    if (u  !== 32'hFFFFFFFF) $fatal(1, "int unsigned reinterp wrong: %h", u);

    $display("types_demo PASS");
    $finish;
  end
endmodule
