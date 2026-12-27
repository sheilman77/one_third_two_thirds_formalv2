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
-- XZ SHA-256 b42b50a6f378eb6120d8c4b87dd0531ab3e7696c7782cb613be5d81b94f1fbab
nott_certificates "NOTT/KProof/Run/R10413.lean.xz"
