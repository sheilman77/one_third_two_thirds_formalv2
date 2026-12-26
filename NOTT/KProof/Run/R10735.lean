import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,31,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10061321328478,[],[[10526980651410000,7,6,7],[1315809419542000000000,5,7,8],[3947301934859000,28,5,7,3],[18420952902290000000,32,8,200,1849,9245,3],[68134809420000000,1,0],[68134809420000000,1,1],[68134809420000000,1,2],[68134809420000000,1,3],[68134809420000000,1,4],[68134809420000000,1,5],[68134809420000000,1,6],[68134809420000000,1,7],[68134809420000000,1,8]]⟩
def wire : List Int := (([9,7,-28713150994806,19,0,0,0,3745511908935,0,0,1,1,0,3738698427993,0,1,0,6813480942,2,1,0,3738698427993,0,1,0,6813480942,3,2,1,3731884947051,0,2,2,13626961884,1,13626961884,5,2,1,3731884947051,0,1,1,13626961884,7,3,1,3725071466109] ++ [0,2,5,20440442826,3,20440442826,15,4,1,3718257985167,0,1,7,27253923768,31,5,1,5288902027858,0,1,15,-7853220213455,63,6,1,1334786612057,0,1,31,23724692494806,95,6,1,3967742377685,0,1,31,7926957901038,127,7,1,13626961884,0,2,95,27678807910607,63,9248117551211]) ++ ([159,6,1,7650469707832,0,1,31,-14169406079844,191,7,1,3696354292031,0,2,159,27678807910607,63,-16530973759818,223,7,1,6329310057659,0,2,159,9248117551211,95,-16530973759818,255,8,1,2375194641858,0,3,223,31632923326408,191,10569277201384,127,-18892541439792,415,7,1,5275275065974,0,1,159,16626362493006] ++ [447,8,1,1321159650173,0,2,415,31632923326408,191,19001557134864,479,8,1,3954115415801,0,2,415,10569277201384,223,19001557134864,511,9,1,0,0,3,479,35587038742209,447,11890436851557,255,21376751776722]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,415,447,479,511],19,511,-28713150994806,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3745511908935,0,27671934978912,[],[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,415,447,479,511]⟩] [⟨1,3738698427993,0,27665121497970,[(0, 6813480942)],[1,3,5,7,15,31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,3738698427993,0,27665121497970,[(0, 6813480942)],[2,3,7,15,31,63,95,127,159,191,223,255,415,447,479,511]⟩] [⟨3,3731884947051,0,27651494536086,[(2, 13626961884),(1, 13626961884)],[3,7,15,31,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3731884947051,0,27651494536086,[(1, 13626961884)],[5,7,15,31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3725071466109,0,27631054093260,[(5, 20440442826),(3, 20440442826)],[7,15,31,63,95,127,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3718257985167,0,27603800169492,[(7, 27253923768)],[15,31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5288902027858,0,35457020382947,[(15, -7853220213455)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,1334786612057,0,11732327888141,[(31, 23724692494806)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨9,3967742377685,0,30163018247537,[(31, 7926957901038)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,13626961884,0,2484210336930,[(95, 27678807910607),(63, 9248117551211)],[127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,7650469707832,0,58570801897028,[(31, -14169406079844)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3696354292031,0,30891993986421,[(159, 27678807910607),(63, -16530973759818)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,6329310057659,0,53009675103130,[(159, 9248117551211),(95, -16530973759818)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2375194641858,0,21376751776722,[(223, 31632923326408),(191, 10569277201384),(127, -18892541439792)],[255,511]⟩] (List.replicate 159 (default : Site))) (HAppend.hAppend [⟨15,5275275065974,0,43523360177965,[(159, 16626362493006)],[415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1321159650173,0,11890436851557,[(415, 31632923326408),(191, 19001557134864)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,3954115415801,0,35587038742209,[(415, 10569277201384),(223, 19001557134864)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(479, 35587038742209),(447, 11890436851557),(255, 21376751776722)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,95,127,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(18, 36, 256169906818344),(17, 9, -215971997098986),(16, 9, -50095783864422),(15, 3, -102123839957037),(14, 18, -289841124543138),(13, 6, -259565331555285),(12, 6, -156880056695793),(11, 3, -152002927436055),(10, 6, -13253690820060),(9, 3, -85713835493409),(8, 3, -38320631712105),(7, 3, -109494709196523),(6, 3, -85935048556158),(5, 3, -86016810327462),(4, 1, -28692710551980),(3, 2, -57385421103960),(2, 1, -28706337513864),(1, 1, -28706337513864),(0, 1, -28713150994806)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10735

namespace NOTTKernel.R10735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10735

namespace NOTTKernel.R10735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10735

namespace NOTTKernel.R10735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10735

namespace NOTTKernel.R10735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10735

namespace NOTTKernel.R10735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10735

namespace NOTTKernel.R10735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,31,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10735
