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
-- XZ SHA-256 b2d37fb12ddff0948daf6957e1ecd16f41be5d04ba2bccbe42279f622b8c8d98
nott_certificates "NOTT/KProof/Run/R03210.lean.xz"
