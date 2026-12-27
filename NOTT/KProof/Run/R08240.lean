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
-- XZ SHA-256 aad0c27cd082fda310a64d10adf120de4a918bb7996ca7c1a4ff6d96bc633f59
nott_certificates "NOTT/KProof/Run/R08240.lean.xz"
