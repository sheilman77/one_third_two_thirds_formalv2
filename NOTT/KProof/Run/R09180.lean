module

public import NOTT.KProof.SiteCache
public import NOTT.KProof.SharedStart
public import NOTT.KProof.IndexedBoard
public import NOTT.KProof.Compact
public import NOTT.KProof.Prices
public import NOTT.Certificates

@[expose] public section

-- Lossless generated Lean commands. See docs/Certificates.md for inspection.
-- XZ SHA-256 727abf679982f8cc237d50c5a9a74f249a810e14ba2b854af49c9b5f60bbf86e
nott_certificates "NOTT/KProof/Run/R09180.lean.xz"
namespace NOTTKernel.R09180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,23,11],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09180
