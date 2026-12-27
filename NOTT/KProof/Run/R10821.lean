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
-- XZ SHA-256 300ae3cf14dce8cf54f8b1f4c88476547c1acf559ea98c0a0f914ea66deff04e
nott_certificates "NOTT/KProof/Run/R10821.lean.xz"
