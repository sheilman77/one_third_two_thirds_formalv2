module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.BoardLink
public import NOTT.KProof.Compact
public import NOTT.KProof.Prices
public import NOTT.Certificates

@[expose] public section

-- Lossless generated Lean commands. See docs/Certificates.md for inspection.
-- XZ SHA-256 fa3bf42c33622ce5ae7c961f0213f7feb7018f37e4b83c07513108f0cfeb8de7
nott_certificates "NOTT/KProof/Run/R09679.lean.xz"
namespace NOTTKernel.R09679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,127,11],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09679
