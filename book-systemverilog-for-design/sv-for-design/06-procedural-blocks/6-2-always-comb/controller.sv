// Example 6-2 (book p. 147) — The same state machine as 6-1, but with the
// combinational logic in `always_comb` blocks.
//
// always_comb (a) infers the sensitivity list automatically (including
// signals read by called functions) and (b) executes once at time zero,
// after all initial/always blocks are activated — so NextState is computed
// from State's reset value and the time-zero lock-up of 6-1 cannot happen.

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

  always_ff @(posedge clock, negedge resetN)
    if (!resetN) State <= WAITE;
    else         State <= NextState;

  always_comb begin                // infers @(State); runs at time zero
    case (State)
      WAITE: NextState = LOAD;
      LOAD:  NextState = STORE;
      STORE: NextState = WAITE;
      default: NextState = WAITE;
    endcase
  end

  always_comb begin
    read = 0; write = 0;
    if (State == LOAD  && instruction == FETCH) read  = 1;
    else if (State == STORE && instruction == WRITE) write = 1;
  end
endmodule
