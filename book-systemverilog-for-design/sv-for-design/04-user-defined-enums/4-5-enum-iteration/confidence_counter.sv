// Example 4-5 (book p. 91) — Using special enum methods.
//
// `cnt[0:15]` declares 16 sequential labels cnt0..cnt15. The next-state
// logic uses `State.next` (advance), `State.first` (wrap to start), and
// `State.prev(2)` (back two) — no need to hard-code numeric values.

module confidence_counter (
  input  logic synced, compare, resetN, clock,
  output logic in_sync
);
  enum {cnt[0:15]} State, Next;

  always_ff @(posedge clock, negedge resetN)
    if (!resetN) State <= cnt0;
    else         State <= Next;

  always_comb begin
    Next = State;     // default: hold
    case (State)
      cnt0 :  if (compare &&  synced) Next = State.next;
      cnt1 : begin
                if (compare &&  synced) Next = State.next;
                if (compare && !synced) Next = State.first;
              end
      cnt15:  if (compare && !synced) Next = State.prev(2);
      default: begin
                if (compare &&  synced) Next = State.next;
                if (compare && !synced) Next = State.prev(2);
              end
    endcase
  end

  always_ff @(posedge clock, negedge resetN)
    if (!resetN) in_sync <= 0;
    else begin
      if (State == cnt8) in_sync <= 1;
      if (State == cnt0) in_sync <= 0;
    end
endmodule
