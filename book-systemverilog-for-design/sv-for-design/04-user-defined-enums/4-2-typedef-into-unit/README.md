# 4-2 · Importing a package typedef into `$unit`

Book reference: **Example 4-2 — Importing package typedef definitions into
$unit**, p. 78.

Same package as 4-1, but the `import chip_types::dtype_t;` line at file
scope puts `dtype_t` in the compilation unit so the module port list can
write `dtype_t [15:0] count` instead of the longer
`chip_types::dtype_t [15:0] count`.

Trade-off: nice and concise, but adds an implicit `$unit` dependency to
every file that gets compiled with this one.

Simulator: **Icarus** (Verilator wants packages compiled as their own files,
not `$unit`-style imports).

[← back to chapter 4 README](../README.md)
