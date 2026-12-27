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
-- XZ SHA-256 f559e340658c07e416c1a59d1986b8effc6ec05cf57ec2c8eadec99f21efdd81
nott_certificates "NOTT/KProof/Run/R10333.lean.xz"
