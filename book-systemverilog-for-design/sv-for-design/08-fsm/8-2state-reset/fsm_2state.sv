// Resetting FSMs that use 2-state / enumerated types (book §8.2.1, p. 219).
//
// 2-state enum variables power up at the first label (value 0). To guarantee
// the reset produces a real event at time zero, the testbench drives resetN
// from its inactive value (1) to active (0) — mirroring the technique from
// example 3-3. The FSM itself uses an enum with a 2-state (bit) base type.

module fsm_2state (
  input  bit clk, resetN, go,
  output bit busy, done
);
  typedef enum bit [1:0] {IDLE, RUN, FIN} state_t;   // 2-state base type
  state_t state, next;

  always_ff @(posedge clk, negedge resetN)
    if (!resetN) state <= IDLE;
    else         state <= next;

  always_comb begin
    next = state;
    case (state)
      IDLE: next = go ? RUN : IDLE;
      RUN : next = FIN;
      FIN : next = IDLE;
      default: next = IDLE;
    endcase
  end

  assign busy = (state == RUN);
  assign done = (state == FIN);
endmodule
