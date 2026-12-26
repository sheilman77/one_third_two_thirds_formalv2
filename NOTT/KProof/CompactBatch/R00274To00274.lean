module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00274
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216690891972645826146647,[],[[15361367929066966295635300000,2,3,4],[4264438571538967084363950000,7,4,5],[396012095744600000,24,5,1214711769170000,7714446721778647],[3298538004612162205940000000,1,0],[3298538004612162205940000000,1,1],[3298538004612162205940000000,1,2],[3298538004612162205940000000,1,3],[3298538004612162205940000000,1,4],[3298538004612162205940000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[1]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00274
