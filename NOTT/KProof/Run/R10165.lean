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
-- XZ SHA-256 c922fb957cf10e6d439b843a6a20d391fb1ad2b6e1a11a361319fc1daffcad25
nott_certificates "NOTT/KProof/Run/R10165.lean.xz"
