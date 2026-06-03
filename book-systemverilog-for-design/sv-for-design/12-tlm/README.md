# Chapter 12 — Behavioral and Transaction Level Modeling

Book pages 329–354. Modeling at the *transaction* level instead of pin/cycle
level: memory subsystems with read/write **tasks**, transaction-level models
connected through interfaces, bus arbitration with **semaphores**, and
transactors / bus-functional adapters (as modules and as interfaces).

These are abstract, simulation-oriented models (mostly not synthesizable) —
the point is fast, readable system modeling.

[← back to master README](../README.md)

## Examples

| Folder | Covers | What it shows |
|---|---|---|
| [12-1-memory-tasks](12-1-memory-tasks/README.md) | 12-1 | A memory subsystem whose interface is `read`/`write` **tasks** — one call moves a whole transaction. (p. 333) |
| [12-2-tlm-interface](12-2-tlm-interface/README.md) | 12-2 | Two blocks talking through an **interface** that encapsulates the memory tasks. (p. 335) |
| [12-3-arbitration](12-3-arbitration/README.md) | 12-3 | Two masters sharing one resource, arbitrated with a **semaphore**. (p. 338) |
| [12-6-bus-adapter](12-6-bus-adapter/README.md) | 12-4/12-6/12-7 | A master **adapter** (transactor) that turns transaction calls into bus activity. (pp. 341–348) |
