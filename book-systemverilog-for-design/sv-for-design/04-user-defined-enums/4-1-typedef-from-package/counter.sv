// Port types are referenced through the package with `::`. No `import`
// statement needed inside the module — every name is qualified.

module counter (
  output chip_types::dtype_t count,           // 16-bit, type defined in package
  input  logic               clock, resetN
);
  always @(posedge clock, negedge resetN)
    if (!resetN) count <= '0;
    else         count <= count + 1'b1;
endmodule
