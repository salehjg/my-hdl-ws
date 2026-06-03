# 6-ref-arguments · Pass by `ref` (and `const ref`)

Book reference: **§6.3.11 Passing argument values by reference instead of
copy**, p. 161.

A `ref` formal argument aliases the caller's storage — no copy-in/copy-out,
which matters for large arrays and structs. `const ref` permits reading the
caller's object but forbids modifying it.

Only **automatic** tasks/functions can have `ref` args (book note, p. 162).
`fill_packet` takes the input array `const ref` (read-only, no copy) and
writes the result struct through a plain `ref`.

[← back to chapter 6 README](../README.md)
