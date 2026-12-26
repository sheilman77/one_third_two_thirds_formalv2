module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00028
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,1,1,31],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022577363850,[],[[18070258106080000,7,1,2],[204402821481400000,4,2,3],[30744729872890000,7,3,4],[20477911087890000000,1,5],[1030444772475000000000,5,4,5],[37628939750000000,1,0],[37628939750000000,1,1],[37628939750000000,1,2],[37628939750000000,1,3],[37628939750000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,4,[]⟩,⟨2,25,[]⟩,⟨3,6,[]⟩,⟨4,8,[]⟩,⟨5,0,[]⟩,⟨6,6,[]⟩,⟨7,2,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,1,1,31],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00028
