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
-- XZ SHA-256 cad8f238bd7366b1f2f4e56bb4a1561bb37fe3e45924c045de9bc668ea018ddc
nott_certificates "NOTT/KProof/Run/R10688.lean.xz"
