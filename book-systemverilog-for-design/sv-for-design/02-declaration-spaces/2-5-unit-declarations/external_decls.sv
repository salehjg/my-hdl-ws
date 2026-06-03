// Example 2-5 (book p. 15) — External declarations in the compilation-unit
// scope ($unit). NOT recommended for real designs — the book explicitly
// flags it "not synthesizable" — but legal SystemVerilog.
//
// Anything declared outside of any module/interface/package/program block
// lands in $unit and is visible to every module compiled at the same time.

/********************* External declarations *********************/
parameter VERSION = "1.2a";    // external constant
logic     resetN  = 1;         // external variable (active low)

typedef struct packed {        // external user-defined type
  logic [31:0] address;
  logic [31:0] data;
  logic [ 7:0] opcode;
} instruction_word_t;

function automatic int log2 (input int n);   // external function
  if (n <= 1) return 1;
  log2 = 0;
  while (n > 1) begin
    n = n / 2;
    log2++;
  end
  return log2;
endfunction
