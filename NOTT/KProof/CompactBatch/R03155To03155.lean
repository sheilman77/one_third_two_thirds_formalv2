module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03155
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,2,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026549290557,[],[[226444467938400000,4,1,2],[114590773175000000,4,3,4],[342052820600300000,4,4,5],[15883524472250000000,1,6],[1584559691431000000000,5,5,6],[37927557940000000,1,0],[37927557940000000,1,1],[37927557940000000,1,2],[37927557940000000,1,3],[37927557940000000,1,4],[37927557940000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,18,[]⟩,⟨3,10,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,8,[]⟩,⟨11,4,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,2,[]⟩,⟨31,7,[1,2,3,4]⟩,⟨34,3,[]⟩,⟨35,2,[]⟩,⟨39,0,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,2,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03155
