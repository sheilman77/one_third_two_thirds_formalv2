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
-- XZ SHA-256 e82e398b489853f3c8e952c3845aad3bcacf3affda54d71d5b471e2f95e17d18
nott_certificates "NOTT/KProof/Run/R10190.lean.xz"
