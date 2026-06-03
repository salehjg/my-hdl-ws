# 10-9 · Interface methods (tasks/functions in interfaces)

Book reference: **Example 10-9** (modports selecting methods, p. 291),
**10-10/10-11** (importing/exporting methods, p. 294).

An interface can hold tasks and functions. A modport `import`s them so a
connecting module calls them like object methods — here the `cpu` calls
`m.write(addr,data)` and `m.read(addr)` and the bus protocol stays inside the
interface.

The book also covers the mirror direction — a module defining a method that
the interface `export`s upward (10-11). The import direction shown here is
the more common synthesizable pattern.

[← back to chapter 10 README](../README.md)
