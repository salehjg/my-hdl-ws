# Chapter 5 — Arrays, Structures and Unions

Book pages 95–136. Structures (packed/unpacked, value lists, defaults),
unions (unpacked/tagged/packed), packed vs unpacked arrays, copying,
arrays of arrays, the `foreach` loop, and `$bits`/array-query functions.

[← back to master README](../README.md)

## Examples

| # | Folder | What it shows |
|---|---|---|
| 5-1 | [5-1-structures-unions](5-1-structures-unions/README.md) | An ALU whose instruction word is a packed struct; the operand is a packed `union` of signed/unsigned views. (book p. 112) |
| 5-2 | [5-2-array-of-structs](5-2-array-of-structs/README.md) | An instruction register modeled as a packed array of 32 instruction structs. (book p. 129) |
| — | [5-struct-basics](5-struct-basics/README.md) | Struct declaration, member assignment, value-list `'{…}` init, `default:`, and packed-vector access. (§5.1, p. 96) |
| — | [5-packed-unpacked-arrays](5-packed-unpacked-arrays/README.md) | Packed vs unpacked arrays, slices, copying rules, `$bits`, `$size`/`$dimensions`. (§5.3/§5.5/§5.6) |
| — | [5-foreach](5-foreach/README.md) | The `foreach` loop iterating single- and multi-dimensional arrays. (§5.4, p. 130) |
