# 12-2 · Transaction-level model across an interface

Book reference: **Example 12-2 — Two memory subsystems connected by an
interface**, p. 335.

The interface encapsulates both the storage and the `read`/`write`
transaction methods. A `producer` writes three transactions through the
interface and a `consumer` reads them back — neither knows the other's
implementation, they just call interface methods. `modport`s give each block
only the method it's allowed to use (`producer` imports `write`, `consumer`
imports `read`).

[← back to chapter 12 README](../README.md)
