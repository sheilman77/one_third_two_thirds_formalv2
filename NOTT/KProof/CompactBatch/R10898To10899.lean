module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10898
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,3,11,59],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1220852887232973800068043,[],[[48190609098083259546345300000,4,2,3],[603275358639100000,24,6,1214711769170000,8602688867880647],[8773025804248285811490000000,1,0],[8773025804248285811490000000,1,1],[8773025804248285811490000000,1,2],[8773025804248285811490000000,1,3],[8773025804248285811490000000,1,4],[8773025804248285811490000000,1,5],[8773025804248285811490000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,7,[]⟩,⟨1,6,[]⟩,⟨3,4,[]⟩,⟨5,6,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,2,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨123,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,3,11,59],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10898

namespace NOTTKernel.R10899
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,3,11,63],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219810861266585824241401,[],[[56164543479824691005753400000,4,2,3],[537630696389800000,24,6,1214711769170000,8602688867880647],[7284417280836891773430000000,1,0],[7284417280836891773430000000,1,1],[7284417280836891773430000000,1,2],[7284417280836891773430000000,1,3],[7284417280836891773430000000,1,4],[7284417280836891773430000000,1,5],[7284417280836891773430000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,12,[]⟩,⟨1,11,[]⟩,⟨3,6,[]⟩,⟨5,13,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,2,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,3,11,63],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10899
