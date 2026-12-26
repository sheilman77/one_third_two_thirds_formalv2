import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10376
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,15,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062601361488,[],[[31117104034850000,7,6,7],[1996456107596000000000,5,7,8],[1888289596515000,28,5,7,3],[15017719462020000000,32,8,200,1849,9245,3],[69557068320000000,1,0],[69557068320000000,1,1],[69557068320000000,1,2],[69557068320000000,1,3],[69557068320000000,1,4],[69557068320000000,1,5],[69557068320000000,1,6],[69557068320000000,1,7],[69557068320000000,1,8]]⟩
def wire : List Int := (([9,7,-24552481650076,20,0,0,0,3066145253891,0,0,1,1,0,3059189547059,0,1,0,6955706832,2,1,0,3059189547059,0,1,0,6955706832,3,2,1,3052233840227,0,2,2,13911413664,1,13911413664,5,2,1,3052233840227,0,1,1,13911413664,7,3,1,3045278133395] ++ [0,2,5,20867120496,3,20867120496,15,4,1,5808194154946,0,1,7,-11051664086204,23,4,1,3038322426563,0,1,7,27822827328,31,5,1,5801238448114,0,2,23,-13814580107755,15,34778534160,47,5,1,3912948851599,0,1,15,9476226516735,63,6,1,3905993144767,0,2,47,41734240992]) ++ ([31,11371471820082,95,6,1,1909156717011,0,1,31,23352490386618,127,7,1,13911413664,0,2,95,13266717123429,63,27244572117721,143,5,1,6808326232922,0,1,15,-5000660389880,159,6,1,6801370526090,0,2,143,41734240992,31,-6000792467856,175,6,1,4913080929575,0,2,143,11371471820082,47,-6000792467856] ++ [191,7,1,4906125222743,0,3,175,48689947824,159,13266717123429,63,-7000924545832,223,7,1,2909288794987,0,2,159,27244572117721,95,-7000924545832,255,8,1,1014043491640,0,3,223,15161962426776,191,31136653848824,127,-8001056623808,511,9,1,0,0,1,255,9126391424760]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,511],20,511,-24552481650076,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3066145253891,0,23999519271564,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,511]⟩] [⟨1,3059189547059,0,23992563564732,[(0, 6955706832)],[1,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,3059189547059,0,23992563564732,[(0, 6955706832)],[2,3,7,15,23,31,47,63,95,127,143,159,175,191,223,255,511]⟩] [⟨3,3052233840227,0,23978652151068,[(2, 13911413664),(1, 13911413664)],[3,7,15,23,31,47,63,95,127,143,159,175,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3052233840227,0,23978652151068,[(1, 13911413664)],[5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3045278133395,0,23957785030572,[(5, 20867120496),(3, 20867120496)],[7,15,23,31,47,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5808194154946,0,37779320845159,[(7, -11051664086204)],[15,31,47,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,3038322426563,0,23929962203244,[(7, 27822827328)],[23,31,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,5801238448114,0,37744542310999,[(23, -13814580107755),(15, 34778534160)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,3912948851599,0,28411641159665,[(15, 9476226516735)],[47,63,127,175,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,3905993144767,0,28369906918673,[(47, 41734240992),(31, 11371471820082)],[63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,1909156717011,0,14392051924381,[(31, 23352490386618)],[95,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,13911413664,0,1125334800952,[(95, 13266717123429),(63, 27244572117721)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,6808326232922,0,51574660210249,[(15, -5000660389880)],[143,159,175,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,6801370526090,0,51532925969257,[(143, 41734240992),(31, -6000792467856)],[159,191,223,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4913080929575,0,40311735221408,[(143, 11371471820082),(47, -6000792467856)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,4906125222743,0,40263045273584,[(175, 48689947824),(159, 13266717123429),(63, -7000924545832)],[191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2909288794987,0,24288353851536,[(159, 27244572117721),(95, -7000924545832)],[223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,1014043491640,0,9126391424760,[(223, 15161962426776),(191, 31136653848824),(127, -8001056623808)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨19,0,0,0,[(255, 9126391424760)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255]⟩
def initial : Sparse.Cells := [(19, 54, 364794839152932),(18, 54, -128030297784108),(17, 15, -257209049539293),(16, 24, -737575574584857),(15, 6, -183835732534485),(14, 9, -379044180691581),(13, 3, -121689215655504),(12, 15, 12061046923746),(11, 6, -81360470632209),(10, 9, -231379934244108),(9, 3, -78258554935659),(8, 6, -221475412951917),(7, 3, -73448773745268),(6, 3, -106687234485864),(5, 3, -73532242227252),(4, 1, -24531614529580),(3, 2, -49063229059160),(2, 1, -24545525943244),(1, 1, -24545525943244),(0, 1, -24552481650076)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10376

namespace NOTTKernel.R10376
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10376

namespace NOTTKernel.R10376
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10376

namespace NOTTKernel.R10376
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10376

namespace NOTTKernel.R10376
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10376

namespace NOTTKernel.R10376
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10376

namespace NOTTKernel.R10376
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,15,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10376
