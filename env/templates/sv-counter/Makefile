# SystemVerilog counter — Verilator simulation; sv2v + Yosys synthesis
TOP  ?= counter_tb
DUT  ?= counter
SRCS := counter.sv counter_tb.sv
WAVE := counter.vcd
SESS := counter.gtkw          # saved GTKWave layout (Ctrl+S in GTKWave); optional

all: run

# Compile to a native binary and run it (Verilator 5.x).
#   --timing  : support #delays and @(posedge)
#   --trace   : enable $dumpvars VCD output
#   --assert  : evaluate immediate assertions
run: $(SRCS)
	verilator --binary --timing --trace --assert -j 0 --top-module $(TOP) $(SRCS)
	./obj_dir/V$(TOP)

wave: run
	gtkwave $(WAVE) $(wildcard $(SESS))

# SystemVerilog -> plain Verilog (sv2v) -> generic synthesis (Yosys).
# Requires the --extras tools.
synth: $(DUT).sv
	sv2v $(DUT).sv > $(DUT).v
	yosys -p "read_verilog $(DUT).v; synth -top $(DUT); stat"

clean:
	rm -rf obj_dir $(WAVE) $(DUT).v

.PHONY: all run wave synth clean
