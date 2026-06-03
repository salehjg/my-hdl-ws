# 2-3 · Importing specific package items into a module

Book reference: **Example 2-3 — Importing specific package items into a
module**, p. 11.

`import definitions::ADD;` makes the single identifier `ADD` visible inside
the module without prefix — equivalent to a local declaration. Each enum
*label* has to be imported one by one; importing the enum *type* (`opcodes_t`)
does not pull the labels in (book p. 12 note).

The port `IW` still has to use the full `definitions::instruction_t` path —
the import statements live *inside* the module, after the port list, so they
aren't in scope where the port type is named.

[← back to chapter 2 README](../README.md)
