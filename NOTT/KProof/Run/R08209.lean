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
-- XZ SHA-256 a2015b5e90dd04085d80a275c10f447bb729291a4bfbf775fb9f63590d9a2e18
nott_certificates "NOTT/KProof/Run/R08209.lean.xz"
