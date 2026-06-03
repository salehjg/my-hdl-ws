// Example 8-2 (book p. 210) — Specifying one-hot encoding with enumerated
// types.
//
// The enum is given an explicit 4-bit base type and one-hot values for each
// label. The encoding is now part of the design, not a tool option, so
// simulation, synthesis and formal all agree on it.

module seq_detect (
  input  logic clk, resetN, din,
  output logic found
);
  typedef enum logic [3:0] {
    IDLE   = 4'b0001,
    GOT1   = 4'b0010,
    GOT10  = 4'b0100,
    GOT101 = 4'b1000
  } state_t;
  state_t state, next;

  always_ff @(posedge clk, negedge resetN)
    if (!resetN) state <= IDLE;
    else         state <= next;

  always_comb begin
    next  = state;
    found = 1'b0;
    case (state)
      IDLE  : next = din ? GOT1  : IDLE;
      GOT1  : next = din ? GOT1  : GOT10;
      GOT10 : next = din ? GOT101: IDLE;
      GOT101: begin
                next  = din ? GOT1 : GOT10;
                found = din;
              end
      default: next = IDLE;
    endcase
  end
endmodule
