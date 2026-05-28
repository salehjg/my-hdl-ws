# VHDL counter — GHDL (and NVC) simulation, GTKWave waveforms
STD  ?= 08
TOP  ?= counter_tb
SRCS := counter.vhd counter_tb.vhd
WAVE := counter.vcd
SESS := counter.gtkw          # saved GTKWave layout (Ctrl+S in GTKWave); optional

all: run

# Simulate with GHDL: analyze -> elaborate -> run
run: $(SRCS)
	ghdl -a --std=$(STD) $(SRCS)
	ghdl -e --std=$(STD) $(TOP)
	ghdl -r --std=$(STD) $(TOP)

# Same run, dumping a VCD, then open it
wave: $(SRCS)
	ghdl -a --std=$(STD) $(SRCS)
	ghdl -e --std=$(STD) $(TOP)
	ghdl -r --std=$(STD) $(TOP) --vcd=$(WAVE)
	gtkwave $(WAVE) $(wildcard $(SESS))

# Bonus: same testbench under the NVC simulator (install with --extras)
nvc: $(SRCS)
	nvc --std=2008 -a $(SRCS)
	nvc --std=2008 -e $(TOP)
	nvc --std=2008 -r $(TOP)

clean:
	rm -f *.o *.cf $(WAVE) $(TOP)
	rm -rf work

.PHONY: all run wave nvc clean
