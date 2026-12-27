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
-- XZ SHA-256 a5646f98474bcc6b0eaa58c0d6a970fbb80c7e6f0e0876120a028f967c701acd
nott_certificates "NOTT/KProof/Run/R04130.lean.xz"
