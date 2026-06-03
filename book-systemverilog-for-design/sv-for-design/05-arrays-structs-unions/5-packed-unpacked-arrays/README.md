# 5-packed-unpacked-arrays · Packed/unpacked arrays + queries

Book reference: **§5.3 Arrays** (p. 113), **§5.5 Array querying system
functions** (p. 132), **§5.6 `$bits`** (p. 134).

Covers:

* packed arrays as multi-dimensional vectors, with bit/part-select/slice
  assignment,
* packed→packed copy rules (truncate / zero-extend on size mismatch),
* unpacked array copy (layout + type must match exactly),
* arrays of arrays (an unpacked memory of packed words),
* the query functions `$bits`, `$size`, `$dimensions`.

[← back to chapter 5 README](../README.md)
