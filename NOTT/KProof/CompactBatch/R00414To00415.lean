module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00414
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,1,11],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003175005222,[],[[168802240611200000,0,1,2],[726285608340000000,0,2,3],[48298736129900000,0,4,5],[95766961430000000,1,4],[5576157881200000000,1,5],[5291675370000000,1,0],[5291675370000000,1,1],[5291675370000000,1,2],[5291675370000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,33,[]⟩,⟨2,22,[16]⟩,⟨3,13,[]⟩,⟨5,15,[6]⟩,⟨7,8,[1]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨17,10,[]⟩,⟨19,4,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,1,11],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00414

namespace NOTTKernel.R00415
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,1,13],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002620902882,[],[[301760064842500000,0,1,2],[602398366990800000,0,2,3],[51572873919500000,0,4,5],[4431237596190000000,1,5],[4368171470000000,1,0],[4368171470000000,1,1],[4368171470000000,1,2],[4368171470000000,1,3],[4368171470000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,33,[]⟩,⟨2,33,[21]⟩,⟨3,14,[6]⟩,⟨5,4,[]⟩,⟨7,7,[1]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨17,10,[]⟩,⟨19,4,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,1,13],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00415
