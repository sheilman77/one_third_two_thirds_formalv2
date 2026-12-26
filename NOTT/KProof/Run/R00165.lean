import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,0,13],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003615913434,[],[[146185091881600000,0,1,2],[207929730313500000,0,2,3],[372699540044400000,0,3,4],[253494419392100000,0,4,5],[1975148359230000000,1,5],[6026522390000000,1,0],[6026522390000000,1,1],[6026522390000000,1,2],[6026522390000000,1,3],[6026522390000000,1,4]]⟩
def wire : List Int := (([6,3,-4738137425512,24,0,0,0,200528097118,0,0,1,1,1,199925444879,0,1,0,602652239,2,1,1,199925444879,0,1,0,602652239,3,2,1,199322792640,0,2,2,1205304478,1,1205304478,5,2,1,199322792640,0,1,1,1463056223294,7,3,1,198720140401] ++ ([0,2,5,1807956717,3,1807956717,9,2,1,199322792640,0,1,1,2080502607613,11,3,1,198720140401,0,2,9,1807956717,3,2081105259852,13,3,1,198720140401,0,2,9,1463658875533,5,1807956717,15,4,1,198117488162,0,3,13,2410608956,11,2410608956,7,2410608956,16,1] ++ [1,199925444879,0,1,0,3727598052683,17,2,1,199322792640,0,2,16,1205304478,1,3728200704922,18,2,1,199322792640,0,2,16,1205304478,2,3728200704922,19,3,1,198720140401,0,3,18,1807956717,17,1807956717,3,3728803357161,21,3,1,198720140401,0,2,17,1463658875533,5,3728803357161])) ++ ([23,4,1,198117488162,0,3,21,2410608956,19,2410608956,7,3729406009400,25,3,1,198720140401,0,2,17,2081105259852,9,1807956717,27,4,1,198117488162,0,3,25,2410608956,19,2081707912091,11,2410608956,29,4,1,198117488162,0,3,25,1464261527772,21,2410608956,13,2410608956,31,5] ++ ([1,197514835923,0,4,29,3013261195,27,3013261195,23,3013261195,15,3013261195,45,4,1,1205304478,0,1,13,3325003537613,47,5,1,602652239,0,2,45,3013261195,15,3522518373536,61,5,1,602652239,0,2,45,3013261195,29,987574179615,63,6,1,0,0,3,61,3615913434] ++ [47,3615913434,31,1185089015538])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,45,47,61,63],24,63,-4738137425512,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,200528097118,0,1194128799123,[],[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,45,47,61,63]⟩] [⟨1,199925444879,0,1193526146884,[(0, 602652239)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,45,47,61,63]⟩]) (HAppend.hAppend [⟨2,199925444879,0,1193526146884,[(0, 602652239)],[2,3,7,11,15,18,19,23,27,31,47,63]⟩] (HAppend.hAppend [⟨3,199322792640,0,1192320842406,[(2, 1205304478),(1, 1205304478)],[3,7,11,15,19,23,27,31,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,199322792640,0,995408658722,[(1, 1463056223294)],[5,7,13,15,21,23,29,31,45,47,61,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,198720140401,0,1190512885689,[(5, 1807956717),(3, 1807956717)],[7,15,23,31,47,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,199322792640,0,1192320842406,[(1, 2080502607613)],[9,11,13,15,25,27,29,31,45,47,61,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,198720140401,0,1190512885689,[(9, 1807956717),(3, 2081105259852)],[11,15,27,31,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,198720140401,0,993600702005,[(9, 1463658875533),(5, 1807956717)],[13,15,29,31,45,47,61,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,198117488162,0,1188102276733,[(13, 2410608956),(11, 2410608956),(7, 2410608956)],[15,31,47,63]⟩] [⟨10,199925444879,0,1193526146884,[(0, 3727598052683)],[16,17,18,19,21,23,25,27,29,31,61,63]⟩]) (HAppend.hAppend [⟨11,199322792640,0,1192320842406,[(16, 1205304478),(1, 3728200704922)],[17,19,21,23,25,27,29,31,61,63]⟩] (HAppend.hAppend [⟨12,199322792640,0,1192320842406,[(16, 1205304478),(2, 3728200704922)],[18,19,23,27,31,63]⟩] [⟨13,198720140401,0,1190512885689,[(18, 1807956717),(17, 1807956717),(3, 3728803357161)],[19,23,27,31,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,198720140401,0,993600702005,[(17, 1463658875533),(5, 3728803357161)],[21,23,29,31,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,198117488162,0,1188102276733,[(21, 2410608956),(19, 2410608956),(7, 3729406009400)],[23,31,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨16,198720140401,0,1190512885689,[(17, 2081105259852),(9, 1807956717)],[25,27,29,31,61,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨17,198117488162,0,1188102276733,[(25, 2410608956),(19, 2081707912091),(11, 2410608956)],[27,31,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,198117488162,0,991190093049,[(25, 1464261527772),(21, 2410608956),(13, 2410608956)],[29,31,61,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,197514835923,0,1185089015538,[(29, 3013261195),(27, 3013261195),(23, 3013261195),(15, 3013261195)],[31,63]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨20,1205304478,0,6629174629,[(13, 3325003537613)],[45,47,61,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨21,602652239,0,3615913434,[(45, 3013261195),(15, 3522518373536)],[47,63]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨22,602652239,0,3615913434,[(45, 3013261195),(29, 987574179615)],[61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,0,0,0,[(61, 3615913434),(47, 3615913434),(31, 1185089015538)],[63]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,45,47,61]⟩
def initial : Sparse.Cells := [(23, 60, 31097229007146),(22, 10, 10880669491459),(21, 10, 5215991446527),(20, 2, 2183963191837),(19, 40, -32475310821040),(18, 8, 790086340312),(17, 12, -2017799996292),(16, 3, -511681825941),(15, 12, -6213982356872),(14, 3, 1362974421546),(13, 6, -6045156669804),(12, 2, -2018668136702),(11, 2, -2018668136702),(10, 1, -1010539372829),(9, 8, -25154145255988),(8, 2, -4466043883389),(7, 3, -7965672626829),(6, 1, -2657032165660),(5, 3, -12741713617418),(4, 1, -3274478549979),(3, 2, -9472658937590),(2, 1, -4737534773273),(1, 1, -4737534773273),(0, 1, -4738137425512)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,59,[58]⟩]
def batchB001 : List Choice := [⟨2,46,[44,45]⟩,⟨3,21,[19,20]⟩,⟨5,16,[13]⟩,⟨7,6,[4,5]⟩]
def batchB005 : List Choice := [⟨9,12,[]⟩,⟨11,6,[5]⟩,⟨13,4,[]⟩,⟨15,2,[1]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨61,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB005))⟩
end NOTTKernel.R00165

namespace NOTTKernel.R00165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00165

namespace NOTTKernel.R00165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00165

namespace NOTTKernel.R00165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00165

namespace NOTTKernel.R00165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00165

namespace NOTTKernel.R00165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00165

namespace NOTTKernel.R00165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00165

namespace NOTTKernel.R00165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB005))
end NOTTKernel.R00165

namespace NOTTKernel.R00165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,0,13],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00165
