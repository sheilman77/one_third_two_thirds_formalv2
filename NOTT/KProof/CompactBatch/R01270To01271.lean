module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R01270
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,23,2],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005393576510,[],[[706457568338000000,0,3,4],[14247845410870000,7,5,6],[75531988776650000000,25,6,20,157],[7705109300000000,1,0],[7705109300000000,1,1],[7705109300000000,1,2],[7705109300000000,1,3],[7705109300000000,1,4],[7705109300000000,1,5],[7705109300000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨9,10,[6,7,8,9]⟩,⟨11,6,[4,5]⟩,⟨13,6,[4,5]⟩,⟨15,4,[3]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩,⟨63,3,[1,2]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,23,2],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01270

namespace NOTTKernel.R01271
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,23,3],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003831185287,[],[[704175413022000000,0,3,4],[14121272151300000,7,5,6],[77305932732450000000,25,6,20,157],[5473121840000000,1,0],[5473121840000000,1,1],[5473121840000000,1,2],[5473121840000000,1,3],[5473121840000000,1,4],[5473121840000000,1,5],[5473121840000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨9,9,[6,7,8]⟩,⟨11,6,[4,5]⟩,⟨13,6,[4,5]⟩,⟨15,4,[3]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩,⟨63,3,[1,2]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,23,3],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01271
