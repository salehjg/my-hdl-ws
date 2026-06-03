// Top-level testbench: just instantiates both example modules so iverilog
// has a single top to elaborate.
module timing_tb;
  my_chip u_chip();
  fsm     u_fsm();
endmodule
