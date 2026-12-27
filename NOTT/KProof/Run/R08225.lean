module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart
public import NOTT.Certificates

@[expose] public section

-- Lossless certificate commands. See inspect_certificates.py for plain Lean.
-- XZ SHA-256 3a8b4ba930763cb7d6a410a74f6790a8de66c314d3ebc9fafd0018f05fdf9224
nott_certificates "NOTT/KProof/Run/R08225.lean.xz"
