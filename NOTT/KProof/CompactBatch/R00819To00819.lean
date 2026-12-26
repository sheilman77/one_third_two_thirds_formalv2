module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00819
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,15,21],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002195204270,[],[[691489622751000000,0,1,2],[233254090849900000,0,5,6],[37628143199550000000,25,6,20,157],[3136006100000000,1,0],[3136006100000000,1,1],[3136006100000000,1,2],[3136006100000000,1,3],[3136006100000000,1,4],[3136006100000000,1,5],[3136006100000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,17,[]⟩,⟨2,44,[1]⟩,⟨3,19,[]⟩,⟨5,0,[]⟩,⟨7,4,[]⟩,⟨9,5,[]⟩,⟨11,5,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,15,21],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00819
