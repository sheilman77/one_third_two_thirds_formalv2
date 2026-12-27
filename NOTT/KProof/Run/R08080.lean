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
-- XZ SHA-256 cf59aebffe88333d673527b00f9f3c70f8467dec7a4b03b2526332faf66c06e1
nott_certificates "NOTT/KProof/Run/R08080.lean.xz"
