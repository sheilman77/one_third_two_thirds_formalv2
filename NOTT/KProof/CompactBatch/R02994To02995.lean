module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R02994
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,9],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002525522413,[],[[152274889310600000,0,1,2],[752033933920400000,0,2,3],[36330091137300000,0,4,5],[5940317767200000000,1,5],[4209204020000000,1,0],[4209204020000000,1,1],[4209204020000000,1,2],[4209204020000000,1,3],[4209204020000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,22,[16]⟩,⟨3,13,[]⟩,⟨5,18,[1,8,15]⟩,⟨7,14,[1,2,11]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,4,[]⟩,⟨23,4,[1]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,9],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02994

namespace NOTTKernel.R02995
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,11],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001412376768,[],[[162626429646500000,0,1,2],[746614388358600000,0,2,3],[35919740422900000,0,4,5],[5486298118480000000,1,5],[2353961280000000,1,0],[2353961280000000,1,1],[2353961280000000,1,2],[2353961280000000,1,3],[2353961280000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,29,[21]⟩,⟨3,14,[6]⟩,⟨5,18,[1,8,15]⟩,⟨7,16,[1,2,8,13]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,6,[]⟩,⟨23,4,[1]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,11],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02995
