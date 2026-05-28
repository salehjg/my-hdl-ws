# ALU — generic RTL synthesis with Yosys (no vendor target, no bitstream)
TOP ?= alu
SRC := alu.v

all: synth

# read -> check hierarchy -> generic synth -> print cell stats -> JSON netlist
synth: $(SRC)
	yosys -p "read_verilog $(SRC); hierarchy -check -top $(TOP); synth -top $(TOP); stat; write_json $(TOP).json"

# Optional: render the RTL as a graph (needs graphviz + a viewer)
show: $(SRC)
	yosys -p "read_verilog $(SRC); hierarchy -check -top $(TOP); proc; opt; show -prefix $(TOP) -format svg"

clean:
	rm -f $(TOP).json $(TOP).svg $(TOP).dot

.PHONY: all synth show clean
