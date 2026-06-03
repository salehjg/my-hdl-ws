// Example 4-6 (book p. 92) — Printing enum values by `.name` (the string
// label) and by numeric value, using an explicit one-hot encoding.

module FSM (
  input  logic       clock, resetN,
  output logic [3:0] control
);
  enum logic [2:0] {WAITE = 3'b001,
                    LOAD  = 3'b010,
                    READY = 3'b100} State, Next;

  always @(posedge clock, negedge resetN)
    if (!resetN) State <= WAITE;
    else         State <= Next;

  always_comb begin
    $display("\nCurrent state is %s (%b)", State.name, State);
    case (State)
      WAITE: Next = LOAD;
      LOAD:  Next = READY;
      READY: Next = WAITE;
      default: Next = WAITE;
    endcase
    $display("Next state will be %s (%b)", Next.name, Next);
  end

  assign control = {1'b0, State};
endmodule
