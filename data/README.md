# Case index

[proved.csv](proved.csv) has one row per case. The module name is the Lean
module containing its proof. Replace dots with slashes and append `.lean`
to find it at the repository root. Several rows can use proofs from the
same module. Each regenerated module contains its complete case proof.

## Counts and encoding

The `gates` column counts all 292,912 admissible first gates covered by the
proof. Lean uses the initial coordinates and the gate intersection test to
select 114,138 gates for explicit checks. The `visits` column counts child
visits below those selected gates, 1,372,634 in total. A case can have
zero selected gates even when its full gate list is nonempty.

In the decompressed evidence, the fourth semicolon-delimited field gives
alternating gate and bit mask values in decimal, or `-` for an empty list.
For each mask, bit 0 selects the initial move. A set bit means a full step
and a clear bit means a difference. Bits 1 through `n` make the same choice
for child visits in traversal order. A final set bit at position `n + 1`
marks the end, so the bit length minus two gives the number of child visits.

## Files

- [records.json](records.json) stores the node label, gate count, child visits
  and a historical hash for each original unsplit input file. Those hashes
  identify inputs from the generation stage. The files that Lean needs for
  this build are exactly the sources in the checkout. Their hashes are in
  [SHA256SUMS](../SHA256SUMS).
- [checkpoint.json](checkpoint.json) maps each case to its selected proof
  module. [remaining.txt](remaining.txt) has length zero.
- `evidence.txt.xz` is a compressed reference copy of the current input data.
  [evidence.sha256](evidence.sha256) applies to its decompressed contents.
  The root manifest covers the compressed bytes.
- [formalv2-SHA256SUMS](formalv2-SHA256SUMS) is the original SHA-256 manifest
  from commit `7ad40d624cd6099c8e2c67ffa5289fa49489b111`. It records historical provenance.
- [optimized-SHA256SUMS](optimized-SHA256SUMS) lists the hashes of all
  2,150 generated case modules. The final column in records.json remains
  the historical input hash. The root manifest covers all current source files.

The material under this directory supports independent inspection. Each case
proof contains its own data in plain Lean. See the [certificate guide](../docs/Certificates.md).
