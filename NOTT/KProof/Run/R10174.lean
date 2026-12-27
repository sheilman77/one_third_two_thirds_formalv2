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
-- XZ SHA-256 038e0d989ab2a2bb029d5183bc5ad98e1a7a3fbcec5ca01dbdd6ceaacf817125
nott_certificates "NOTT/KProof/Run/R10174.lean.xz"
