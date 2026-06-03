// Recursive balance adder using `automatic` variables (book §3.7, p. 57).
//
// Each call gets fresh storage for `lo`, `hi`, `mid` so the recursion works
// the way it does in C. A `static` function would *share* those variables
// across all invocations, breaking recursion.

module recursive_add;
  int array [0:7] = '{ 1, 2, 3, 4, 5, 6, 7, 8 };

  function automatic int b_add (input int lo, hi);
    automatic int mid = (lo + hi + 1) >> 1;
    if (lo + 1 != hi)
      return b_add(lo, mid - 1) + b_add(mid, hi);
    else
      return array[lo] + array[hi];
  endfunction

  initial begin
    automatic int total;
    $dumpfile("wave.vcd");
    $dumpvars(0, recursive_add);

    total = b_add(0, 7);     // 1+2+...+8 = 36
    if (total !== 36) $fatal(1, "got %0d expected 36", total);

    $display("recursive_add PASS — sum=%0d", total);
    $finish;
  end
endmodule
