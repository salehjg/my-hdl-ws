// Example 4-3 (book p. 79) — Verilog-style FSM that uses `\`define`` macros
// for instruction opcodes and `parameter` constants for state labels. The
// contrast piece for 4-4, which is the same FSM written with enumerated
// types.
//
// The book points out the weaknesses of this style:
//   * tools can't constrain State/NextState to the legal label set
//   * waveform tools only show numeric values, not the symbolic names

`define FETCH 3'h0
`define WRITE 3'h1
`define ADD   3'h2
`define SUB   3'h3
`define MULT  3'h4
`define DIV   3'h5
`define SHIFT 3'h6
`define NOP   3'h7

module controller (
  output reg       read, write,
  input  wire [2:0] instruction,
  input  wire       clock, resetN
);
  parameter WAITE = 0,
            LOAD  = 1,
            STORE = 2;

  reg [1:0] State, NextState;

  always @(posedge clock, negedge resetN)
    if (!resetN) State <= WAITE;
    else         State <= NextState;

  always @(State) begin
    case (State)
      WAITE: NextState = LOAD;
      LOAD:  NextState = STORE;
      STORE: NextState = WAITE;
      default: NextState = WAITE;
    endcase
  end

  always @(State, instruction) begin
    read = 0; write = 0;
    if (State == LOAD && instruction == `FETCH) read  = 1;
    else if (State == STORE && instruction == `WRITE) write = 1;
  end
endmodule
