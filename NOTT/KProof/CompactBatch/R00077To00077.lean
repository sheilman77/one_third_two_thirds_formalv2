module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00077
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218716156406347179464585,[],[[12197454069792713104685700000,4,1,2],[4082814502321688594110160000,7,2,3],[3362371852893499378448030000,7,3,4],[286667670297200000,24,4,1214711769170000,6827272709332647],[8008774472694358929170000000,1,0],[8008774472694358929170000000,1,1],[8008774472694358929170000000,1,2],[8008774472694358929170000000,1,3],[8008774472694358929170000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[2,3]⟩,⟨7,3,[1,2]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨24,0,[]⟩,⟨25,0,[]⟩,⟨26,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00077
