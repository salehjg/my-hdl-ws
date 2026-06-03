// New jump statements: break, continue, return (book §7.6).
//
//   break    — exit the innermost loop immediately
//   continue — skip to the next loop iteration
//   return   — exit a task/function (with a value, for functions)

module jump_demo;
  // find first index where the array holds a target value, else -1 (return)
  function automatic int find (input int arr [0:7], input int target);
    foreach (arr[i])
      if (arr[i] == target) return i;     // early return
    return -1;
  endfunction

  // sum only the even elements up to the first negative (continue + break)
  function automatic int sum_even_until_neg (input int arr [0:7]);
    int s = 0;
    foreach (arr[i]) begin
      if (arr[i] < 0)        break;        // stop at first negative
      if (arr[i] % 2 != 0)   continue;     // skip odds
      s += arr[i];
    end
    return s;
  endfunction

  int data [0:7] = '{ 2, 3, 4, 5, -1, 6, 7, 8 };

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, jump_demo);

    assert (find(data, 5)  == 3)  else $fatal(1, "find 5");
    assert (find(data, 99) == -1) else $fatal(1, "find missing");

    // evens before the -1 at index 4: 2 + 4 = 6
    assert (sum_even_until_neg(data) == 6)
      else $fatal(1, "sum=%0d", sum_even_until_neg(data));

    $display("jump_demo PASS");
    $finish;
  end
endmodule
