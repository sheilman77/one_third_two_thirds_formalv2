import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001508737176,[],[[433620075091500000,0,3,4],[520716695974500000,0,4,5],[4568208814870000000,1,7],[1885921470000000,1,0],[1885921470000000,1,1],[1885921470000000,1,2],[1885921470000000,1,3],[1885921470000000,1,4],[1885921470000000,1,5],[1885921470000000,1,6]]⟩
def wire : List Int := (([8,7,-7467541243123,20,0,0,0,458141026516,0,0,1,1,0,457952434369,0,1,0,188592147,2,1,0,457952434369,0,1,0,188592147,3,2,1,457763842222,0,2,2,377184294,1,377184294,5,2,1,457763842222,0,1,1,377184294,7,3,1,457575250075] ++ [0,2,5,565776441,3,565776441,11,3,1,457575250075,0,1,3,565776441,15,4,1,457386657928,0,2,11,754368588,7,754368588,21,3,1,457575250075,0,1,5,4336766527356,23,4,1,457386657928,0,2,21,754368588,7,4336955119503,31,5,1,457198065781,0,2]) ++ ([23,942960735,15,942960735,37,3,1,457575250075,0,1,5,5207732736186,39,4,1,457386657928,0,2,37,754368588,7,5207921328333,47,5,1,457198065781,0,2,39,942960735,15,5208109920480,53,4,1,457386657928,0,2,37,4336955119503,21,754368588,55,5,1,457198065781,0,3] ++ [53,942960735,39,4337143711650,23,942960735,63,6,1,457009473634,0,3,55,1131552882,47,1131552882,31,1131552882,95,6,1,457009473634,0,1,31,1131552882,127,7,1,456820881487,0,2,95,1320145029,63,1320145029,255,8,1,0,0,1,127,3654567051896]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,255],20,255,-7467541243123,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,458141026516,0,3659847632012,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,255]⟩] [⟨1,457952434369,0,3659659039865,[(0, 188592147)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,255]⟩]) (HAppend.hAppend [⟨2,457952434369,0,3659659039865,[(0, 188592147)],[2,3,7,11,15,23,31,39,47,55,63,95,127,255]⟩] [⟨3,457763842222,0,3659281855571,[(2, 377184294),(1, 377184294)],[3,7,11,15,23,31,39,47,55,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,457763842222,0,3659281855571,[(1, 377184294)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,457575250075,0,3658716079130,[(5, 565776441),(3, 565776441)],[7,15,23,31,39,47,55,63,95,127,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,457575250075,0,3658716079130,[(3, 565776441)],[11,15,31,47,63,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,457386657928,0,3657961710542,[(11, 754368588),(7, 754368588)],[15,31,47,63,95,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,457575250075,0,3658716079130,[(5, 4336766527356)],[21,23,31,53,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,457386657928,0,3657961710542,[(21, 754368588),(7, 4336955119503)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,457198065781,0,3657018749807,[(23, 942960735),(15, 942960735)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,457575250075,0,3658716079130,[(5, 5207732736186)],[37,39,47,53,55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,457386657928,0,3657961710542,[(37, 754368588),(7, 5207921328333)],[39,47,55,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,457198065781,0,3657018749807,[(39, 942960735),(15, 5208109920480)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,457386657928,0,3657961710542,[(37, 4336955119503),(21, 754368588)],[53,55,63,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,457198065781,0,3657018749807,[(53, 942960735),(39, 4337143711650),(23, 942960735)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,457009473634,0,3655887196925,[(55, 1131552882),(47, 1131552882),(31, 1131552882)],[63,127,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,457009473634,0,3655887196925,[(31, 1131552882)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,456820881487,0,3654567051896,[(95, 1320145029),(63, 1320145029)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨19,0,0,0,[(127, 3654567051896)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127]⟩
def initial : Sparse.Cells := [(19, 37, 10067287341793),(18, 37, -125151693578359),(17, 9, -49827424268664),(16, 28, -75373114675768),(15, 10, -5249281301305),(14, 2, -1051742181731),(13, 9, -20317908610557),(12, 4, -9033953447632),(11, 1, -2259242730496),(10, 9, -49837608244602),(9, 4, -12517818282952),(8, 1, -3130208939326),(7, 5, -37328276608265),(6, 2, -14932819380482),(5, 3, -22399229070723),(4, 1, -7466975466682),(3, 2, -14933950933364),(2, 1, -7467352650976),(1, 1, -7467352650976),(0, 1, -7467541243123)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,47,[]⟩,⟨5,24,[]⟩,⟨7,15,[]⟩]
def batchB003 : List Choice := [⟨11,23,[]⟩,⟨15,8,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R08428

namespace NOTTKernel.R08428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08428

namespace NOTTKernel.R08428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08428

namespace NOTTKernel.R08428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08428

namespace NOTTKernel.R08428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08428

namespace NOTTKernel.R08428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08428

namespace NOTTKernel.R08428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R08428

namespace NOTTKernel.R08428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08428
