// Examples 10-9/10-10/10-11 (book pp. 291-294) — interface methods.
//
// An interface can contain tasks and functions ("interface methods"). A
// modport `import`s them so a connecting module can call them as m.write(...)
// / m.read(...). This hides the bus protocol inside the interface — the CPU
// just calls methods. (The book also shows *exporting* a method defined in a
// module up into the interface; that's the mirror direction, noted below.)

interface mem_if;
  logic [7:0] array [0:15];

  // methods that operate on the interface's own storage
  function automatic void write (input logic [3:0] a, input logic [7:0] d);
    array[a] = d;
  endfunction

  function automatic logic [7:0] read (input logic [3:0] a);
    return array[a];
  endfunction

  // modport that imports the methods for a CPU-side connection
  modport cpu (import write, import read);
endinterface

module cpu (mem_if.cpu m, output logic done);
  initial begin
    logic [7:0] got;
    m.write(4'h2, 8'h99);          // call interface method
    m.write(4'hF, 8'h11);
    got  = m.read(4'h2);           // call interface method
    done = (got == 8'h99) && (m.read(4'hF) == 8'h11);
  end
endmodule

module top (output logic done);
  mem_if m();
  cpu    c (.m(m), .done(done));
endmodule
