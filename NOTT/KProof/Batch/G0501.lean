module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06796
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,3,27],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012063801936,[],[[547140456885400000,0,2,3],[10030851253600000,7,0,1],[17627551528930000,7,3,4],[10050957590160000000,1,5],[759670027533000000000,5,4,5],[20106336560000000,1,0],[20106336560000000,1,1],[20106336560000000,1,2],[20106336560000000,1,3],[20106336560000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,11,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,3,27],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06796

namespace NOTTKernel.R06797
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,3,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010731227682,[],[[804213202736400000,0,0,1],[1852050708900000,0,2,3],[4989925356430000,7,0,1],[7201774649520000,7,3,4],[5007810735900000000,1,5],[221184929309000000000,5,4,5],[17885379470000000,1,0],[17885379470000000,1,1],[17885379470000000,1,2],[17885379470000000,1,3],[17885379470000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,36,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,3,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06797
