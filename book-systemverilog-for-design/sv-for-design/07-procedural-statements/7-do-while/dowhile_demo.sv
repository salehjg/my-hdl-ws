// The bottom-testing do...while loop (book §7.4).
//
// The body always runs at least once, then the condition is tested at the
// bottom — handy for "process, then check if more remains" patterns.

module dowhile_demo;
  // count significant bits: shift until the value is zero
  function automatic int sig_bits (input logic [15:0] v);
    int n = 0;
    do begin
      n++;
      v >>= 1;
    end while (v != 0);
    return n;
  endfunction

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, dowhile_demo);

    // 0x0001 -> 1 significant bit (body runs once even though v becomes 0)
    assert (sig_bits(16'h0001) == 1) else $fatal(1, "sig_bits(1)");
    // 0x00FF -> 8
    assert (sig_bits(16'h00FF) == 8) else $fatal(1, "sig_bits(0xFF)");
    // 0x8000 -> 16
    assert (sig_bits(16'h8000) == 16) else $fatal(1, "sig_bits(0x8000)");
    // even 0 runs the body once -> 1
    assert (sig_bits(16'h0000) == 1) else $fatal(1, "sig_bits(0)");

    $display("dowhile_demo PASS");
    $finish;
  end
endmodule
