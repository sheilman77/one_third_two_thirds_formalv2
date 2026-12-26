module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00084
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,8],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1231387179569547466219535,[],[[4287318886927204444446310000,7,2,3],[303677942292500000000000000000000,5,3,4],[178623995892279555555369000,12,1,3],[250000000000000000,24,4,1214711769170000,6827272709332647],[33350820799094932439070000000,1,0],[33350820799094932439070000000,1,1],[33350820799094932439070000000,1,2],[33350820799094932439070000000,1,3],[33350820799094932439070000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨24,0,[]⟩,⟨25,0,[]⟩,⟨26,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,8],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00084

namespace NOTTKernel.R00085
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,9],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1230559438849365860180415,[],[[4343579695282206559922180000,7,2,3],[303677942292500000000000000000000,5,3,4],[172997915056779344007782000,12,1,3],[250000000000000000,24,4,1214711769170000,6827272709332647],[31695339358731720360830000000,1,0],[31695339358731720360830000000,1,1],[31695339358731720360830000000,1,2],[31695339358731720360830000000,1,3],[31695339358731720360830000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,9],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00085

namespace NOTTKernel.R00086
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,10],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1231759694840305775754305,[],[[6073558845850000000000000000,7,2,3],[24294235383400000000000000000,5,3,4],[499980000000000000,24,4,1214711769170000,6827272709332647],[34095851340611551508610000000,1,0],[34095851340611551508610000000,1,1],[34095851340611551508610000000,1,2],[34095851340611551508610000000,1,3],[34095851340611551508610000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,5,[]⟩,⟨1,6,[]⟩,⟨2,0,[]⟩,⟨3,2,[]⟩,⟨5,4,[]⟩,⟨7,1,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨26,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,10],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00086

namespace NOTTKernel.R00087
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,11],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1231460894799666122839510,[],[[6073558845850000000000000000,7,2,3],[14717212689744335977172000000000,5,3,4],[487884193548400000,24,4,1214711769170000,6827272709332647],[33498251259332245679020000000,1,0],[33498251259332245679020000000,1,1],[33498251259332245679020000000,1,2],[33498251259332245679020000000,1,3],[33498251259332245679020000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,5,[]⟩,⟨1,6,[]⟩,⟨2,0,[]⟩,⟨3,2,[]⟩,⟨5,4,[]⟩,⟨7,1,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,11],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00087

namespace NOTTKernel.R00088
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,13],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1228728509688618576116575,[],[[4547226752113509935237500000,7,2,3],[227361337605675496761875000000000,5,3,4],[152633209373649006476250000,12,1,3],[312826924562500000,24,4,1214711769170000,6827272709332647],[28033481037237152233150000000,1,0],[28033481037237152233150000000,1,1],[28033481037237152233150000000,1,2],[28033481037237152233150000000,1,3],[28033481037237152233150000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,13],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00088

namespace NOTTKernel.R00089
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,15],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1229284524948202044185125,[],[[6073558845850000000000000000,7,2,3],[50633235578195676274361000000000,5,3,4],[458316666666700000,24,4,1214711769170000,6827272709332647],[29145511556404088370250000000,1,0],[29145511556404088370250000000,1,1],[29145511556404088370250000000,1,2],[29145511556404088370250000000,1,3],[29145511556404088370250000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,5,[]⟩,⟨1,4,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,1,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,15],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00089
