# 5-struct-basics · Structure fundamentals

Book reference: **§5.1 Structures**, pp. 96–103.

One self-checking module that walks through every structure feature the
chapter introduces:

* typed `struct packed` declaration (no C-style tag allowed),
* member-by-member assignment (`IW.opcode = 8'hFF;`),
* structure expressions with the `'{…}` value list — by position **and** by
  member name,
* the `default:` keyword to set every member at once,
* packed-struct dual access: the whole struct as a vector
  (`dw[39:32]`) or by member (`dw.tag`) — see Figure 5-1 in the book.

[← back to chapter 5 README](../README.md)
