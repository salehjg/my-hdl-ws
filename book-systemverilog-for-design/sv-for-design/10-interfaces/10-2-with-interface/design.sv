// Example 10-2 / 10-4 / 10-5 (book pp. 270-280) — the same memory bus, but
// the signals are bundled into an `interface`. The master and mem each take
// a single interface port instead of a long signal list, and the top level
// connects them with `.*`.

interface bus_if;
  logic [3:0] addr;
  logic [7:0] wdata, rdata;
  logic       read, write;
endinterface

module master (input logic clk, resetN, bus_if b, output logic done);
  typedef enum {INIT, WR, RD, CHK, FIN} st_t;
  st_t st;
  always_ff @(posedge clk, negedge resetN) begin
    if (!resetN) begin
      st <= INIT; b.addr <= 0; b.wdata <= 0; b.read <= 0; b.write <= 0; done <= 0;
    end else begin
      b.read <= 0; b.write <= 0;
      case (st)
        INIT: begin b.addr <= 4'h3; b.wdata <= 8'hA5; b.write <= 1; st <= WR; end
        WR  : begin b.addr <= 4'h3; b.read <= 1;                    st <= RD; end
        RD  :                                                       st <= CHK;
        CHK : begin done <= (b.rdata == 8'hA5);                     st <= FIN; end
        FIN :                                                       st <= FIN;
      endcase
    end
  end
endmodule

module mem (input logic clk, bus_if b);
  logic [7:0] array [0:15];
  always_ff @(posedge clk) begin
    if (b.write) array[b.addr] <= b.wdata;
    if (b.read)  b.rdata       <= array[b.addr];
  end
endmodule

module top (input logic clk, resetN, output logic done);
  bus_if b();                       // instantiate the interface
  master m (.clk(clk), .resetN(resetN), .b(b), .done(done));
  mem    u (.clk(clk), .b(b));
endmodule
