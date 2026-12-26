module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06730
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,11,59],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021714729065,[],[[284775485249400000,4,2,3],[35761225737530000,7,3,4],[26449292384210000000,1,6],[934295439485000000000,5,4,6],[31021041520000000,1,0],[31021041520000000,1,1],[31021041520000000,1,2],[31021041520000000,1,3],[31021041520000000,1,4],[31021041520000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,21,[]⟩,⟨2,14,[]⟩,⟨3,13,[]⟩,⟨5,27,[]⟩,⟨7,13,[]⟩,⟨11,6,[]⟩,⟨15,4,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨123,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,11,59],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06730

namespace NOTTKernel.R06731
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,11,63],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019387163684,[],[[287959134378800000,4,2,3],[35602043281060000,7,3,4],[23567337480690000000,1,6],[1206240174849000000000,5,4,6],[27695948120000000,1,0],[27695948120000000,1,1],[27695948120000000,1,2],[27695948120000000,1,3],[27695948120000000,1,4],[27695948120000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,17,[]⟩,⟨2,12,[]⟩,⟨3,11,[]⟩,⟨5,24,[]⟩,⟨7,10,[]⟩,⟨11,6,[]⟩,⟨15,4,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,11,63],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06731
