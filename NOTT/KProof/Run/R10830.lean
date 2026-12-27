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
-- XZ SHA-256 ec9b5f66295f42e1172ed0649b265036293eb1e4ed97f7917b872c8eccfa32a5
nott_certificates "NOTT/KProof/Run/R10830.lean.xz"
