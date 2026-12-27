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
-- XZ SHA-256 ca1c03a94d016193fd594eab6a95f34d4403f14b4f6bf9a3ca240aaf929a00e9
nott_certificates "NOTT/KProof/Run/R10081.lean.xz"
