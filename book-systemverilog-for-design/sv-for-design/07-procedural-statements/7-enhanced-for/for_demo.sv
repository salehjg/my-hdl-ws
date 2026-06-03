// Enhanced for loops (book §7.3).
//
//   * loop-control variable declared inside the for header (loop-local)
//   * multiple initial and step assignments separated by commas

module for_demo;
  int sum;
  int converge;

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, for_demo);

    // loop-local i: doesn't leak into the surrounding scope
    sum = 0;
    for (int i = 1; i <= 10; i++) sum += i;
    assert (sum == 55) else $fatal(1, "sum=%0d", sum);

    // multiple init + multiple step: i counts up, j counts down, meet middle
    converge = 0;
    for (int i = 0, j = 10; i < j; i++, j--) converge++;
    assert (converge == 5) else $fatal(1, "converge=%0d", converge);

    $display("for_demo PASS");
    $finish;
  end
endmodule
