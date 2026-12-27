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
-- XZ SHA-256 ca60be095e94fdb3a2f2753b7852e73822cf1c331f69b2d5d712d50b4baca7c6
nott_certificates "NOTT/KProof/Run/R08163.lean.xz"
