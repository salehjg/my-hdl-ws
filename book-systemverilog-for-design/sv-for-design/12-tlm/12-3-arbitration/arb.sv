// Example 12-3 (book p. 338) — a TLM model with bus arbitration using a
// semaphore.
//
// A semaphore models a pool of keys. A shared resource (here a single bus /
// memory) is guarded by a 1-key semaphore so only one master uses it at a
// time. Each master does get() before its transaction and put() after,
// serializing access without any explicit request/grant pins.

module arb;
  semaphore bus_key = new(1);     // one key -> mutual exclusion

  int       shared_mem [0:15];
  int       conflicts = 0;        // counts overlapping critical sections
  int       in_cs = 0;            // how many masters are "in" the resource
  int       done = 0;

  // a master: grab the key, use the resource, release the key
  task automatic master (input int id, input int addr, input int data);
    bus_key.get(1);               // wait for the bus
    in_cs++;
    if (in_cs > 1) conflicts++;   // should never happen with a 1-key sem
    shared_mem[addr] = data;      // "transaction"
    #3;                           // hold the bus a while
    in_cs--;
    bus_key.put(1);               // release the bus
    done++;
  endtask

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, arb);

    // three masters all try to use the bus at the same time
    fork
      master(1, 0, 100);
      master(2, 1, 200);
      master(3, 2, 300);
    join

    if (conflicts != 0) $fatal(1, "semaphore failed: %0d overlaps", conflicts);
    if (done != 3)      $fatal(1, "not all masters completed: %0d", done);
    if (shared_mem[0] != 100 || shared_mem[1] != 200 || shared_mem[2] != 300)
      $fatal(1, "transactions lost");

    $display("arb PASS (3 masters serialized by semaphore, 0 conflicts)");
    $finish;
  end
endmodule
