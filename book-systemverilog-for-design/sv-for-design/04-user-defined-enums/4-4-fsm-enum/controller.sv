// Example 4-4 (book p. 81) — same FSM as 4-3 rewritten with SV enumerated
// types and the specialized `always_ff`/`always_comb` blocks.

import chip_types::*;        // get instr_t + its labels visible

module controller (
  output logic   read, write,
  input  instr_t instruction,
  input  wire    clock, resetN
);
  enum {WAITE, LOAD, STORE} State, NextState;    // anonymous enum, local

  always_ff @(posedge clock, negedge resetN)
    if (!resetN) State <= WAITE;
    else         State <= NextState;

  always_comb begin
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
