module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03021
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,15,27],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003445644672,[],[[189571585680900000,0,1,2],[763459439931600000,0,2,3],[2948492560500000000,1,5],[1758249577320000000,1,6],[4922349530000000,1,0],[4922349530000000,1,1],[4922349530000000,1,2],[4922349530000000,1,3],[4922349530000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,33,[]⟩,⟨3,16,[]⟩,⟨5,18,[]⟩,⟨7,11,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,6,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,15,27],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03021

namespace NOTTKernel.R03022
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,15,31],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002529440165,[],[[177454574867200000,0,1,2],[776346720284800000,0,2,3],[3457263022420000000,1,5],[1169834434280000000,1,6],[3613485950000000,1,0],[3613485950000000,1,1],[3613485950000000,1,2],[3613485950000000,1,3],[3613485950000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,33,[]⟩,⟨3,18,[]⟩,⟨5,22,[]⟩,⟨7,12,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,6,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,15,31],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03022
