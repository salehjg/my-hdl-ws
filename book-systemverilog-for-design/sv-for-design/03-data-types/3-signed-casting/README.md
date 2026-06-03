# 3-signed-casting · Compile-time cast operator

Book reference: **§3.6 Signed/unsigned modifiers** (p. 55) and **§3.9 Type
casting** (p. 67).

Three flavors of the SystemVerilog `'(...)` cast:

| Cast form | Purpose |
|---|---|
| `<type>'(expr)` | convert to a specific type/typedef |
| `<size>'(expr)` | convert to a specific vector width |
| `<sign>'(expr)` | re-interpret as signed/unsigned (no bit-pattern change) |

All three are compile-time (synthesizable) — for run-time checking use
`$cast(dest, src)` (book §3.9.2).

[← back to chapter 3 README](../README.md)
