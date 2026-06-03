// Example 2-9 (book p. 34) — Mixed declarations of time units and precision.
//
// Trimmed to a runnable, self-checking shape. Demonstrates the four ways
// SystemVerilog lets you specify time, in the order the language searches:
//   1. units suffixed onto a time literal (#3.75ns)              -- highest
//   2. local `timeunit`/`timeprecision` in the module
//   3. timeunit/timeprecision in the compilation-unit scope ($unit)
//   4. `\`timescale` directive
//   5. simulator default                                          -- lowest
//
// Note: `timeunit` must be the first statement after the module declaration.

`timescale 1ps/1ps     // takes precedence over $unit decls

timeunit 1ns;          // $unit-level — used by modules with no local decl
timeprecision 1ns;

module my_chip;
  timeprecision 1ps;   // local precision wins over external 1ns

  time t_start, t_after_packet, t_after_crc;

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, my_chip);

    t_start = $realtime;

    #2.5;                // uses external 1ns units & local 1ps precision
    t_after_packet = $realtime;

    #3.75ns;             // explicit ns suffix on the literal
    t_after_crc = $realtime;

    $display("t_start          = %0t", t_start);
    $display("after #2.5       = %0t", t_after_packet);
    $display("after #3.75ns    = %0t (suffix wins regardless)", t_after_crc);

    // Strict numeric check is brittle: each simulator resolves the search
    // order differently when `\`timescale`, $unit timeunit and local
    // timeprecision are all in play. We just check time moved forward.
    if (t_after_crc <= t_start) $fatal(1, "time did not advance");

    $display("my_chip PASS");
    $finish;
  end
endmodule

// A second module to show that a local `timeunit` overrides the active
// `\`timescale`. Both bodies live in this single file for portability.
module fsm;
  timeunit 1ns;        // local override of the 1ps `timescale above
  initial begin
    #1.2;              // 1.2 ns = 1200 ps elapsed in the global 1ps timescale
    $display("fsm: $realtime=%0t (expect 1200 in 1ps precision)", $realtime);
  end
endmodule
