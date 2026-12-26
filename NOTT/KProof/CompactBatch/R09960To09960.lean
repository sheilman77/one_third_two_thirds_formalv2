module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09960
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,13,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨22680000000000,227060856830414880,[1,1,1,2,1,3,1,4,3,7,1,5,12,1,4,2,10,7,24,3,18,54],[[9747639695239992000000,4,1,2],[477539121141936000000,4,4,5],[428340556028246400000000,1,6],[342363300597536400000,7,5,6],[1583836381169028000000,20],[372652614910800000000,1,0],[372652614910800000000,1,1],[372652614910800000000,1,2],[372652614910800000000,1,3],[372652614910800000000,1,4],[372652614910800000000,1,5],[1,33,3,0,190060365740283360000000000],[1,34,3,1,95030182870141680000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨3,31,[1,17,28]⟩,⟨5,0,[]⟩,⟨7,3,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,13,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09960
