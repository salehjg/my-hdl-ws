// Example 8-4 (book p. 216) — legal vs illegal assignments to enum state
// variables.
//
// Enumerated types are strongly typed: you may NOT assign a raw integer
// expression to an enum variable. The book shows the illegal form; here the
// legal alternatives are demonstrated and checked:
//   * assign a label or another value of the same enum type
//   * static cast:  state_t'(expr)        (compile-time, synthesizable)
//   * dynamic cast: $cast(dest, expr)     (run-time range checking)

module enum_cast;
  typedef enum logic [1:0] {S0, S1, S2, S3} state_t;
  state_t state, next;

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, enum_cast);

    // ----- ILLEGAL (kept as comments; these would not compile) -----
    // state = 1;            // ERROR: int -> enum not allowed
    // state = state + 1;    // ERROR: result of + is int, not state_t

    // ----- LEGAL: label / same-type assignment -----
    state = S1;
    next  = state;
    if (next !== S1) $fatal(1, "same-type assign");

    // ----- LEGAL: static cast (no run-time check) -----
    state = state_t'(state + 1);     // S1 -> S2
    if (state !== S2) $fatal(1, "static cast: %0d", state);

    // ----- LEGAL: dynamic cast as a task (range-checked at run time) -----
    // On success $cast updates the destination; an out-of-range value would
    // be reported and the destination left unchanged (book p. 216).
    $cast(next, state + 1);          // S2 -> S3 (in range)
    if (next !== S3) $fatal(1, "dynamic cast in-range");

    $display("enum_cast PASS");
    $finish;
  end
endmodule
