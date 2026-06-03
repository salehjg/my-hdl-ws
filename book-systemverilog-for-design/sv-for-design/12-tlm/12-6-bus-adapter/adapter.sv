// Examples 12-4/12-6/12-7 (book pp. 341-348) — a master adapter (transactor).
//
// An adapter / bus-functional model bridges the transaction level and the
// pin level: it exposes transaction *tasks* (bus_write/bus_read) to the test,
// and turns each call into actual clocked bus activity to a slave. This lets
// a high-level test drive a real RTL slave.

// ---- RTL slave: a simple synchronous memory on a pin-level bus ----
module mem_slave #(parameter int AW = 8, DW = 32) (
  input  logic          clk,
  input  logic [AW-1:0] addr,
  input  logic [DW-1:0] wdata,
  input  logic          wr, rd,
  output logic [DW-1:0] rdata
);
  logic [DW-1:0] array [0:(1<<AW)-1];
  always_ff @(posedge clk) begin
    if (wr) array[addr] <= wdata;
    if (rd) rdata       <= array[addr];
  end
endmodule

// ---- master adapter: transaction tasks -> pin-level bus cycles ----
module master_adapter #(parameter int AW = 8, DW = 32) (
  input  logic          clk,
  output logic [AW-1:0] addr,
  output logic [DW-1:0] wdata,
  output logic          wr, rd,
  input  logic [DW-1:0] rdata
);
  initial begin addr = '0; wdata = '0; wr = 0; rd = 0; end

  task automatic bus_write (input logic [AW-1:0] a, input logic [DW-1:0] d);
    @(posedge clk);
    addr <= a; wdata <= d; wr <= 1;
    @(posedge clk);
    wr <= 0;
  endtask

  task automatic bus_read (input logic [AW-1:0] a, output logic [DW-1:0] d);
    @(posedge clk);
    addr <= a; rd <= 1;
    @(posedge clk);
    rd <= 0;
    @(posedge clk);               // slave registers rdata one cycle later
    d = rdata;
  endtask
endmodule

module top (input logic clk);
  localparam AW = 8, DW = 32;
  logic [AW-1:0] addr;
  logic [DW-1:0] wdata, rdata;
  logic          wr, rd;

  master_adapter #(AW, DW) u_m (.clk, .addr, .wdata, .wr, .rd, .rdata);
  mem_slave      #(AW, DW) u_s (.clk, .addr, .wdata, .wr, .rd, .rdata);
endmodule
