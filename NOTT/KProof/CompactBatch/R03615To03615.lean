module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03615
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,29,13],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012103403306,[],[[500000000000000000,4,1,2],[39461174517730000000,1,5],[7658759234690000000,1,6],[2914647399890000,14],[17290576150000000,1,0],[17290576150000000,1,1],[17290576150000000,1,2],[17290576150000000,1,3],[17290576150000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,56,[1,26,27,30,41,53,54]⟩,⟨3,13,[11]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨9,4,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨125,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,29,13],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03615
