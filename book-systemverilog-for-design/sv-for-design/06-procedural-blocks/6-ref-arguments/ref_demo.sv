// Passing arguments by reference (book §6.3.11, p. 161-163).
//
// A `ref` formal argument is an alias to the caller's storage — no copy in /
// copy out. Only automatic tasks/functions may have ref args (a module is
// implicitly automatic-capable for this). `const ref` allows reading the
// caller's object but forbids modifying it (useful for large read-only
// inputs you don't want to copy).

module chip;
  typedef struct packed {
    logic        valid;
    logic [ 7:0] check;
    logic [63:0] data;
  } packet_t;

  packet_t     data_packet;
  logic [7:0]  raw_data [0:7];

  // data_in is read-only (const ref); data_out is written through ref.
  function automatic void fill_packet (
    const ref logic [7:0] data_in [0:7],
          ref packet_t    data_out
  );
    for (int i = 0; i <= 7; i++) begin
      data_out.data[(8*i)+:8] = data_in[i];
      data_out.check[i]       = ^data_in[i];
    end
    data_out.valid = 1;
  endfunction

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, chip);

    foreach (raw_data[i]) raw_data[i] = i + 1;     // 1,2,...,8

    fill_packet(raw_data, data_packet);

    if (!data_packet.valid)                  $fatal(1, "valid not set");
    if (data_packet.data[7:0]  != 8'd1)      $fatal(1, "byte0 wrong");
    if (data_packet.data[63:56]!= 8'd8)      $fatal(1, "byte7 wrong");
    if (data_packet.check[0]   !== ^8'd1)    $fatal(1, "check0 wrong");

    $display("ref_demo PASS");
    $finish;
  end
endmodule
