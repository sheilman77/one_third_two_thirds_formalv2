module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.BoardLink
public import NOTT.KProof.Compact
public import NOTT.KProof.Prices
public import NOTT.Certificates

@[expose] public section

-- Lossless generated Lean commands. See docs/Certificates.md for inspection.
-- XZ SHA-256 4c852ed80eb859d312a085bee4297c9f7fe06735746d630b14b57bd11fa4f823
nott_certificates "NOTT/KProof/Run/R10489.lean.xz"
namespace NOTTKernel.R10489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10489
