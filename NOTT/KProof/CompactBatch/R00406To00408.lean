module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00406
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,1,7,27],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019250140371,[],[[59041308824700000,4,1,2],[24058468420940000,7,2,3],[34929666175640000,7,3,4],[205568545840000000,1,5],[18673357553740000000,1,6],[1628380882243000000000,5,4,6],[27500200530000000,1,0],[27500200530000000,1,1],[27500200530000000,1,2],[27500200530000000,1,3],[27500200530000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,7,[]⟩,⟨3,0,[]⟩,⟨5,16,[]⟩,⟨7,6,[]⟩,⟨9,12,[]⟩,⟨11,5,[]⟩,⟨13,18,[10]⟩,⟨15,9,[1]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,1,7,27],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00406

namespace NOTTKernel.R00407
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,1,7,29],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017322637948,[],[[96206401864400000,4,1,2],[24925643305790000,7,2,3],[32668030534800000,7,3,4],[142402063810000000,1,5],[17269899905360000000,1,6],[1542287725508000000000,5,4,6],[24746625640000000,1,0],[24746625640000000,1,1],[24746625640000000,1,2],[24746625640000000,1,3],[24746625640000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,9,[]⟩,⟨3,0,[]⟩,⟨5,11,[]⟩,⟨7,6,[]⟩,⟨9,7,[]⟩,⟨11,5,[]⟩,⟨13,9,[]⟩,⟨15,9,[1]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,1,7,29],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00407

namespace NOTTKernel.R00408
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,1,7,31],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016715079030,[],[[99406212944800000,4,1,2],[25460008604060000,7,2,3],[32221025110370000,7,3,4],[181198565040000000,1,5],[16899238616020000000,1,6],[1534566517868000000000,5,4,6],[23878684330000000,1,0],[23878684330000000,1,1],[23878684330000000,1,2],[23878684330000000,1,3],[23878684330000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,9,[]⟩,⟨3,0,[]⟩,⟨5,11,[]⟩,⟨7,7,[]⟩,⟨9,5,[]⟩,⟨11,5,[]⟩,⟨13,11,[]⟩,⟨15,7,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,3,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,1,7,31],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00408
