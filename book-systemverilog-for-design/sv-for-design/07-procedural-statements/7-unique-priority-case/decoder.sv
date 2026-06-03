// unique / priority decision modifiers (book §7.9, §7.10).
//
//   unique case   — branches are parallel & must be fully specified; tools
//                   flag overlaps and missing cases (like full+parallel).
//   priority case — first matching branch wins; must be fully specified.
// The same modifiers apply to if...else if chains.

module decoder (
  input  logic [2:0] sel,
  input  logic [3:0] req,
  output logic [7:0] onehot,
  output logic [1:0] grant
);
  // unique case: exactly one branch matches each legal sel value
  always_comb begin
    unique case (sel)
      3'd0: onehot = 8'b0000_0001;
      3'd1: onehot = 8'b0000_0010;
      3'd2: onehot = 8'b0000_0100;
      3'd3: onehot = 8'b0000_1000;
      3'd4: onehot = 8'b0001_0000;
      3'd5: onehot = 8'b0010_0000;
      3'd6: onehot = 8'b0100_0000;
      3'd7: onehot = 8'b1000_0000;
    endcase
  end

  // priority if: lowest-numbered active request wins (a fixed-priority arbiter)
  always_comb begin
    grant = 2'd0;
    priority if      (req[0]) grant = 2'd0;
    else if          (req[1]) grant = 2'd1;
    else if          (req[2]) grant = 2'd2;
    else if          (req[3]) grant = 2'd3;
  end
endmodule
