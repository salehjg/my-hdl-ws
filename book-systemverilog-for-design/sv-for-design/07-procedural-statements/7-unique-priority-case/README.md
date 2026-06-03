# 7-unique-priority-case · `unique`/`priority` decisions

Book reference: **§7.9 Enhanced case statements** and **§7.10 Enhanced
if…else decisions**, pp. 195–205.

* `unique case` — declares the branches are parallel and the set is
  complete; tools warn at run time on overlaps or unmatched values. Replaces
  the old `// synopsys full_case parallel_case` pragmas with real language
  semantics.
* `priority if`/`priority case` — first matching branch wins; the set must
  be complete. Used here for a fixed-priority arbiter.

[← back to chapter 7 README](../README.md)
