# 4-5 · Iterating an enum with `.next` / `.first` / `.prev`

Book reference: **Example 4-5 — Using special methods to iterate through
enumerated type lists**, p. 91.

Each enum variable carries the methods `.first`, `.last`, `.next(N)`,
`.prev(N)`, `.num`, `.name` (book §4.2.8). The confidence-counter FSM here
uses them so it doesn't have to hard-code the integer values of `cnt8` or
`cnt15` — it just says `State.prev(2)` and the language does the right
thing.

`{cnt[0:15]}` is the shorthand for declaring 16 sequential labels
(`cnt0`..`cnt15`).

[← back to chapter 4 README](../README.md)
