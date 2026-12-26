module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00787
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,5,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048978286749,[],[[232303088308600000,4,1,2],[32764219458040000,7,4,5],[1124133832624000000000,5,5,6],[562062612653000,12,3,5],[135717536291650000000,25,6,20,157],[69968981070000000,1,0],[69968981070000000,1,1],[69968981070000000,1,2],[69968981070000000,1,3],[69968981070000000,1,4],[69968981070000000,1,5],[69968981070000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,29,[]⟩,⟨3,10,[]⟩,⟨5,0,[]⟩,⟨7,4,[]⟩,⟨9,2,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,6,[]⟩,⟨23,4,[]⟩,⟨29,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,5,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00787
