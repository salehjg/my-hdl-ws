// Packed vs unpacked arrays, slices, copying, and query functions
// (book §5.3 p. 113, §5.5 p. 132, §5.6 p. 134).

module array_demo;
  // packed arrays are just multi-dimensional vectors
  logic [1:0][1:0][7:0] a;        // 3-D packed array, 32 bits total

  // packed copying with size mismatch follows vector truncate/extend rules
  bit   [1:0][15:0] p32;          // 32-bit 2-state
  logic [3:0][ 7:0] q32;          // 32-bit 4-state
  logic [15:0]      r16;
  logic [39:0]      s40;

  // unpacked arrays copy element-by-element; layout+type must match exactly
  logic [31:0] mem_a [0:3];
  logic [31:0] mem_b [0:3];

  // an array-of-arrays: unpacked array of packed 64-bit words (a memory)
  logic [63:0] mem [0:1023];

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, array_demo);

    // ---- packed array assignment forms (book p. 123) ----
    a[1][1][0] = 1'b0;            // one bit
    a          = 32'hF1A3_C5E7;   // whole array as a vector
    a[1][0][3:0] = 4'hF;          // part select
    a[0]       = 16'hFACE;        // a slice
    assert (a[0] === 16'hFACE) else $fatal(1, "packed slice");

    // ---- packed-to-packed copy: truncate / zero-extend ----
    p32 = 32'hDEAD_BEEF;
    q32 = p32;                    // same size, straight copy
    assert (q32 === 32'hDEAD_BEEF) else $fatal(1, "p->q copy");
    r16 = p32;                    // upper 16 bits truncated
    assert (r16 === 16'hBEEF) else $fatal(1, "truncate");
    s40 = p32;                    // upper 8 bits zero-filled
    assert (s40 === 40'h00_DEAD_BEEF) else $fatal(1, "zero-extend");

    // ---- unpacked array copy (matching layout+type) ----
    foreach (mem_a[i]) mem_a[i] = i * 32'h1111_1111;
    mem_b = mem_a;
    assert (mem_b[3] === 32'h3333_3333) else $fatal(1, "unpacked copy");

    // ---- query functions (book §5.5) ----
    assert ($bits(a)        == 32)   else $fatal(1, "$bits(a)=%0d", $bits(a));
    assert ($size(mem, 1)   == 1024) else $fatal(1, "$size(mem)=%0d", $size(mem,1));
    assert ($dimensions(mem) >= 1)   else $fatal(1, "$dimensions");

    $display("array_demo PASS");
    $finish;
  end
endmodule
