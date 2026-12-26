module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R02178
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,15,27],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003414066285,[],[[181762096401900000,0,1,2],[767829719972200000,0,2,3],[3444855996860000000,1,5],[1605716840830000000,1,6],[4877237550000000,1,0],[4877237550000000,1,1],[4877237550000000,1,2],[4877237550000000,1,3],[4877237550000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,40,[]⟩,⟨3,16,[]⟩,⟨5,19,[]⟩,⟨7,12,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,10,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,15,27],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02178
