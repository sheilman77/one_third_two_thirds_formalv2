module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09927
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,5,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30045168482304,[],[[36432610100000000,16],[1373443946850900000,4,1,2],[88785593415660000000,1,3],[38614549867770000000,1,5],[24476240609160000,7,4,5],[75280803840000000,1,0],[75280803840000000,1,1],[75280803840000000,1,2],[75280803840000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,19,[1,6,9,11,12,15,16]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,5,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09927
