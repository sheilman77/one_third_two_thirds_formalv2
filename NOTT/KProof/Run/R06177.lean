module

public import NOTT.KProof.SiteCache
public import NOTT.KProof.SharedStart
public import NOTT.KProof.IndexedBoard
public import NOTT.KProof.Compact
public import NOTT.KProof.Prices
public import NOTT.Certificates

@[expose] public section

-- Lossless generated Lean commands. See docs/Certificates.md for inspection.
-- XZ SHA-256 2d63524192fef48452209233318427e96677bf0ffe5e37038a00d88cb63702d3
nott_certificates "NOTT/KProof/Run/R06177.lean.xz"
namespace NOTTKernel.R06177
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,95,39],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06177
