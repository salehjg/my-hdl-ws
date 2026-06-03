// Set-membership `inside` and wildcard equality `==?` (book §7.1.3, §7.1.4).
//
//   expr inside {a, b, [lo:hi]}   true if expr matches any item or range
//   a ==? b                       equality where X/Z bits in b are wildcards

module inside_demo;
  logic [3:0] sel;
  logic       hit;
  logic [7:0] opcode;
  logic       is_load;

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, inside_demo);

    // ---- inside with explicit values and a range ----
    sel = 4'd5;
    hit = sel inside {4'd1, 4'd2, [4'd4:4'd7]};   // 5 is in [4:7]
    assert (hit) else $fatal(1, "inside range failed");

    sel = 4'd9;
    hit = sel inside {4'd1, 4'd2, [4'd4:4'd7]};   // 9 is not
    assert (!hit) else $fatal(1, "inside should be false");

    // ---- ==? wildcard equality (don't-care bits in the pattern) ----
    opcode  = 8'b1010_0011;
    is_load = (opcode ==? 8'b1010_????);          // upper nibble must be A
    assert (is_load) else $fatal(1, "==? wildcard match failed");

    opcode  = 8'b1011_0011;
    is_load = (opcode ==? 8'b1010_????);
    assert (!is_load) else $fatal(1, "==? should not match");

    $display("inside_demo PASS");
    $finish;
  end
endmodule
