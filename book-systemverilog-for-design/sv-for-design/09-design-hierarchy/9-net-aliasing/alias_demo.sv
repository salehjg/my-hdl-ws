// Net aliasing (book §9.5, p. 244).
//
// The `alias` statement makes two (or more) nets the same net — a true
// bidirectional connection, unlike `assign` which is one-directional. A
// common use is bridging two sub-blocks that named the same wire
// differently.
//
// NOTE: `alias` is an advanced SV construct; open-source tool support varies.
// This example is kept minimal. If your simulator rejects `alias`, the
// concept is documented in the README and the bus_a/bus_b equivalence is
// what alias guarantees.

module alias_demo;
  wire [7:0] bus_a;
  wire [7:0] bus_b;

  alias bus_a = bus_b;        // bus_a and bus_b are now the same net

  logic [7:0] drive;
  assign bus_a = drive;       // drive one alias...

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, alias_demo);
    drive = 8'hA5; #1;
    // ...and read it back from the other — they are the same net
    if (bus_b !== 8'hA5) $fatal(1, "alias broken: bus_b=%h", bus_b);
    drive = 8'h3C; #1;
    if (bus_b !== 8'h3C) $fatal(1, "alias broken: bus_b=%h", bus_b);
    $display("alias_demo PASS (bus_a === bus_b)");
    $finish;
  end
endmodule
