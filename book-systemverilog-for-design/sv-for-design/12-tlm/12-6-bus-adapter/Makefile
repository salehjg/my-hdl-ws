# Uses hierarchical task calls (dut.u_m.bus_write) into a module task that
# contains @(posedge clk) — Icarus handles this cleanly.
SIM  := iverilog
TOP  := top_tb
SRCS := adapter.sv top_tb.sv
include ../../_common/example.mk
