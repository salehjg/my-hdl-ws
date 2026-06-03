module illegal_legal_tb;
  logic [63:0] a, b, sum;
  wire         carry;

  add_and_increment dut (.sum(sum), .carry(carry), .a(a), .b(b));

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, illegal_legal_tb);
    a = 64'd100; b = 64'd200; #1;
    assert (sum === 64'd301) else $fatal(1, "sum=%0d", sum);
    $display("illegal_legal_tb PASS (sum=%0d carry=%b)", sum, carry);
    $finish;
  end
endmodule
