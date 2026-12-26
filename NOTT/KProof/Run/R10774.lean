module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.BoardLink
public import NOTT.KProof.Compact
public import NOTT.KProof.Prices
public import NOTT.Certificates

@[expose] public section

-- Lossless generated Lean commands. See docs/Certificates.md for inspection.
-- XZ SHA-256 f7661edf288c85678a26e2c6180fb46008c8283cda395cd9058b5d6ea31ae935
nott_certificates "NOTT/KProof/Run/R10774.lean.xz"
namespace NOTTKernel.R10774
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,127,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10774
