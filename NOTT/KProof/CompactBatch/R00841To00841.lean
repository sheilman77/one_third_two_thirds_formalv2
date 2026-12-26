module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00841
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,31,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009568873756,[],[[298983526112900000,0,1,2],[350508236943600000,4,1,2],[175254118471800000000,25,6,20,157],[13669819650000000,1,0],[13669819650000000,1,1],[13669819650000000,1,2],[13669819650000000,1,3],[13669819650000000,1,4],[13669819650000000,1,5],[13669819650000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,21,[]⟩,⟨3,8,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,31,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00841
