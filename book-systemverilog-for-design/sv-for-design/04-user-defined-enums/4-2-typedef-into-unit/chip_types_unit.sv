// Example 4-2 (book p. 78) — Importing a package typedef into $unit so the
// rest of the source code can use the bare type name (no `::` prefix).

// dtype_t is the project-wide "count word" type; switching from 4-state
// logic to 2-state bit only requires defining TWO_STATE on the command
// line. The two branches use the same vector width so the rest of the
// design doesn't have to know which one is in play.
package chip_types;
  `ifdef TWO_STATE
    typedef bit   [15:0] dtype_t;
  `else
    typedef logic [15:0] dtype_t;
  `endif
endpackage

import chip_types::dtype_t;   // pulls just the typedef into $unit

module counter (
  output dtype_t count,
  input  logic   clock, resetN
);
  always @(posedge clock, negedge resetN)
    if (!resetN) count <= '0;
    else         count <= count + 1'b1;
endmodule
