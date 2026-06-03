// Example 3-3 (book p. 65) — Applying reset at simulation time zero with
// 2-state types.

module counter (
  input  wire         clock, resetN,
  output logic [15:0] count
);
  always @(posedge clock, negedge resetN)
    if (!resetN) count <= 0;   // active-low asynchronous reset
    else         count <= count + 1;
endmodule

module test;
  wire [15:0] count;
  bit         clock;
  bit         resetN = 1;      // initialize reset to its INACTIVE value
                               //  -> guarantees a 1->0 event at time 0

  counter dut (clock, resetN, count);

  always #10 clock = ~clock;

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, test);
    resetN = 0;                // assert reset at time 0
    #2 resetN = 1;             // de-assert before the first posedge
    $display("\n  count = %0d (expect 0)\n", count);
    if (count !== 16'd0) $fatal(1, "counter did not reset to 0");
    $display("test PASS");
    #1 $finish;
  end
endmodule
