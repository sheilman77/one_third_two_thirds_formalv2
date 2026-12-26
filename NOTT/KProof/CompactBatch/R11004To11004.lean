module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R11004
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,3,7,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1222897060600601711584819,[],[[15472481990543506159793500000,3,3,4,3],[5299934746323432047894910000,7,4,5],[436312126122300000,24,5,1214711769170000,7714446721778647],[13642152384133734013170000000,1,0],[13642152384133734013170000000,1,1],[13642152384133734013170000000,1,2],[13642152384133734013170000000,1,3],[13642152384133734013170000000,1,4],[13642152384133734013170000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨32,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,3,7,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11004
