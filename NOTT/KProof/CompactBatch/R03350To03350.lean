module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03350
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,3,35],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013983946529,[],[[200004899642000000,4,1,2],[133205411266000000,4,3,4],[346114554421000000,4,4,5],[20020467030670000000,1,6],[1206702350290000000000,5,5,6],[19977066470000000,1,0],[19977066470000000,1,1],[19977066470000000,1,2],[19977066470000000,1,3],[19977066470000000,1,4],[19977066470000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,29,[]⟩,⟨3,21,[]⟩,⟨5,0,[]⟩,⟨7,4,[]⟩,⟨9,22,[]⟩,⟨11,12,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨21,6,[]⟩,⟨23,2,[]⟩,⟨29,4,[]⟩,⟨31,1,[]⟩,⟨35,6,[]⟩,⟨39,0,[]⟩,⟨43,4,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨99,2,[]⟩,⟨103,0,[]⟩,⟨107,1,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,3,35],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03350
