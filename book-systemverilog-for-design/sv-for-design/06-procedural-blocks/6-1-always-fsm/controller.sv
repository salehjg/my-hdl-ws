// Example 6-1 (book p. 145) — A state machine modeled with general-purpose
// `always` procedural blocks.
//
// This is the BOOK'S "poor style" example. With 2-state enum defaults, both
// State and NextState power up at WAITE (value 0). The combinational block
// `always @(State)` only fires when State *changes* — but State never
// changes from its reset value because NextState was never recomputed.
// Result: the FSM can lock at time zero. Example 6-2 fixes this with
// always_comb (which runs once at time zero regardless).

package chip_types;
  typedef enum {FETCH, WRITE} instr_t;
endpackage

import chip_types::*;

module controller (
  output logic   read, write,
  input  instr_t instruction,
  input  logic   clock, resetN
);
  enum {WAITE, LOAD, STORE} State, NextState;

  always @(posedge clock, negedge resetN)
    if (!resetN) State <= WAITE;
    else         State <= NextState;

  always @(State) begin            // <-- only triggers when State changes
    case (State)
      WAITE: NextState = LOAD;
      LOAD:  NextState = STORE;
      STORE: NextState = WAITE;
      default: NextState = WAITE;
    endcase
  end

  always @(State, instruction) begin
    read = 0; write = 0;
    if (State == LOAD  && instruction == FETCH) read  = 1;
    else if (State == STORE && instruction == WRITE) write = 1;
  end
endmodule
