module

public import NOTT.KProof.SiteCache
public import NOTT.KProof.SharedStart
public import NOTT.KProof.IndexedBoard
public import NOTT.KProof.Compact
public import NOTT.KProof.Prices
public import NOTT.Certificates

@[expose] public section

-- Lossless generated Lean commands. See docs/Certificates.md for inspection.
-- XZ SHA-256 f68dd385b4df6d29a23841c17d845e9c8a68dc1764b1052f985c92e3588532c2
nott_certificates "NOTT/KProof/Run/R05239.lean.xz"
namespace NOTTKernel.R05239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,23,15],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05239
