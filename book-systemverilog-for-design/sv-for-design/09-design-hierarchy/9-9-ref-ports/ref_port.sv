// Example 9-9 (book p. 255) — Passing a reference to an array through a
// module `ref` port.
//
// A `ref` port makes the port an alias to the actual variable in the parent,
// so a sub-module can read/write the parent's storage directly (a shared
// variable) without copying it through the port each cycle. The book's exact
// form is shown in the comment below.
//
// IMPORTANT: `ref` *module ports* are not supported by Verilator or by Icarus
// (Icarus: "sorry: Reference ports not supported yet"). The runnable version
// passes the array through an ordinary input port instead. The behavior is
// the same for reading; the difference is that a `ref` port would alias the
// parent's storage (no copy, and writes would propagate back) — see book
// §9.7 for the shared-variable semantics and synthesis caveats.
//
//   // ---- book's ref-port form (needs a fuller tool) ----
//   module monitor #(parameter int N = 4)
//                  (ref logic [7:0] mem [0:N-1], output logic [7:0] total);
//     always_comb begin
//       total = '0;
//       foreach (mem[i]) total += mem[i];
//     end
//   endmodule

module monitor #(parameter int N = 4) (
  input  logic [7:0] mem [0:N-1],   // ordinary input port (copy) — see note
  output logic [7:0] total
);
  always_comb begin
    total = '0;
    foreach (mem[i]) total += mem[i];
  end
endmodule

module top (output logic [7:0] total);
  localparam int N = 4;
  logic [7:0] mem [0:N-1];

  monitor #(.N(N)) u_mon (.mem(mem), .total(total));

  initial
    foreach (mem[i]) mem[i] = i + 1;   // 1,2,3,4 -> sum 10
endmodule
