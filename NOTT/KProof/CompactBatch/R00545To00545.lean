module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00545
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,13,27],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006404904590,[],[[443208981969800000,0,2,3],[21884299654180000,7,2,3],[119105024946600000,4,5,6],[109421498270900000000,25,6,20,157],[9149863700000000,1,0],[9149863700000000,1,1],[9149863700000000,1,2],[9149863700000000,1,3],[9149863700000000,1,4],[9149863700000000,1,5],[9149863700000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,41,[]⟩,⟨2,22,[]⟩,⟨3,12,[]⟩,⟨5,23,[]⟩,⟨7,6,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨18,3,[]⟩,⟨19,2,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,2,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,13,27],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00545
