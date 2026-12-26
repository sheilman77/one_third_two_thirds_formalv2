module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06610
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005628593321,[],[[728274832012500000,0,0,1],[195044683719900000,0,3,4],[6034115211130000000,1,4],[1645190402280000,7,3,4],[11257186640000000,1,0],[11257186640000000,1,1],[11257186640000000,1,2],[11257186640000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,24,[1,12,14,23]⟩,⟨2,0,[]⟩,⟨3,2,[]⟩,⟨5,7,[6]⟩,⟨7,2,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨26,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06610

namespace NOTTKernel.R06611
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002476667995,[],[[692522604896900000,0,0,1],[263283551762700000,0,3,4],[4424337670030000000,1,4],[4953335990000000,1,0],[4953335990000000,1,1],[4953335990000000,1,2],[4953335990000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,47,[1,2,12,14,24,27,34,40,46]⟩,⟨2,0,[]⟩,⟨3,2,[]⟩,⟨5,13,[1,7,12]⟩,⟨7,2,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06611
