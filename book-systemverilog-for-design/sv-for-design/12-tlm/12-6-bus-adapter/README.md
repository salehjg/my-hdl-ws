# 12-6 · Master adapter (transactor)

Book reference: **Example 12-4** (adapter as a module, p. 341), **12-6**
(Multibus TLM with master adapter as a module, p. 343), **12-7** (adapter as
an interface, p. 348).

An *adapter* (a.k.a. transactor or bus-functional model) bridges the
transaction level and the pin level. `master_adapter` exposes the
transaction tasks `bus_write`/`bus_read`, and each call drives real clocked
bus cycles (`addr`/`wdata`/`wr`/`rd`) to the RTL `mem_slave`. The testbench
therefore manipulates a pin-level RTL slave purely through transaction calls
— exactly how a TLM testbench connects to an RTL DUT.

The book additionally shows packaging the adapter *as an interface* (12-7);
the module form here is the same idea with module-style encapsulation.

**Tool note:** uses Icarus (`SIM=iverilog`) because the testbench invokes the
adapter's tasks hierarchically (`dut.u_m.bus_write(...)`) and those tasks
contain `@(posedge clk)` event control.

[← back to chapter 12 README](../README.md)
