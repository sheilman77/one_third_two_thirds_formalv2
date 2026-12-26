module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.IndexedBoard
public import NOTT.KProof.Compact
public import NOTT.KProof.Prices
public import NOTT.Certificates

@[expose] public section

-- Lossless generated Lean commands. See docs/Certificates.md for inspection.
-- XZ SHA-256 5eb3a52aca475ff66f524895e0d56f92cc1df4c66fba51a25934b651d4a37358
nott_certificates "NOTT/KProof/Run/R01292.lean.xz"
namespace NOTTKernel.R01292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,15,127],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01292
