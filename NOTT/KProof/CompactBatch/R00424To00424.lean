module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00424
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,1,31],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040077346417,[],[[24258157398750000,7,2,3],[34104957365670000,7,3,4],[17119274260200000000,1,5],[1705247868284000000000,5,4,5],[753192786991000,13,1,3,4],[66795577360000000,1,0],[66795577360000000,1,1],[66795577360000000,1,2],[66795577360000000,1,3],[66795577360000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,1,31],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00424
