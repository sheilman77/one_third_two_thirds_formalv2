module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R02162
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,13,27],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003940517168,[],[[181416648702200000,0,1,2],[764856332275100000,0,2,3],[4226381530320000000,1,5],[1157578992430000000,1,6],[5629310240000000,1,0],[5629310240000000,1,1],[5629310240000000,1,2],[5629310240000000,1,3],[5629310240000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,39,[]⟩,⟨3,16,[]⟩,⟨5,17,[]⟩,⟨7,12,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,10,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,13,27],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02162

namespace NOTTKernel.R02163
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,13,31],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002680165278,[],[[165100784531500000,0,1,2],[788758867189100000,0,2,3],[3574685944610000000,1,5],[1047006498410000000,1,6],[3828807540000000,1,0],[3828807540000000,1,1],[3828807540000000,1,2],[3828807540000000,1,3],[3828807540000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,47,[]⟩,⟨3,18,[]⟩,⟨5,20,[]⟩,⟨7,15,[1]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,10,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,13,31],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02163
