# 4-1 · Directly referencing typedefs from a package

Book reference: **Example 4-1 — Directly referencing typedef definitions
from a package**, p. 77.

The `chip_types` package defines a single typedef `dtype_t`. With
`` `define TWO_STATE`` on the compile command line, `dtype_t` is `bit`;
otherwise it's `logic`. `counter.sv` uses `chip_types::dtype_t` on every
port — switching the whole project between 2-state and 4-state is a single
`+define+` away.

[← back to chapter 4 README](../README.md)
