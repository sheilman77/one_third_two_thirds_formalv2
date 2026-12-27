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
-- XZ SHA-256 12d5bd3995fc43ebd9750d5c18dbee3c5962ab9a73ca9186db756e48fba2222d
nott_certificates "NOTT/KProof/Run/R10900.lean.xz"
