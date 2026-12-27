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
-- XZ SHA-256 5e80e70b27fd3326d73e5f36a59945f7eb881e7fe00a5003d5f0ece2cd873849
nott_certificates "NOTT/KProof/Run/R10815.lean.xz"
