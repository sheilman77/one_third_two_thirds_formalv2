module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10984
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215805362359067660514240,[],[[5753897853962966098141710000,8,2,3],[526315789473700000,24,3,1214711769170000,5941344852818647],[2733982972669151285600000000,1,0],[2733982972669151285600000000,1,1],[2733982972669151285600000000,1,2],[2733982972669151285600000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,2,[1]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10984

namespace NOTTKernel.R10985
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,0,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005928655261,[],[[446064803734300000,0,2,3],[487907341372500000,0,3,4],[819702265940000,8,2,3],[5031361338810000000,1,4],[7635791951000000,4,3,4],[11857310520000000,1,0],[11857310520000000,1,1],[11857310520000000,1,2],[11857310520000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[8]⟩,⟨3,8,[4]⟩,⟨7,6,[1,3,5]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨17,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,0,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10985
