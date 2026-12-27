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
-- XZ SHA-256 b5c6b0621bebcd301fb6ddcb577b3fd0a465e5ea47247f02e2b232fd676ceb07
nott_certificates "NOTT/KProof/Run/R10224.lean.xz"
