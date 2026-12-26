module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00705
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,13,27],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006620633054,[],[[575826585404400000,0,2,3],[46875399143400000,4,1,2],[14373088830870000,7,2,3],[89836238834800000,4,5,6],[71865444154350000000,25,6,20,157],[9458047220000000,1,0],[9458047220000000,1,1],[9458047220000000,1,2],[9458047220000000,1,3],[9458047220000000,1,4],[9458047220000000,1,5],[9458047220000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,44,[]⟩,⟨2,31,[]⟩,⟨3,14,[]⟩,⟨5,18,[]⟩,⟨7,7,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,4,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,13,27],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00705
