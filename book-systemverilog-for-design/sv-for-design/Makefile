# Run every sv-for-design example. Each chapter has its own Makefile that
# iterates the examples in that chapter; this just dispatches to all of them.

CHAPTERS := 02-declaration-spaces 03-data-types 04-user-defined-enums \
            05-arrays-structs-unions 06-procedural-blocks \
            07-procedural-statements 08-fsm 09-design-hierarchy \
            10-interfaces 11-atm-design 12-tlm

all:
	@for d in $(CHAPTERS); do \
	  echo "==== $$d ===="; \
	  $(MAKE) --no-print-directory -C $$d || exit 1; \
	done

clean:
	@for d in $(CHAPTERS); do $(MAKE) --no-print-directory -C $$d clean; done

.PHONY: all clean
