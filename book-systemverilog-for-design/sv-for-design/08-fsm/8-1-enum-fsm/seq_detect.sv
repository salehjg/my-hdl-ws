// Example 8-1 style (book p. 208) — an FSM modeled with enumerated types.
//
// A "1011" overlapping sequence detector. State variables are an enumerated
// type, so the legal state set is constrained and waveform tools show the
// symbolic names. Default (tool-chosen) state encoding.

module seq_detect (
  input  logic clk, resetN, din,
  output logic found
);
  typedef enum {IDLE, GOT1, GOT10, GOT101} state_t;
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
                found = din;            // "1011" completed on this 1
              end
      default: next = IDLE;
    endcase
  end
endmodule
