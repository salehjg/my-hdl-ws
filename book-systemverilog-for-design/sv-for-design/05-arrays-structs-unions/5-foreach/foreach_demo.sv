// The foreach array looping construct (book §5.4, p. 130).
//
// foreach names the array and lists one loop variable per dimension you want
// to iterate. Loop variables are automatic, read-only, local to the loop,
// and implicitly typed to the array index type.

module foreach_demo;
  int  sum [1:8][1:3];                 // 2-D unpacked array

  // a CRC generator: one check bit per byte of a 128-bit vector, modeled as
  // 16 packed bytes; foreach iterates just the outer (byte) dimension.
  function automatic logic [15:0] gen_crc (input logic [15:0][7:0] d);
    foreach (gen_crc[i]) gen_crc[i] = ^d[i];
  endfunction

  logic [15:0][7:0] data;
  logic [15:0]      crc;

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, foreach_demo);

    // multi-dimensional foreach: nested loops, outer = i, inner = j
    foreach (sum[i,j]) sum[i][j] = i + j;
    assert (sum[8][3] == 11) else $fatal(1, "sum[8][3]=%0d", sum[8][3]);
    assert (sum[1][1] ==  2) else $fatal(1, "sum[1][1]=%0d", sum[1][1]);

    // single-variable foreach over the first dimension of a packed array
    foreach (data[i]) data[i] = i;       // byte i holds value i
    crc = gen_crc(data);
    // byte 3 = 0x03 -> parity ^3 = 0; byte 7 = 0x07 -> parity = 1
    assert (crc[3] === (^8'd3)) else $fatal(1, "crc[3] wrong");
    assert (crc[7] === (^8'd7)) else $fatal(1, "crc[7] wrong");

    $display("foreach_demo PASS");
    $finish;
  end
endmodule
