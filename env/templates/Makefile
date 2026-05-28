# Run every example with the core toolchain.
DIRS := vhdl-counter verilog-adder sv-counter synth

all:
	@for d in $(DIRS); do \
	  echo "==== $$d ===="; \
	  $(MAKE) --no-print-directory -C $$d || exit 1; \
	done

clean:
	@for d in $(DIRS); do $(MAKE) --no-print-directory -C $$d clean; done

.PHONY: all clean
