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
-- XZ SHA-256 d4a7acf48902bbefd2a61188aba9b1d91d4004fa32abff95fea8fdafbdbe2b19
nott_certificates "NOTT/KProof/Run/R10829.lean.xz"
