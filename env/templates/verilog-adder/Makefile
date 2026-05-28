# Verilog adder — Icarus Verilog simulation, GTKWave waveforms
TOP  ?= adder_tb
SRCS := adder.v adder_tb.v
SIM  := sim.vvp
WAVE := adder.vcd
SESS := adder.gtkw            # saved GTKWave layout (Ctrl+S in GTKWave); optional

all: run

# Compile (-g2012 enables Verilog-2005 + SystemVerilog-2012 features), then run
run: $(SRCS)
	iverilog -g2012 -s $(TOP) -o $(SIM) $(SRCS)
	vvp $(SIM)

wave: run
	gtkwave $(WAVE) $(wildcard $(SESS))

clean:
	rm -f $(SIM) $(WAVE)

.PHONY: all run wave clean
