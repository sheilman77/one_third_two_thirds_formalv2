module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00260
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,2],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217066702936089764551660,[],[[89924764735511876613355500000,0,0,1],[1089317467091866088604120000,7,0,1],[976006283965080161456210000,7,3,4],[89677032423600000,24,4,1214711769170000,6827272709332647],[4709867532179529103320000000,1,0],[4709867532179529103320000000,1,1],[4709867532179529103320000000,1,2],[4709867532179529103320000000,1,3],[4709867532179529103320000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,14,[]⟩,⟨1,41,[1,2,3,10,16,19,22,25,29,32,33,36,39]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,10,[1,2,5,8]⟩,⟨7,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨26,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,2],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00260

namespace NOTTKernel.R00261
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215617950120837992532052,[],[[65663450603357242382861800000,0,0,1],[39941494566179167043448600000,0,3,4],[767304045524539654228220000,7,0,1],[520150836984944606816900000,4,3,4],[63167581396600000,24,4,1214711769170000,6827272709332647],[1812361901433042710270000000,1,0],[1812361901433042710270000000,1,1],[1812361901433042710270000000,1,2],[1812361901433042710270000000,1,3],[1812361901433042710270000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,24,[]⟩,⟨1,24,[1]⟩,⟨2,0,[]⟩,⟨3,2,[]⟩,⟨5,6,[]⟩,⟨7,2,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00261
