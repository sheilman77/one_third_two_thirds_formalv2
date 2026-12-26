module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R02205
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,2,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10044881927636,[],[[11250276443090000,7,2,3],[152158297906000000,4,3,4],[35364104693790000,7,4,5],[18085631208810000000,1,6],[1734259052447000000000,5,5,6],[280568437872000,13,2,4,5],[64117039480000000,1,0],[64117039480000000,1,1],[64117039480000000,1,2],[64117039480000000,1,3],[64117039480000000,1,4],[64117039480000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,2,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02205

namespace NOTTKernel.R02206
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,2,59],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046673898754,[],[[54536943308200000,4,3,4],[39874662084400000,7,4,5],[20317352829420000000,1,6],[1962398625320000000000,5,5,6],[1479698150038000,13,2,4,5],[66676998220000000,1,0],[66676998220000000,1,1],[66676998220000000,1,2],[66676998220000000,1,3],[66676998220000000,1,4],[66676998220000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨123,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,2,59],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02206

namespace NOTTKernel.R02207
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,2,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10044383932328,[],[[9688046451780000,7,2,3],[143924996938500000,4,3,4],[35656307917030000,7,4,5],[19062743331770000000,1,6],[1665697020287000000000,5,5,6],[460683802032000,13,2,4,5],[63405617610000000,1,0],[63405617610000000,1,1],[63405617610000000,1,2],[63405617610000000,1,3],[63405617610000000,1,4],[63405617610000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,2,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02207
