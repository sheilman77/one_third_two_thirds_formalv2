module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09970
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,15,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007551557175,[],[[777971991993800000,0,1,2],[81350619581700000,4,1,2],[5167509761700000,4,4,5],[7547922843070000000,1,6],[6013852962040000,7,5,6],[10787938820000000,1,0],[10787938820000000,1,1],[10787938820000000,1,2],[10787938820000000,1,3],[10787938820000000,1,4],[10787938820000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,37,[1,2,14,24]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,15,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09970
