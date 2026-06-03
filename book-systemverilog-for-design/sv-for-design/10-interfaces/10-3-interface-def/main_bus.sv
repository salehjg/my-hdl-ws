// Example 10-3 (book p. 274) — an interface definition for `main_bus`, with
// external ports (signals that come from outside the interface, like clock
// and reset) plus the bus signals declared internally.
//
// An interface can have its own ports, just like a module. Here clk/resetN
// are passed in from the top level, while the bus signals live in the
// interface.

interface main_bus (input logic clock, resetN);
  logic [15:0] address;
  logic [31:0] data;
  logic        request, grant, ready;

  // a convenience: a wire that is true while a transfer is active
  logic        active;
  assign active = request & grant;
endinterface

// A simple agent that uses the interface and proves the external clock and
// internal signals are wired through.
module agent (main_bus bus);
  always_ff @(posedge bus.clock, negedge bus.resetN)
    if (!bus.resetN) bus.grant <= 0;
    else             bus.grant <= bus.request;   // 1-cycle grant
endmodule

module top (input logic clock, resetN, output logic active);
  main_bus bus (.clock(clock), .resetN(resetN));
  agent    a   (.bus(bus));
  assign active = bus.active;

  // drive a request from the top so the example does something observable
  always_ff @(posedge clock, negedge resetN)
    if (!resetN) bus.request <= 0;
    else         bus.request <= 1;
endmodule
