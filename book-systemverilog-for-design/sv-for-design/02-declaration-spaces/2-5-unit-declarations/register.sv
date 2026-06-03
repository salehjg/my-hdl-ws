// Uses the $unit-declared instruction_word_t type on its ports and the
// $unit-declared resetN variable as its asynchronous reset.

module register (
  output instruction_word_t q,
  input  instruction_word_t d,
  input  wire               clock
);
  always @(posedge clock, negedge resetN)
    if (!resetN) q <= '0;
    else         q <= d;
endmodule
