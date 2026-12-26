import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06106
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,13,191],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[1244200409330000,7,2,3],[883682258649000000000,5,1,4],[43140769352500000,4,6,7],[40803953894210000,7,6,7],[2240047308736000000000,5,7,8],[2240047308736000000,27,9418],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,6,-20106338669314,27,0,0,0,3214638658291,-13440283852416,0,1,1,0,3235462249364,-13440283852416,1,0,-20823591073,2,1,1,1437173130892,0,1,0,1777465527399,3,2,1,1457996721965,0,2,2,-41647182146,1,3554931054798,5,2,1,3070016597157,-13440283852416,1,1,330891304414,7,3,1,1292551069758] ++ ([0,2,5,5332396582197,3,496336956621,9,2,1,3349781280196,-13440283852416,1,1,-228638061664,11,3,1,1572315752797,0,2,9,5332396582197,3,-342957092496,13,3,1,6469971690855,-13440283852416,2,9,-9360571231977,5,-10199865281094,15,4,1,4692506163456,0,3,13,7109862109596,11,-12480761642636,7,-13599820374792,23,4] ++ [1,2166132318306,0,1,7,-3494324994192,31,5,1,5597493892093,0,2,23,-17156807868935,15,-4524938643185,39,4,1,1282450059657,0,1,7,40404040404,47,5,1,4682405153355,0,2,39,-16999775468490,15,50505050505,55,5,1,2156031308205,0,2,39,-4367906242740,23,50505050505,63,6,1,5587392881992])) ++ ([0,3,55,-20588169442722,47,-5429926371822,31,60606060606,95,6,1,30001044917,0,1,31,33404957083056,127,7,1,19900034816,0,2,95,70707070707,63,38972449930232,141,4,1,6460172666140,-13440283852416,1,13,39196098860,143,5,1,4682707138741,0,2,141,8887327636995,15,48995123575,159,6,1,5587694867378] ++ ([0,2,143,-5429926371822,31,58794148290,175,6,1,4672606128640,0,2,143,60606060606,47,58794148290,191,7,1,5577593857277,0,3,175,-6334914100459,159,70707070707,63,68593173005,223,7,1,20202020202,0,2,159,38972449930232,95,68593173005,255,8,1,10101010101,0,3,223,80808080808,191,44539942777408] ++ [127,78392197720,447,8,1,5567492847176,0,1,191,80808080808,511,9,1,0,0,2,447,50107435624584,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,447,511],27,511,-20106338669314,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3214638658291,-13440283852416,15225987881139,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,3235462249364,-13440283852416,17045100590684,[(0, -20823591073)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,447,511]⟩] [⟨2,1437173130892,0,13448522353740,[(0, 1777465527399)],[2,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩])) (HAppend.hAppend [⟨3,1457996721965,0,13490169535886,[(2, -41647182146),(1, 3554931054798)],[3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3070016597157,-13440283852416,18326229161462,[(1, 330891304414)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1292551069758,0,12993832579265,[(5, 5332396582197),(3, 496336956621)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3349781280196,-13440283852416,21971661738768,[(1, -228638061664)],[9,11,13,15,31,47,63,95,127,141,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1572315752797,0,16639265156571,[(9, 5332396582197),(3, -342957092496)],[11,15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,6469971690855,-13440283852416,36229888908803,[(9, -9360571231977),(5, -10199865281094)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4692506163456,0,29120026799207,[(13, 7109862109596),(11, -12480761642636),(7, -13599820374792)],[15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2166132318306,0,16488157573457,[(7, -3494324994192)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,5597493892093,0,33644965442392,[(23, -17156807868935),(15, -4524938643185)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1282450059657,0,14185675533399,[(7, 40404040404)],[39,47,55,63,127,175,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4682405153355,0,33711824847039,[(39, -16999775468490),(15, 50505050505)],[47,63,127,175,191,255,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2156031308205,0,18553581776139,[(39, -4367906242740),(23, 50505050505)],[55,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5587392881992,0,39141751218861,[(55, -20588169442722),(47, -5429926371822),(31, 60606060606)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,30001044917,0,240008359336,[(31, 33404957083056)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,19900034816,0,169301288629,[(95, 70707070707),(63, 38972449930232)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨18,6460172666140,-13440283852416,42601568367122,[(13, 39196098860)],[141,143,159,175,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,4682707138741,0,33714240730127,[(141, 8887327636995),(15, 48995123575)],[143,159,175,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,5587694867378,0,39144167101949,[(143, -5429926371822),(31, 58794148290)],[159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,4672606128640,0,38295937767858,[(143, 60606060606),(47, 58794148290)],[175,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,5577593857277,0,44630851868317,[(175, -6334914100459),(159, 70707070707),(63, 68593173005)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,20202020202,0,171717171717,[(159, 38972449930232),(95, 68593173005)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,10101010101,0,90909090909,[(223, 80808080808),(191, 44539942777408),(127, 78392197720)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨25,5567492847176,0,50107435624584,[(191, 80808080808)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 50107435624584),(255, 90909090909)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,447]⟩
def initial : Sparse.Cells := [(26, 211, 2084895671112307),(25, 70, -2389752391737683),(24, 141, 954309387310941),(23, 32, 129975101277037),(22, 70, -2395408957394243),(21, 21, -584703831101671),(20, 21, -687287989280594),(19, 10, -264268050399652),(18, 2, -86514683298207),(17, 39, 96304094712651),(16, 11, -1912882880296),(15, 28, -993789398231326),(14, 6, -120141870418437),(13, 11, -321688576939269),(12, 3, -48292739868972),(11, 11, -369367410793912),(10, 3, -58896926972760),(9, 8, -222800551068867),(8, 2, -86593075495927),(7, 3, -50652069454496),(6, 1, -33796084174467),(5, 3, -48413951990184),(4, 1, -33236554808389),(3, 2, -34942751529650),(2, 1, -18328873141915),(1, 1, -33567446112803),(0, 1, -33546622521730)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,6,[]⟩,⟨3,4,[]⟩,⟨5,10,[]⟩,⟨7,3,[]⟩,⟨9,3,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06106

namespace NOTTKernel.R06106
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06106

namespace NOTTKernel.R06106
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06106

namespace NOTTKernel.R06106
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06106

namespace NOTTKernel.R06106
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06106

namespace NOTTKernel.R06106
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06106

namespace NOTTKernel.R06106
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,13,191],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06106
