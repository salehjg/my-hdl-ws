// Example 12-1 (book p. 333) — a simple memory subsystem with read and write
// tasks.
//
// At the transaction level the memory's "interface" is a pair of tasks:
// write(addr,data) and read(addr,data). One call transfers a whole
// transaction — no clocks, no handshake pins. This is much faster to write
// and to simulate than an RTL memory, and is ideal for system-level models.

module memory #(parameter int AW = 8, DW = 32) (input logic clk);
  logic [DW-1:0] mem [0:(1<<AW)-1];

  task automatic write (input logic [AW-1:0] addr, input logic [DW-1:0] data);
    mem[addr] = data;
  endtask

  task automatic read (input logic [AW-1:0] addr, output logic [DW-1:0] data);
    data = mem[addr];
  endtask
endmodule

module memory_tb;
  logic clk = 0;
  always #5 clk = ~clk;

  memory #(.AW(8), .DW(32)) m (.clk(clk));

  logic [31:0] rdata;

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, memory_tb);

    // each call is one transaction
    m.write(8'h10, 32'hDEAD_BEEF);
    m.write(8'h20, 32'h1234_5678);

    m.read(8'h10, rdata);
    if (rdata !== 32'hDEAD_BEEF) $fatal(1, "read @0x10 = %h", rdata);
    m.read(8'h20, rdata);
    if (rdata !== 32'h1234_5678) $fatal(1, "read @0x20 = %h", rdata);

    $display("memory_tb PASS (transaction-level read/write)");
    $finish;
  end
endmodule
