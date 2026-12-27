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
-- XZ SHA-256 a89b91a8da17a847bdea867e78b9f1a2bbf907d3dc4476e3ff3424fcb62de94e
nott_certificates "NOTT/KProof/Run/R10235.lean.xz"
