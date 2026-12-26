# Case index

[proved.csv](proved.csv) has one row per case. The module name is the Lean
module containing its proof. Replace dots with slashes and append `.lean`
to find it at the repository root. Several rows can use proofs from the
same module. The largest individual computations also import subproofs.

- [records.json](records.json) stores the node label, gate count, child visits
  and a historical hash for each original unsplit input file. Those hashes
  identify inputs from the generation stage. The files that Lean needs for
  this build are exactly the sources in the checkout. Their hashes are in
  [SHA256SUMS](../SHA256SUMS).
- [checkpoint.json](checkpoint.json) maps each case to its selected proof
  module. [remaining.txt](remaining.txt) has length zero.
- `evidence.txt.xz` is a compressed reference copy of the input data.
  [evidence.sha256](evidence.sha256) applies to its decompressed contents.
  The root manifest covers the compressed bytes.

- [formalv2-SHA256SUMS](formalv2-SHA256SUMS) is the original SHA-256 manifest
  from commit `7ad40d624cd6099c8e2c67ffa5289fa49489b111`. The inspection
  tool uses it to compare the reconstructed commands with the original files.

The material under `data/` is for inspection. The separate `.lean.xz` files
under `NOTT/KProof/` are part of the source and required for the compact build.
See the [certificate guide](../docs/Certificates.md).
