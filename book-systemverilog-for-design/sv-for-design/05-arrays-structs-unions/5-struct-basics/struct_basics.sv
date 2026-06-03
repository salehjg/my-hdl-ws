// Structure fundamentals (book §5.1, p. 96-103):
//   * typed struct declaration
//   * member assignment
//   * value-list initialization with '{...}
//   * assignment by position and by member name
//   * default: in a structure expression
//   * packed-struct access as a vector and via member name

module struct_basics;
  typedef struct packed {
    logic        valid;
    logic [ 7:0] tag;
    logic [31:0] data;
  } data_word_t;

  typedef struct packed {
    logic [31:0] a, b;
    logic [ 7:0] opcode;
    logic [23:0] address;
  } instruction_word_t;

  data_word_t        dw;
  instruction_word_t IW;

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, struct_basics);

    // ---- member-by-member assignment ----
    IW.a = 100; IW.b = 5; IW.opcode = 8'hFF; IW.address = 0;
    assert (IW.opcode == 8'hFF) else $fatal(1, "member assign");

    // ---- structure expression by position ----
    IW = '{100, 5, 8'hFF, 0};
    assert (IW.a == 100 && IW.address == 0) else $fatal(1, "by position");

    // ---- structure expression by member name (any order) ----
    IW = '{address:0, opcode:8'hFF, a:100, b:5};
    assert (IW.b == 5) else $fatal(1, "by name");

    // ---- default: keyword sets every member ----
    IW = '{default:0};
    assert (IW.a == 0 && IW.opcode == 0) else $fatal(1, "default");

    // ---- packed struct: access whole thing as a vector OR by member ----
    dw.tag = 8'hF0;
    assert (dw[39:32] === 8'hF0) else $fatal(1, "packed member->bits");
    dw[39:32] = 8'h0F;            // same bits as tag
    assert (dw.tag === 8'h0F) else $fatal(1, "packed bits->member");

    $display("struct_basics PASS");
    $finish;
  end
endmodule
