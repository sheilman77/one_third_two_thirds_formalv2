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
-- XZ SHA-256 b19a028516203dad4ef4edd70adf52ae07ac6d293d9d0be9d5a8847f557ee5fd
nott_certificates "NOTT/KProof/Run/R10069.lean.xz"
