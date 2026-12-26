module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R01831
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,9],5)
def packet : Insertion.Rows.Replay.Packet := ⟨120000000000,1201690878422400,[1,1,1,2,1,3,1,3,2,8,1,4,3,15],[[342314852444400000,7,2,3],[1017377458803600000000,1,4],[106436894455968000000,22],[3381756844800000000,1,0],[3381756844800000000,1,1],[3381756844800000000,1,2],[3381756844800000000,1,3],[1,33,7,0,1064368944559680000000000],[1,34,7,1,354789648186560000000000],[1,33,13,1,3193106833679040000000000],[1,34,13,0,1596553416839520000000000],[1,33,15,1,2128737889119360000000000],[1,34,15,0,266092236139920000000000],[1,33,29,1,3193106833679040000000000],[1,34,29,0,1064368944559680000000000],[1,33,31,1,5321844722798400000000000],[1,34,31,0,354789648186560000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨5,2,[]⟩,⟨7,3,[]⟩,⟨9,9,[3,4,5,8]⟩,⟨11,3,[2]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨25,11,[1,2,3,4,7,9,10]⟩,⟨27,3,[1,2]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,9],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01831

namespace NOTTKernel.R01832
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,11],5)
def packet : Insertion.Rows.Replay.Packet := ⟨264000000000,2642287527585024,[1,1,1,2,1,3,1,3,2,8,3,11],[[3595426688892720000,7,2,3],[3600001744062240000000,1,4],[192091466222172000000,22],[4575055169520000000,1,0],[4575055169520000000,1,1],[4575055169520000000,1,2],[4575055169520000000,1,3],[1,33,7,0,1920914662221720000000000],[1,34,7,1,640304887407240000000000],[1,33,13,1,5762743986665160000000000],[1,34,13,0,2881371993332580000000000],[1,33,15,1,3841829324443440000000000],[1,34,15,0,480228665555430000000000],[1,33,31,1,3841829324443440000000000],[1,34,31,0,349257211313040000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨5,4,[]⟩,⟨7,3,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,11],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01832

namespace NOTTKernel.R01833
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,13],5)
def packet : Insertion.Rows.Replay.Packet := ⟨120000000000,1202549810422800,[1,1,1,2,1,3,1,3,2,8,2,10],[[792879591668400000000,1,4],[84091650218832000000,22],[28030550072940000000,23],[5099620845600000000,1,0],[5099620845600000000,1,1],[5099620845600000000,1,2],[5099620845600000000,1,3],[1,33,7,0,840916502188320000000000],[1,34,7,1,280305500729440000000000],[1,33,11,0,840916502188200000000000],[1,34,11,1,280305500729400000000000],[1,33,13,1,3643971509482560000000000],[1,34,13,0,1821985754741280000000000],[1,33,15,1,1962138505106040000000000],[1,34,15,0,245267313138255000000000],[1,33,29,1,3643971509482560000000000],[1,34,29,0,1821985754741280000000000],[1,33,31,1,5606110014588600000000000],[1,34,31,0,560611001458860000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨5,2,[]⟩,⟨7,1,[]⟩,⟨9,2,[]⟩,⟨11,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,13],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01833

namespace NOTTKernel.R01834
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,15],5)
def packet : Insertion.Rows.Replay.Packet := ⟨24000000000,240270233040120,[1,1,1,2,1,3,1,3,2,8,8],[[120407280730560000000,1,4],[17100998890123200000,22],[5700332963373600000,23],[540466080240000000,1,0],[540466080240000000,1,1],[540466080240000000,1,2],[540466080240000000,1,3],[1,33,7,0,171009988901232000000000],[1,34,7,1,57003329633744000000000],[1,33,11,0,171009988901208000000000],[1,34,11,1,57003329633736000000000],[1,33,13,1,741043285238640000000000],[1,34,13,0,370521642619320000000000],[1,33,15,1,399023307436200000000000],[1,34,15,0,49877913429525000000000],[1,33,31,1,399023307436200000000000],[1,34,31,0,49877913429525000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨5,2,[]⟩,⟨7,3,[]⟩,⟨9,2,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,15],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01834
