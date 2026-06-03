# $unit-scope declarations need a single-compilation flow. Icarus handles
# this naturally; Verilator is much stricter about declarations outside of
# packages and would reject the example as written. Hence SIM=iverilog.
SIM  := iverilog
TOP  := register_tb
SRCS := external_decls.sv register.sv register_tb.sv
include ../../_common/example.mk
