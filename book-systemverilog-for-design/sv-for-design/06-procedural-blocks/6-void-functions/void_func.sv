// void functions with output arguments (book §6.3.4, p. 155-156).
//
// A SystemVerilog function can be declared `void` (no return value) and have
// output/inout formal arguments. It's called like a task but obeys function
// rules (no delays, no event control) — so it stays synthesizable. The book
// recommends void functions in place of tasks in synthesizable models.

module void_func;
  typedef struct packed {
    logic        valid;
    logic [ 7:0] check;
    logic [63:0] data;
  } packet_t;

  function void fill_packet (
    input  logic [63:0] data_in,
    output packet_t     data_out
  );
    data_out.data = data_in;
    for (int i = 0; i <= 7; i++)
      data_out.check[i] = ^data_in[(8*i)+:8];   // parity per byte
    data_out.valid = 1;
  endfunction

  packet_t pkt;

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, void_func);

    fill_packet(64'h0102_0304_0506_0708, pkt);   // call like a task

    if (!pkt.valid)                       $fatal(1, "valid not set");
    if (pkt.data != 64'h0102_0304_0506_0708) $fatal(1, "data wrong");
    if (pkt.check[0] !== ^8'h08)          $fatal(1, "check[0] wrong");
    if (pkt.check[7] !== ^8'h01)          $fatal(1, "check[7] wrong");

    $display("void_func PASS");
    $finish;
  end
endmodule
