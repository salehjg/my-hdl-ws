module decoder_tb;
  logic [2:0] sel;
  logic [3:0] req;
  logic [7:0] onehot;
  logic [1:0] grant;

  decoder dut (.sel(sel), .req(req), .onehot(onehot), .grant(grant));

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, decoder_tb);

    // unique case: each sel decodes to exactly one hot bit
    for (int s = 0; s < 8; s++) begin
      sel = s[2:0]; #1;
      assert ($countones(onehot) == 1 && onehot[s])
        else $fatal(1, "decode sel=%0d -> %b", s, onehot);
    end

    // priority arbiter: lowest set request bit wins
    req = 4'b1010; #1; assert (grant == 2'd1) else $fatal(1, "grant a=%0d", grant);
    req = 4'b1100; #1; assert (grant == 2'd2) else $fatal(1, "grant b=%0d", grant);
    req = 4'b0001; #1; assert (grant == 2'd0) else $fatal(1, "grant c=%0d", grant);

    $display("decoder_tb PASS");
    $finish;
  end
endmodule
