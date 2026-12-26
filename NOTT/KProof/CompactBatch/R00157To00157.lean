module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00157
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215686235288464354028618,[],[[30462671563273383079449400000,0,2,3],[34954725701797699302642100000,0,3,4],[10055648600308549795454900000,4,1,2],[1488813586073161775632170000,7,2,3],[1416516969871683440056400000,7,3,4],[139496676678600000,24,4,1214711769170000,6827272709332647],[1948932237171650411070000000,1,0],[1948932237171650411070000000,1,1],[1948932237171650411070000000,1,2],[1948932237171650411070000000,1,3],[1948932237171650411070000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,10,[9]⟩,⟨1,5,[4]⟩,⟨2,24,[8,9,11,12,13,15,16,17,20,21,22]⟩,⟨3,15,[2,3,5,6,8,9,10,13,14]⟩,⟨5,14,[2,6,7,8,11,12,13]⟩,⟨7,20,[1,2,4,5,6,7,9,10,11,12,13,15,16,17,18,19]⟩,⟨9,0,[]⟩,⟨11,2,[]⟩,⟨13,3,[2]⟩,⟨15,4,[1,2,3]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00157
