// Examples 10-6/10-7/10-8 (book pp. 283-287) — modports.
//
// A modport defines a direction "view" of the interface for one kind of
// connecting module. The `master` view drives addr/wdata/read/write and
// reads rdata; the `slave` (mem) view sees the opposite directions. This
// gives the compiler the same port-direction checking a plain module port
// list provides.

interface bus_if;
  logic [3:0] addr;
  logic [7:0] wdata, rdata;
  logic       read, write;

  modport master (output addr, wdata, read, write, input rdata);
  modport slave  (input  addr, wdata, read, write, output rdata);
endinterface

// 10-7 style: the modport is selected in the module definition's port type.
module master (input logic clk, resetN, bus_if.master b, output logic done);
  typedef enum {INIT, WR, RD, CHK, FIN} st_t;
  st_t st;
  always_ff @(posedge clk, negedge resetN) begin
    if (!resetN) begin
      st <= INIT; b.addr <= 0; b.wdata <= 0; b.read <= 0; b.write <= 0; done <= 0;
    end else begin
      b.read <= 0; b.write <= 0;
      case (st)
        INIT: begin b.addr <= 4'h7; b.wdata <= 8'h5A; b.write <= 1; st <= WR; end
        WR  : begin b.addr <= 4'h7; b.read <= 1;                    st <= RD; end
        RD  :                                                       st <= CHK;
        CHK : begin done <= (b.rdata == 8'h5A);                     st <= FIN; end
        FIN :                                                       st <= FIN;
      endcase
    end
  end
endmodule

module mem (input logic clk, bus_if.slave b);
  logic [7:0] array [0:15];
  always_ff @(posedge clk) begin
    if (b.write) array[b.addr] <= b.wdata;
    if (b.read)  b.rdata       <= array[b.addr];
  end
endmodule

module top (input logic clk, resetN, output logic done);
  bus_if b();
  // 10-6 style: the modport can also be picked at the instance, e.g.
  //   master m (..., .b(b.master), ...);
  master m (.clk(clk), .resetN(resetN), .b(b), .done(done));
  mem    u (.clk(clk), .b(b));
endmodule
