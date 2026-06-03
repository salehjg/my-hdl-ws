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
    #12 resetN = 1;                 // release reset between clock edges
    instruction = FETCH;
    repeat (4) @(posedge clock);
    if (!saw_read) $fatal(1, "never saw read=1 in LOAD/FETCH");
    instruction = WRITE;
    repeat (4) @(posedge clock);
    if (!saw_write) $fatal(1, "never saw write=1 in STORE/WRITE");
    $display("controller_tb PASS");
    $finish;
  end
endmodule
