# 2-8 · Testbench file that ``include``s the conditionally-compiled package

Book reference: **Example 2-8 — A testbench file that includes the
conditionally-compiled package file**, p. 23.

Companion of 2-7 — the *testbench* file is the one that pulls the package
into `$unit`. Both 2-7 and 2-8 can ``include`` the same `definitions.pkg`
without conflict because of the `` `ifndef DEFS_DONE`` guard. In real
multi-file flows, every file that touches package items just ``include``s
the .pkg at the top and lets the guard handle de-duplication.

Simulator: **Icarus**.

[← back to chapter 2 README](../README.md)
