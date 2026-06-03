// Examples 7-2 and 7-3 (book pp. 192-193) — unnamed nested begin...end blocks
// vs named begin / named end blocks.
//
// Naming a block (begin : name ... end : name) gives a scope for local
// variables and a hierarchical path tools can reference. SystemVerilog also
// lets the matching `end` carry the same name for readability.

module chip (input logic clock);
  int i;                       // module-level i

  always @(posedge clock)
    begin : loop               // named block -> own scope
      int i;                   // local i, distinct from module-level i
      for (i = 0; i <= 3; i++) begin
        // ...
      end
    end : loop                 // named end
endmodule

module blocks;
  logic clock = 0;
  chip dut (.clock(clock));
  always #5 clock = ~clock;

  initial begin : stim         // named test block
    $dumpfile("wave.vcd"); $dumpvars(0, blocks);
    repeat (5) @(negedge clock);
    // hierarchical reference into the named block's local variable
    $display("dut.loop.i = %0d (local), dut.i = %0d (module-level)",
             dut.loop.i, dut.i);
    if (dut.loop.i !== 4)
      $fatal(1, "named-block local i should have ended at 4");
    $display("blocks PASS");
    $finish;
  end : stim
endmodule
