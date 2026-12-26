module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00022
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,1,1,19],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028910485033,[],[[5791359980240000,7,1,2],[210799147654700000,4,2,3],[36564362627150000,7,3,4],[21128098907190000000,1,5],[1548444786168000000000,5,4,5],[48184141720000000,1,0],[48184141720000000,1,1],[48184141720000000,1,2],[48184141720000000,1,3],[48184141720000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,4,[]⟩,⟨2,8,[]⟩,⟨3,4,[]⟩,⟨4,17,[]⟩,⟨5,6,[]⟩,⟨6,6,[]⟩,⟨7,2,[]⟩,⟨9,6,[]⟩,⟨11,2,[]⟩,⟨13,4,[]⟩,⟨15,1,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,1,1,19],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00022

namespace NOTTKernel.R00023
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,1,1,21],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030218148156,[],[[20925010060640000,7,1,2],[194905086257900000,4,2,3],[29792240656780000,7,3,4],[19540872206050000000,1,5],[1030173203100000000000,5,4,5],[50363580260000000,1,0],[50363580260000000,1,1],[50363580260000000,1,2],[50363580260000000,1,3],[50363580260000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,6,[]⟩,⟨2,31,[]⟩,⟨3,10,[]⟩,⟨4,2,[]⟩,⟨5,0,[]⟩,⟨6,6,[]⟩,⟨7,2,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,1,1,21],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00023

namespace NOTTKernel.R00024
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,1,1,23],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024911431745,[],[[19928449858430000,7,1,2],[212983786219900000,4,2,3],[29386585759790000,7,3,4],[21339897674900000000,1,5],[808820713779000000000,5,4,5],[41519052910000000,1,0],[41519052910000000,1,1],[41519052910000000,1,2],[41519052910000000,1,3],[41519052910000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,6,[]⟩,⟨2,36,[]⟩,⟨3,10,[]⟩,⟨4,9,[]⟩,⟨5,4,[]⟩,⟨6,8,[]⟩,⟨7,2,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,1,1,23],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00024

namespace NOTTKernel.R00025
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,1,1,25],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026045141046,[],[[16131496494240000,7,1,2],[212847803811400000,4,2,3],[31291861562310000,7,3,4],[21328188949550000000,1,5],[1000708118117000000000,5,4,5],[43408568410000000,1,0],[43408568410000000,1,1],[43408568410000000,1,2],[43408568410000000,1,3],[43408568410000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,4,[]⟩,⟨2,23,[]⟩,⟨3,6,[]⟩,⟨4,11,[]⟩,⟨5,4,[]⟩,⟨6,8,[]⟩,⟨7,2,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨57,0,[]⟩,⟨59,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,1,1,25],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00025

namespace NOTTKernel.R00026
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,1,1,27],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022323286331,[],[[2152237770100000,7,0,1],[17684465326790000,7,1,2],[215153238386800000,4,2,3],[29323986532210000,7,3,4],[18862877774600000000,1,5],[1049831423483000000000,5,4,5],[37205477220000000,1,0],[37205477220000000,1,1],[37205477220000000,1,2],[37205477220000000,1,3],[37205477220000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,23,[]⟩,⟨3,6,[]⟩,⟨4,8,[]⟩,⟨5,0,[]⟩,⟨6,6,[]⟩,⟨7,2,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,1,1,27],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00026

namespace NOTTKernel.R00027
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,1,1,29],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024998913468,[],[[17034428548950000,7,1,2],[206493624997500000,4,2,3],[31158104475650000,7,3,4],[20691027355530000000,1,5],[1050874197590000000000,5,4,5],[41664855780000000,1,0],[41664855780000000,1,1],[41664855780000000,1,2],[41664855780000000,1,3],[41664855780000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,4,[]⟩,⟨2,23,[]⟩,⟨3,6,[]⟩,⟨4,8,[]⟩,⟨5,4,[]⟩,⟨6,6,[]⟩,⟨7,2,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,1,1,29],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00027
