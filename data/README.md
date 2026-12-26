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

These files help with inspection and cross-checking. The declaration
[NOTTKernel.Progress.recover](../NOTT/KProof/Progress.lean) uses the Lean
proofs themselves. Its soundness does not depend on reading any of the
JSON, CSV, XZ, text or log files.
