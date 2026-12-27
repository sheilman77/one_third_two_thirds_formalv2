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
-- XZ SHA-256 9b42b65a2b45f86fd55a17cd902a30cf8421d4802ad65e5c3928ab5a0943cf8b
nott_certificates "NOTT/KProof/Run/R10240.lean.xz"
