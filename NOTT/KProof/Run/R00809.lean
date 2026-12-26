import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,13],4)
def packet : Insertion.Rows.Replay.Packet := ⟨120000000000,1200033933716760,[1,1,1,2,1,3,1,3,2,8,1,4,3,15,2,10,5,30],[[25966536266724000000,0,1,2],[54639037454916000000,0,2,3],[2116934808900000000,0,4,5],[421126801021200000000,1,5],[8266697255301000000000,11,1],[56556194400000000,1,0],[56556194400000000,1,1],[56556194400000000,1,2],[56556194400000000,1,3],[56556194400000000,1,4],[1,33,1,1,8266697255301000000000],[1,34,1,1,322401192956739000000000],[1,33,3,1,8266697255301000000000],[1,34,3,0,4133348627650500000000],[1,33,5,1,8266697255301000000000],[1,34,5,0,8266697255301000000000],[1,33,7,1,16533394510602000000000],[1,34,7,0,5511131503534000000000],[1,33,9,1,8266697255301000000000],[1,34,9,0,8266697255301000000000],[1,33,11,1,16533394510602000000000],[1,34,11,0,5511131503534000000000],[1,33,13,1,16533394510602000000000],[1,34,13,0,8266697255301000000000],[1,33,15,1,49600183531806000000000],[1,34,15,0,6200022941475750000000],[1,33,21,1,8266697255301000000000],[1,34,21,0,8266697255301000000000],[1,33,23,1,24800091765903000000000],[1,34,23,0,6200022941475750000000],[1,33,29,1,24800091765903000000000],[1,34,29,0,8266697255301000000000],[1,33,31,1,99200367063612000000000],[1,34,31,0,6613357804240800000000],[1,33,45,1,16533394510602000000000],[1,34,45,0,8266697255301000000000],[1,33,47,1,66133578042408000000000],[1,34,47,0,6613357804240800000000],[1,33,61,1,41333486276505000000000],[1,34,61,0,8266697255301000000000],[1,33,63,1,206667431382525000000000],[1,34,63,0,6888914379417500000000]]⟩
def wire : List Int := (([6,4,-4884313585183,18,0,0,0,351174651661,0,0,1,1,1,351127521499,-2686676607973,1,0,47130162,2,1,1,351127521499,0,1,0,47130162,3,2,1,351080391337,34444571897,2,2,94260324,1,94260324,5,2,1,351080391337,68889143794,1,1,2163972282551,7,3,1,351033261175] ++ [45926095862,2,5,141390486,3,141390486,9,2,1,351080391337,68889143794,1,1,4553347381567,11,3,1,351033261175,45926095862,2,9,141390486,3,4553394511729,13,3,1,351033261175,68889143794,2,9,2164019412713,5,141390486,15,4,1,350986131013,51666857845,3,13,188520648,11,188520648,7,188520648,21,3]) ++ ([1,351033261175,68889143794,1,5,141390486,23,4,1,350986131013,51666857845,2,21,188520648,7,188520648,29,4,1,350986131013,68889143794,2,21,188520648,13,188520648,31,5,1,350939000851,55111315035,3,29,235650810,23,235650810,15,235650810,45,4,1,94260324,68889143794,1,13,1580167237479,47,5] ++ [1,47130162,55111315035,2,45,235650810,15,1931106238330,61,5,1,47130162,68889143794,2,45,235650810,29,1754695004255,63,6,1,0,57407619828,3,61,282780972,47,282780972,31,2105634005106]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63],18,63,-4884313585183,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,351174651661,0,1931860320922,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63]⟩] [⟨1,351127521499,-2686676607973,1931813190760,[(0, 47130162)],[1,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63]⟩]) (HAppend.hAppend [⟨2,351127521499,0,1931813190760,[(0, 47130162)],[2,3,7,11,15,23,31,47,63]⟩] [⟨3,351080391337,34444571897,1931718930436,[(2, 94260324),(1, 94260324)],[3,7,11,15,23,31,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,351080391337,68889143794,1580827059747,[(1, 2163972282551)],[5,7,13,15,21,23,29,31,45,47,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,351033261175,45926095862,1931577539950,[(5, 141390486),(3, 141390486)],[7,15,23,31,47,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,351080391337,68889143794,1931718930436,[(1, 4553347381567)],[9,11,13,15,29,31,45,47,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,351033261175,45926095862,1931577539950,[(9, 141390486),(3, 4553394511729)],[11,15,31,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,351033261175,68889143794,1580685669261,[(9, 2164019412713),(5, 141390486)],[13,15,29,31,45,47,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,350986131013,51666857845,1931389019302,[(13, 188520648),(11, 188520648),(7, 188520648)],[15,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,351033261175,68889143794,1755166305875,[(5, 141390486)],[21,23,29,31,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,350986131013,51666857845,2105869655916,[(21, 188520648),(7, 188520648)],[23,31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,350986131013,68889143794,1754977785227,[(21, 188520648),(13, 188520648)],[29,31,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,350939000851,55111315035,2105634005106,[(29, 235650810),(23, 235650810),(15, 235650810)],[31,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨14,94260324,68889143794,518431782,[(13, 1580167237479)],[45,47,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,47130162,55111315035,282780972,[(45, 235650810),(15, 1931106238330)],[47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨16,47130162,68889143794,282780972,[(45, 235650810),(29, 1754695004255)],[61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,0,57407619828,0,[(61, 282780972),(47, 282780972),(31, 2105634005106)],[63]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,45,47,61]⟩
def initial : Sparse.Cells := [(17, 30, 7421880886241),(16, 5, 4275644402823),(15, 10, 3907624673992),(14, 2, 2411060319821),(13, 15, -32350139981739),(12, 3, -3399972231383),(11, 4, -15000945658418),(10, 1, -2651263638190),(9, 8, -13952756854091),(8, 2, -749274155137),(7, 3, -854554761318),(6, 1, -262029929660),(5, 3, -12350436102820),(4, 1, -2651405028676),(3, 2, -9699455245600),(2, 1, -4884266455021),(1, 1, -7570943062994),(0, 1, -4884313585183)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,82,[29,34,45,51,61,62,63,78]⟩]
def batchB001 : List Choice := [⟨2,33,[19,20,30]⟩,⟨3,17,[5,14]⟩,⟨5,6,[]⟩,⟨7,13,[1,2,10]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,2,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨61,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R00809

namespace NOTTKernel.R00809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00809

namespace NOTTKernel.R00809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00809

namespace NOTTKernel.R00809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00809

namespace NOTTKernel.R00809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00809

namespace NOTTKernel.R00809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00809

namespace NOTTKernel.R00809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R00809

namespace NOTTKernel.R00809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,13],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00809
