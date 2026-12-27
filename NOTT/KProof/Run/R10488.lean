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
-- XZ SHA-256 85a95d4625867ff89825c45a2fc17a0f7d1e89d27cadf60ed3c0d23aad0f1396
nott_certificates "NOTT/KProof/Run/R10488.lean.xz"
