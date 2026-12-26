module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06764
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,15,63],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010700453141,[],[[152852205631850000,2,2,3],[34714779436820000,7,3,4],[19937203305990000000,1,6],[1479286249245000000000,5,4,6],[15286361630000000,1,0],[15286361630000000,1,1],[15286361630000000,1,2],[15286361630000000,1,3],[15286361630000000,1,4],[15286361630000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,17,[]⟩,⟨7,10,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,15,63],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06764
