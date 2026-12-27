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
-- XZ SHA-256 a6583dd18b106b889b3a3f9450eb0f107c47c3be948306d7cc2f47cefee2ccd4
nott_certificates "NOTT/KProof/Run/R10618.lean.xz"
