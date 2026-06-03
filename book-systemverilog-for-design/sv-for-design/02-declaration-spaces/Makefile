EXAMPLES := $(sort $(dir $(wildcard */Makefile)))

all:
	@for d in $(EXAMPLES); do \
	  echo "---- $$d ----"; \
	  $(MAKE) --no-print-directory -C $$d || exit 1; \
	done

clean:
	@for d in $(EXAMPLES); do $(MAKE) --no-print-directory -C $$d clean; done

.PHONY: all clean
