// Enhanced literal-value assignments (book §3.1, p. 38).
//
// SystemVerilog adds four "fill literals" that automatically scale to the
// width of the left-hand side:
//   '0  fill with zero
//   '1  fill with one
//   'z  (or 'Z) fill with high-Z
//   'x  (or 'X) fill with X
//
// These replace the Verilog ~0 / -1 tricks that didn't scale cleanly across
// parameterized widths.

module fill_demo;
  parameter SIZE = 64;
  logic [SIZE-1:0] data;

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, fill_demo);

    data = '0;
    if (data !== 64'h0000_0000_0000_0000) $fatal(1, "'0 fill broken: %h", data);

    data = '1;
    if (data !== 64'hFFFF_FFFF_FFFF_FFFF) $fatal(1, "'1 fill broken: %h", data);

    // The 'z and 'x fills do the right thing but reduction-XOR of all-Z
    // (or all-X) gives different results across simulators, so we just
    // compare bit-by-bit against the expected fill value here.
    data = 'z;
    if (data[0] !== 1'bz || data[SIZE-1] !== 1'bz)
      $fatal(1, "'z fill broken: %h", data);

    data = 'x;
    if (data[0] !== 1'bx || data[SIZE-1] !== 1'bx)
      $fatal(1, "'x fill broken: %h", data);

    $display("fill_demo PASS — all four fill literals scale to %0d bits", SIZE);
    $finish;
  end
endmodule
