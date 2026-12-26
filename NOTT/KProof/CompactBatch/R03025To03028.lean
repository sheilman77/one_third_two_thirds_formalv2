module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03025
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,19],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004333957908,[],[[395481628599800000,0,2,3],[549280039721900000,0,3,4],[5531056431010000000,1,5],[7223263180000000,1,0],[7223263180000000,1,1],[7223263180000000,1,2],[7223263180000000,1,3],[7223263180000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,16,[]⟩,⟨3,10,[]⟩,⟨5,13,[9]⟩,⟨7,4,[]⟩,⟨9,4,[]⟩,⟨11,2,[]⟩,⟨13,3,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,19],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03025

namespace NOTTKernel.R03026
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,23],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002876254085,[],[[166674875074300000,0,1,2],[379315570339100000,0,2,3],[421862273021700000,0,3,4],[3219521913290000000,1,5],[4793756810000000,1,0],[4793756810000000,1,1],[4793756810000000,1,2],[4793756810000000,1,3],[4793756810000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,25,[]⟩,⟨3,10,[]⟩,⟨5,10,[]⟩,⟨7,4,[]⟩,⟨9,4,[]⟩,⟨11,2,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,23],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03026

namespace NOTTKernel.R03027
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,27],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002960892468,[],[[183602685794200000,0,1,2],[450153041690700000,0,2,3],[338816155109700000,0,3,4],[2747746561320000000,1,5],[4934820780000000,1,0],[4934820780000000,1,1],[4934820780000000,1,2],[4934820780000000,1,3],[4934820780000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,25,[]⟩,⟨3,12,[]⟩,⟨5,10,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,27],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03027

namespace NOTTKernel.R03028
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,31],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002049657024,[],[[171621900999600000,0,1,2],[467449670054600000,0,2,3],[328481468857700000,0,3,4],[3248112103850000000,1,5],[3416095040000000,1,0],[3416095040000000,1,1],[3416095040000000,1,2],[3416095040000000,1,3],[3416095040000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,26,[]⟩,⟨3,11,[]⟩,⟨5,10,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨19,1,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,31],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03028
