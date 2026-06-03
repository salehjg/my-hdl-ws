// Example 12-2 (book p. 335) — two blocks connected by an interface that
// encapsulates the memory transaction methods.
//
// The interface owns the storage and the read/write tasks; a producer block
// writes transactions through the interface and a consumer block reads them.
// Neither block knows how the memory is implemented — they just call methods.

interface mem_bus_if #(parameter int AW = 8, DW = 32);
  logic [DW-1:0] mem [0:(1<<AW)-1];

  task automatic write (input logic [AW-1:0] a, input logic [DW-1:0] d);
    mem[a] = d;
  endtask
  task automatic read (input logic [AW-1:0] a, output logic [DW-1:0] d);
    d = mem[a];
  endtask

  modport producer (import write);
  modport consumer (import read);
endinterface

module producer (mem_bus_if.producer bus, output logic done);
  initial begin
    bus.write(8'h00, 32'hA000_0001);
    bus.write(8'h01, 32'hA000_0002);
    bus.write(8'h02, 32'hA000_0003);
    done = 1;
  end
endmodule

module consumer (mem_bus_if.consumer bus, input logic start, output logic ok);
  logic [31:0] d;
  initial begin
    ok = 0;
    wait (start);                 // wait until producer has written
    bus.read(8'h00, d); if (d !== 32'hA000_0001) $fatal(1, "rd0=%h", d);
    bus.read(8'h02, d); if (d !== 32'hA000_0003) $fatal(1, "rd2=%h", d);
    ok = 1;
  end
endmodule

module top (output logic ok);
  logic done;
  mem_bus_if bus ();
  producer p (.bus(bus), .done(done));
  consumer c (.bus(bus), .start(done), .ok(ok));
endmodule
