# 7-inside-operator · `inside` and `==?`

Book reference: **§7.1.3 Equality operators with don't-care wildcards** and
**§7.1.4 Set membership operator — inside**, pp. 176–178.

* `expr inside {a, b, [lo:hi]}` — true if `expr` equals any listed value or
  falls in any listed range. Reads far cleaner than a chain of `||`.
* `a ==? b` — equality where X/Z bits in the right-hand pattern are treated
  as don't-cares, so `opcode ==? 8'b1010_????` matches any opcode whose top
  nibble is `A`.

Simulator: **Icarus**.

[← back to chapter 7 README](../README.md)
