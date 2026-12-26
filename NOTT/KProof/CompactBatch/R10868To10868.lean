module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10868
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,0,11],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003025189356,[],[[187311250947500000,0,2,3],[460710117550800000,0,3,4],[323294791428500000,0,4,5],[2873425989580000000,1,5],[5041982260000000,1,0],[5041982260000000,1,1],[5041982260000000,1,2],[5041982260000000,1,3],[5041982260000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,49,[46]⟩,⟨3,16,[13]⟩,⟨5,15,[13,14]⟩,⟨7,6,[4,5]⟩,⟨11,6,[5]⟩,⟨15,5,[1]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,0,11],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10868
