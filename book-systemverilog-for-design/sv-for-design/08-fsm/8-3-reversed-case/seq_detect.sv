// Example 8-3 (book p. 212) — One-hot FSM in the reversed case statement
// style: `case (1'b1)` with the state bits as the case items.
//
// For one-hot machines this style synthesizes to efficient logic: each
// branch tests a single state bit rather than decoding the full vector.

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
    // reversed case: test the hot bit. (A plain `case (1'b1)` is used rather
    // than `unique` — with 4-state one-hot encoding the state is X before
    // reset, when no bit is set, which a `unique` check would flag at time
    // zero. A default branch keeps the intent and stays synthesizable.)
    case (1'b1)
      state[0]: next = din ? GOT1  : IDLE;     // IDLE
      state[1]: next = din ? GOT1  : GOT10;    // GOT1
      state[2]: next = din ? GOT101: IDLE;     // GOT10
      state[3]: begin                          // GOT101
                  next  = din ? GOT1 : GOT10;
                  found = din;
                end
      default:  next = IDLE;
    endcase
  end
endmodule
