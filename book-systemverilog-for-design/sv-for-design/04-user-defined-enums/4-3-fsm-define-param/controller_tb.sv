module controller_tb;
  logic       clock = 0, resetN = 0;
  logic [2:0] instruction = `FETCH;
  logic       read, write;
  logic       saw_read = 0, saw_write = 0;

  controller dut (.read(read), .write(write),
                  .instruction(instruction),
                  .clock(clock), .resetN(resetN));
  always #5 clock = ~clock;

  // Latch the fact that read/write were ever asserted, so the checks don't
  // depend on catching the exact cycle.
  always @(posedge clock) begin
    if (read)  saw_read  <= 1;
    if (write) saw_write <= 1;
  end

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, controller_tb);
    #12 resetN = 1;                 // release reset between clock edges
    instruction = `FETCH;
    // FSM cycles WAITE -> LOAD -> STORE -> WAITE. In LOAD with FETCH it
    // asserts read; in STORE with WRITE it asserts write. Run long enough
    // to see both, switching the instruction partway through.
    repeat (4) @(posedge clock);
    if (!saw_read) $fatal(1, "never saw read=1 in LOAD/FETCH");
    instruction = `WRITE;
    repeat (4) @(posedge clock);
    if (!saw_write) $fatal(1, "never saw write=1 in STORE/WRITE");
    $display("controller_tb PASS");
    $finish;
  end
endmodule
