module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00224
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1224983337091281699171674,[],[[2676137845661039207858700000,3,3,4,3],[5783864163610311842797900000,7,4,5],[501817789061900000,24,5,1214711769170000,7714446721778647],[17119279868802831952790000000,1,0],[17119279868802831952790000000,1,1],[17119279868802831952790000000,1,2],[17119279868802831952790000000,1,3],[17119279868802831952790000000,1,4],[17119279868802831952790000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨32,0,[]⟩,⟨33,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00224
