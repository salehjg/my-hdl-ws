// Example 6-3 (book p. 151) — Latched input pulse using an always_latch
// procedural block.
//
// A 5-bit counter (0..31) starts when a brief `ready` pulse arrives. Because
// ready is high only momentarily, an always_latch block captures it into an
// internal `enable` that stays high until the counter overflows at 31, then
// clears — preventing a re-run until the next ready pulse.

module register_reader (
  input  logic       clk, ready, resetN,
  output logic [4:0] read_pointer
);
  logic enable;    // internal enable, held by the latch
  logic overflow;  // internal counter-overflow flag

  always_latch begin               // latch the ready pulse into enable
    if (!resetN)      enable = 0;
    else if (ready)   enable = 1;
    else if (overflow) enable = 0;
  end

  always_ff @(posedge clk, negedge resetN) begin   // 5-bit counter
    if (!resetN)
      {overflow, read_pointer} <= 0;
    else if (enable)
      {overflow, read_pointer} <= read_pointer + 1;
    else
      overflow <= 0;
  end
endmodule
