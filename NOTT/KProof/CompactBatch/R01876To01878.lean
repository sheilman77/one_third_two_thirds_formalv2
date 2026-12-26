module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R01876
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,3,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020590557358,[],[[114114978223800000,0,3,4],[13309434942970000,7,2,3],[155118621954800000,4,3,4],[310237243909500000,4,4,5],[15541277277420000000,1,6],[1323161845274000000000,5,5,6],[29415081940000000,1,0],[29415081940000000,1,1],[29415081940000000,1,2],[29415081940000000,1,3],[29415081940000000,1,4],[29415081940000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,4,[]⟩,⟨3,0,[]⟩,⟨5,10,[]⟩,⟨7,2,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨18,7,[]⟩,⟨19,2,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,3,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01876

namespace NOTTKernel.R01877
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,3,59],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023575900817,[],[[18061763697610000,7,2,3],[211148862739200000,4,3,4],[315719439545700000,4,4,5],[21148566132230000000,1,6],[813651979998000000000,5,5,6],[33679858310000000,1,0],[33679858310000000,1,1],[33679858310000000,1,2],[33679858310000000,1,3],[33679858310000000,1,4],[33679858310000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,8,[]⟩,⟨3,6,[]⟩,⟨5,25,[]⟩,⟨7,10,[]⟩,⟨9,11,[]⟩,⟨11,4,[]⟩,⟨13,8,[]⟩,⟨15,2,[]⟩,⟨18,7,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨123,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,3,59],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01877

namespace NOTTKernel.R01878
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,3,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021315261758,[],[[17142513026360000,7,2,3],[196916012401100000,4,3,4],[327878981227800000,4,4,5],[19722051614050000000,1,6],[1068638637064000000000,5,5,6],[30450373940000000,1,0],[30450373940000000,1,1],[30450373940000000,1,2],[30450373940000000,1,3],[30450373940000000,1,4],[30450373940000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,8,[]⟩,⟨3,6,[]⟩,⟨5,21,[]⟩,⟨7,6,[]⟩,⟨9,8,[]⟩,⟨11,0,[]⟩,⟨13,6,[]⟩,⟨15,2,[]⟩,⟨18,7,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,3,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01878
