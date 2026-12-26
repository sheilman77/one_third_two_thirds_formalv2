module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03006
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,13,27],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004145694139,[],[[902299789683100000,0,2,3],[39819178460900000,4,1,2],[4865358561100000000,1,5],[934589464890000000,1,6],[5922420200000000,1,0],[5922420200000000,1,1],[5922420200000000,1,2],[5922420200000000,1,3],[5922420200000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,44,[]⟩,⟨3,22,[]⟩,⟨5,21,[]⟩,⟨7,19,[1]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,13,27],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03006

namespace NOTTKernel.R03007
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,13,31],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002971815385,[],[[171429267904300000,0,1,2],[777030825100000000,0,2,3],[4415679431890000000,1,5],[746802168780000000,1,6],[4245450550000000,1,0],[4245450550000000,1,1],[4245450550000000,1,2],[4245450550000000,1,3],[4245450550000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,33,[]⟩,⟨3,18,[]⟩,⟨5,21,[]⟩,⟨7,15,[1]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,6,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,13,31],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03007
