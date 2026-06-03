// This testbench applies a real reset pulse so the FSM does advance even in
// the general-`always` version (the lock-up in the book is a time-zero
// subtlety; a proper reset edge gets it going). Compare with 6-2.
module controller_tb;
  import chip_types::*;
  logic   clock = 0, resetN = 0;
  instr_t instruction = FETCH;
  logic   read, write;
  logic   saw_read = 0, saw_write = 0;

  controller dut (.read(read), .write(write),
                  .instruction(instruction),
                  .clock(clock), .resetN(resetN));
  always #5 clock = ~clock;

  always @(posedge clock) begin
    if (read)  saw_read  <= 1;
    if (write) saw_write <= 1;
  end

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, controller_tb);
    #12 resetN = 1;
    instruction = FETCH;
    repeat (4) @(posedge clock);
    if (!saw_read) $fatal(1, "never saw read (FSM may be locked — see 6-2)");
    instruction = WRITE;
    repeat (4) @(posedge clock);
    if (!saw_write) $fatal(1, "never saw write");
    $display("controller_tb PASS");
    $finish;
  end
endmodule
