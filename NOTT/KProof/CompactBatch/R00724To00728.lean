module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00724
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,15,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019225333183,[],[[50000000000000000,7,2,3],[2196594100853000000000,5,3,5],[140170294957350000000,25,6,20,157],[27464761690000000,1,0],[27464761690000000,1,1],[27464761690000000,1,2],[27464761690000000,1,3],[27464761690000000,1,4],[27464761690000000,1,5],[27464761690000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,16,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,54,[]⟩,⟨7,13,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,15,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00724

namespace NOTTKernel.R00725
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,19],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004333957908,[],[[395481628599800000,0,2,3],[549280039721900000,0,3,4],[5531056431010000000,1,5],[7223263180000000,1,0],[7223263180000000,1,1],[7223263180000000,1,2],[7223263180000000,1,3],[7223263180000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,26,[]⟩,⟨2,16,[]⟩,⟨3,10,[]⟩,⟨5,13,[9]⟩,⟨7,4,[]⟩,⟨9,4,[]⟩,⟨11,2,[]⟩,⟨13,3,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,19],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00725

namespace NOTTKernel.R00726
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,23],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002876254085,[],[[166674875074300000,0,1,2],[379315570339100000,0,2,3],[421862273021700000,0,3,4],[3219521913290000000,1,5],[4793756810000000,1,0],[4793756810000000,1,1],[4793756810000000,1,2],[4793756810000000,1,3],[4793756810000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,26,[]⟩,⟨2,25,[]⟩,⟨3,10,[]⟩,⟨5,10,[]⟩,⟨7,4,[]⟩,⟨9,4,[]⟩,⟨11,2,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,23],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00726

namespace NOTTKernel.R00727
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,27],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002960892468,[],[[183602685794200000,0,1,2],[450153041690700000,0,2,3],[338816155109700000,0,3,4],[2747746561320000000,1,5],[4934820780000000,1,0],[4934820780000000,1,1],[4934820780000000,1,2],[4934820780000000,1,3],[4934820780000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,28,[]⟩,⟨2,25,[]⟩,⟨3,12,[]⟩,⟨5,10,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,27],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00727

namespace NOTTKernel.R00728
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,31],4)
def packet : Insertion.Rows.Replay.Packet := ⟨360000000000,3600751014510480,[1,1,1,2,1,3,1,3,2,8,2,5,5,18,18],[[48389010562476000000,0,1,2],[133972010845092000000,0,2,3],[94278650531724000000,0,3,4],[932340947086800000000,1,5],[18512358874587000000000,11,1],[1251690850800000000,1,0],[1251690850800000000,1,1],[1251690850800000000,1,2],[1251690850800000000,1,3],[1251690850800000000,1,4],[1,33,1,1,18512358874587000000000],[1,34,1,1,721981996108893000000000],[1,33,3,1,18512358874587000000000],[1,34,3,0,9256179437293500000000],[1,33,5,1,18512358874587000000000],[1,34,5,0,18512358874587000000000],[1,33,7,1,37024717749174000000000],[1,34,7,0,12341572583058000000000],[1,33,9,1,18512358874587000000000],[1,34,9,0,18512358874587000000000],[1,33,11,1,37024717749174000000000],[1,34,11,0,12341572583058000000000],[1,33,13,1,37024717749174000000000],[1,34,13,0,18512358874587000000000],[1,33,15,1,111074153247522000000000],[1,34,15,0,13884269155940250000000],[1,33,19,1,18512358874587000000000],[1,34,19,0,9256179437293500000000],[1,33,23,1,55537076623761000000000],[1,34,23,0,11107415324752200000000],[1,33,27,1,55537076623761000000000],[1,34,27,0,11107415324752200000000],[1,33,31,1,222148306495044000000000],[1,34,31,0,12341572583058000000000],[1,33,63,1,222148306495044000000000],[1,34,63,0,12341572583058000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨1,57,[36]⟩,⟨2,26,[]⟩,⟨3,11,[]⟩,⟨5,10,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨19,1,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,31],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00728
