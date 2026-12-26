module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00614
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,3,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048302804494,[],[[20321946413490000,7,4,5],[1568689670063000000000,5,5,6],[2967805358651000,12,2,5],[171565516496850000000,25,6,20,157],[69004006420000000,1,0],[69004006420000000,1,1],[69004006420000000,1,2],[69004006420000000,1,3],[69004006420000000,1,4],[69004006420000000,1,5],[69004006420000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,20,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,22,[]⟩,⟨7,6,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,3,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00614
