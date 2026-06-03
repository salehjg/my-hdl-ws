module compare_tb;
  logic [63:0] a, b;
  logic        lt, eq, gt;

  compare dut (.lt(lt), .eq(eq), .gt(gt), .a(a), .b(b));

  task check(input [63:0] av, bv,
             input logic elt, eeq, egt);
    a = av; b = bv; #1;
    assert (lt === elt && eq === eeq && gt === egt) else
      $fatal(1, "a=%0d b=%0d -> lt=%b eq=%b gt=%b (expected %b %b %b)",
             av, bv, lt, eq, gt, elt, eeq, egt);
  endtask

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, compare_tb);
    check(10, 20, 1, 0, 0);
    check(20, 10, 0, 0, 1);
    check( 7,  7, 0, 1, 0);
    $display("compare_tb PASS");
    $finish;
  end
endmodule
