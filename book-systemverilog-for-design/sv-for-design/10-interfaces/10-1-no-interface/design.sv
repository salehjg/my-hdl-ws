// Example 10-1 (book p. 264) — module interconnections WITHOUT an interface.
//
// A tiny memory bus: a `master` drives addr/wdata/read/write to a `mem`
// slave and reads rdata back. Note how every signal appears in three places
// (master ports, mem ports, top nets) — the redundancy interfaces remove.

module master (
  input  logic        clk, resetN,
  output logic [3:0]  addr,
  output logic [7:0]  wdata,
  output logic        read, write,
  input  logic [7:0]  rdata,
  output logic        done
);
  typedef enum {INIT, WR, RD, CHK, FIN} st_t;
  st_t st;
  always_ff @(posedge clk, negedge resetN) begin
    if (!resetN) begin
      st <= INIT; addr <= 0; wdata <= 0; read <= 0; write <= 0; done <= 0;
    end else begin
      read <= 0; write <= 0;
      case (st)
        INIT: begin addr <= 4'h3; wdata <= 8'hA5; write <= 1; st <= WR; end
        WR  : begin addr <= 4'h3; read <= 1;               st <= RD; end
        RD  :                                              st <= CHK;
        CHK : begin done <= (rdata == 8'hA5);              st <= FIN; end
        FIN :                                              st <= FIN;
      endcase
    end
  end
endmodule

module mem (
  input  logic       clk,
  input  logic [3:0] addr,
  input  logic [7:0] wdata,
  input  logic       read, write,
  output logic [7:0] rdata
);
  logic [7:0] array [0:15];
  always_ff @(posedge clk) begin
    if (write) array[addr] <= wdata;
    if (read)  rdata       <= array[addr];
  end
endmodule

module top (input logic clk, resetN, output logic done);
  logic [3:0] addr;
  logic [7:0] wdata, rdata;
  logic       read, write;

  master m (.clk(clk), .resetN(resetN), .addr(addr), .wdata(wdata),
            .read(read), .write(write), .rdata(rdata), .done(done));
  mem    u (.clk(clk), .addr(addr), .wdata(wdata),
            .read(read), .write(write), .rdata(rdata));
endmodule
