# Shared rules for sv-for-design examples.
# Per-example Makefile sets TOP, SRCS, and optionally SIM (verilator|iverilog),
# then `include ../../_common/example.mk`.
#
#   make           compile + simulate, expect "<top> PASS"
#   make wave      same, then open VCD in GTKWave (loads wave.gtkw if present)
#   make clean     remove build artifacts
#
# Use SIM=iverilog when the example relies on event-scheduling features
# Verilator does not implement (e.g. `fork…join_any`, force/release, some
# disable forks).

SIM  ?= verilator
WAVE ?= wave.vcd
SESS ?= wave.gtkw

ifeq ($(SIM),verilator)
run: $(SRCS)
	verilator --binary --timing --trace --assert -Wno-fatal \
	          -j 0 --top-module $(TOP) $(SRCS)
	./obj_dir/V$(TOP)
else ifeq ($(SIM),iverilog)
run: $(SRCS)
	iverilog -g2012 -o sim.vvp -s $(TOP) $(SRCS)
	vvp sim.vvp
else
$(error unknown SIM=$(SIM); use verilator or iverilog)
endif

wave: run
	gtkwave $(WAVE) $(wildcard $(SESS))

clean:
	rm -rf obj_dir sim.vvp $(WAVE)

.PHONY: run wave clean
.DEFAULT_GOAL := run
