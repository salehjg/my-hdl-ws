# 5-foreach · The `foreach` looping construct

Book reference: **§5.4 The foreach array looping construct**, p. 130.

`foreach (arr[i,j])` walks an array's dimensions without you having to know
their bounds. Loop variables are automatic, read-only, local, and typed to
the index. This example shows:

* multi-dimensional `foreach (sum[i,j])` → nested loops (outer `i`, inner `j`),
* single-variable `foreach (data[i])` over just the first dimension of a
  2-D packed array, used inside a CRC-generator function.

[← back to chapter 5 README](../README.md)
