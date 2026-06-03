// ============================================================================
// Chapter 11 capstone — a simplified Utopia-ATM "squat" cell forwarder.
// Book: "SystemVerilog for Design" 2nd ed., Chapter 11 (Examples 11-1..11-8).
//
// Everything is in one file for portability with the open-source toolchain.
// It exercises, together: a package of packed-struct data types (Ch4/5), the
// cell header rewrite via a function (Ch6), sequential logic in always_ff
// (Ch6), struct values passed through module ports (Ch5/9), and a
// self-checking testbench (used throughout).
//
// Simplifications vs. the book (so it runs on Verilator/Icarus):
//   * the book wraps the ports in a SystemVerilog *interface* with modports —
//     interfaces/modports are demonstrated working in chapter 10; here the
//     blocks connect with plain struct ports because Verilator rejects
//     modports that reference the interface's own clk/reset.
//   * a real Utopia link streams a 53-byte cell over many cycles; here the
//     payload is shortened to 4 bytes and a whole cell crosses in one beat.
//   * the cell field is named `cdat`, not `cell` — `cell` is a reserved word.
// ============================================================================

package atm_pkg;
  // UNI cell header (simplified) — a packed struct, 37 bits.
  typedef struct packed {
    logic [3:0]  gfc;     // generic flow control
    logic [7:0]  vpi;     // virtual path identifier
    logic [15:0] vci;     // virtual channel identifier
    logic        clp;     // cell loss priority
    logic [7:0]  hec;     // header error control
  } atm_header_t;

  // whole cell = header + (shortened) payload, 69 bits.
  typedef struct packed {
    atm_header_t header;
    logic [31:0] payload;
  } atm_cell_t;
endpackage


// ---- receiver: register the incoming cell, pulse cell_rdy for one cycle ----
module receiver
  import atm_pkg::*;
  ( input  logic      clk, resetN,
    input  atm_cell_t cdat_in,
    input  logic      valid_in,
    output logic      ready_out,
    output atm_cell_t cell_out,
    output logic      cell_rdy );

  assign ready_out = 1'b1;            // always ready in this simplified model

  always_ff @(posedge clk, negedge resetN)
    if (!resetN) begin
      cell_out <= '0;
      cell_rdy <= 1'b0;
    end else begin
      cell_rdy <= valid_in;          // 1-cycle "cell captured" pulse
      if (valid_in) cell_out <= cdat_in;
    end
endmodule


// ---- transmitter: drive the (rewritten) cell out one cycle after send ----
module transmitter
  import atm_pkg::*;
  ( input  logic      clk, resetN,
    input  atm_cell_t cell_in,
    input  logic      send,
    output atm_cell_t cdat_out,
    output logic      valid_out );

  always_ff @(posedge clk, negedge resetN)
    if (!resetN) begin
      cdat_out  <= '0;
      valid_out <= 1'b0;
    end else begin
      valid_out <= send;
      if (send) cdat_out <= cell_in;
    end
endmodule


// ---- squat: receiver -> combinational VPI/VCI rewrite -> transmitter ----
module squat
  import atm_pkg::*;
  ( input  logic      clk, resetN,
    input  atm_cell_t rx_cdat,
    input  logic      rx_valid,
    output logic      rx_ready,
    output atm_cell_t tx_cdat,
    output logic      tx_valid );

  atm_cell_t rx_cell, routed_cell;
  logic      rx_rdy;

  receiver u_rx (.clk, .resetN, .cdat_in(rx_cdat), .valid_in(rx_valid),
                 .ready_out(rx_ready), .cell_out(rx_cell), .cell_rdy(rx_rdy));

  // routing table (Example 11-2 "cell rewriting and forwarding config")
  function automatic atm_cell_t route_cell (input atm_cell_t c);
    route_cell = c;
    if (c.header.vpi == 8'h10 && c.header.vci == 16'h0100) begin
      route_cell.header.vpi = 8'h20;  route_cell.header.vci = 16'h0200;
    end else if (c.header.vpi == 8'h11 && c.header.vci == 16'h0101) begin
      route_cell.header.vpi = 8'h21;  route_cell.header.vci = 16'h0201;
    end
  endfunction

  always_comb routed_cell = route_cell(rx_cell);

  transmitter u_tx (.clk, .resetN, .cell_in(routed_cell), .send(rx_rdy),
                    .cdat_out(tx_cdat), .valid_out(tx_valid));
endmodule


// ---- self-checking testbench (Examples 11-6/11-7/11-8 area) ----
module squat_tb
  import atm_pkg::*;
  ;
  logic      clk = 0, resetN;
  atm_cell_t rx_cdat, tx_cdat;
  logic      rx_valid, rx_ready, tx_valid;

  always #5 clk = ~clk;

  squat dut (.clk, .resetN, .rx_cdat, .rx_valid, .rx_ready,
             .tx_cdat, .tx_valid);

  function automatic atm_cell_t make_cell (input logic [7:0]  vpi,
                                           input logic [15:0] vci,
                                           input logic [31:0] payload);
    make_cell = '0;
    make_cell.header.vpi = vpi;
    make_cell.header.vci = vci;
    make_cell.payload    = payload;
  endfunction

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, squat_tb);

    rx_cdat = '0; rx_valid = 1'b0;
    resetN  = 0;
    #12 resetN = 1;
    // Drive stimulus on the negedge so signals are stable before the posedge
    // the receiver samples them (avoids a stimulus/sampling race).
    @(negedge clk);
    // inject a cell matching routing entry 0 (vpi 0x10 / vci 0x0100)
    rx_cdat  = make_cell(8'h10, 16'h0100, 32'hCAFEF00D);
    rx_valid = 1'b1;
    @(negedge clk);
    rx_valid = 1'b0;

    // wait for the transmitter to drive a valid cell out
    begin : wait_tx
      for (int i = 0; i < 20; i++) begin
        @(posedge clk); #1;
        if (tx_valid) disable wait_tx;
      end
    end
    if (!tx_valid) $fatal(1, "transmitter never produced a cell");

    assert (tx_cdat.header.vpi == 8'h20)
      else $fatal(1, "VPI not rewritten: %h", tx_cdat.header.vpi);
    assert (tx_cdat.header.vci == 16'h0200)
      else $fatal(1, "VCI not rewritten: %h", tx_cdat.header.vci);
    assert (tx_cdat.payload == 32'hCAFEF00D)
      else $fatal(1, "payload corrupted: %h", tx_cdat.payload);

    $display("squat_tb PASS (cell routed 0x10/0x0100 -> 0x20/0x0200)");
    $finish;
  end
endmodule
