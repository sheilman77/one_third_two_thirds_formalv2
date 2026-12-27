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
-- XZ SHA-256 48d569e5c797e2ba708b35f0fe960a2f203231d7a64a72da52a9f037f2ad4ea8
nott_certificates "NOTT/KProof/Run/R10384.lean.xz"
