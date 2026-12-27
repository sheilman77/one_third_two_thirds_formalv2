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
-- XZ SHA-256 a374a26ce14154c58785f00c5d8ffe1154ddd10fac4d3398d8d1517b1d297cf1
nott_certificates "NOTT/KProof/Run/R10313.lean.xz"
