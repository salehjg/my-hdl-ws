// Named argument passing + default argument values
// (book §6.3.5 p. 156, §6.3.9 p. 159).

module args_demo;
  // divide: order of numerator/denominator matters — named passing makes
  // the call self-documenting.
  function int divide (input int numerator, denominator);
    if (denominator == 0) begin
      $display("Error! divide by zero");
      return 0;
    end
    else
      return numerator / denominator;
  endfunction

  // incrementer: count has a default of 0, step a default of 1, so a call
  // can pass just the value it cares about.
  function int incrementer (int count = 0, step = 1);
    return count + step;
  endfunction

  int r;

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, args_demo);

    // ---- named argument passing (any order) ----
    r = divide(.denominator(4), .numerator(20));
    if (r != 5) $fatal(1, "named-arg divide: %0d", r);

    // ---- default argument values ----
    r = incrementer(10);        // step defaults to 1 -> 11
    if (r != 11) $fatal(1, "default step: %0d", r);
    r = incrementer(10, 5);     // explicit step -> 15
    if (r != 15) $fatal(1, "explicit step: %0d", r);
    r = incrementer();          // both defaults -> 1
    if (r != 1)  $fatal(1, "both defaults: %0d", r);

    $display("args_demo PASS");
    $finish;
  end
endmodule
