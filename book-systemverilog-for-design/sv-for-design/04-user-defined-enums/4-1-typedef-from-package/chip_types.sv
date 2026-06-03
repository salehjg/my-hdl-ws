// Example 4-1 (book p. 77) — a typedef inside a package, switched between
// 2-state and 4-state via a `\`ifdef``. Every module in the project can
// pick its abstraction level at compile time by defining/undefining
// `TWO_STATE` before reading the package.

package chip_types;
  `ifdef TWO_STATE
    typedef bit   [15:0] dtype_t;
  `else
    typedef logic [15:0] dtype_t;
  `endif
endpackage
