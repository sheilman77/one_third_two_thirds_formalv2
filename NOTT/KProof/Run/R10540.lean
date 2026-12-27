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
-- XZ SHA-256 a7d15bea67bc518bdc8f9bb3df4b39e779c4d43191a4b8e41779debb7e879cd5
nott_certificates "NOTT/KProof/Run/R10540.lean.xz"
