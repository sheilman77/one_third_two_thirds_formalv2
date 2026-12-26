import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017265518227,[],[[190523390918200000,4,4,5],[40035262931680000,7,5,6],[997522818333000000000,5,6,8],[4385675224150000,32,7,20000,171607,9245,3],[15030017374175000000,32,8,200,1849,9245,3],[19183909140000000,1,0],[19183909140000000,1,1],[19183909140000000,1,2],[19183909140000000,1,3],[19183909140000000,1,4],[19183909140000000,1,5],[19183909140000000,1,6],[19183909140000000,1,7],[19183909140000000,1,8]]⟩
def wire : List Int := (([9,7,-26578203147126,25,0,0,0,3110982497542,0,0,1,1,0,3109064106628,0,1,0,1918390914,2,1,0,3109064106628,0,1,0,1918390914,3,2,1,3107145715714,0,2,2,3836781828,1,3836781828,5,2,1,3107145715714,0,1,1,3836781828,7,3,1,3243928353389] ++ [0,2,5,-410347913025,3,-410347913025,15,4,1,5373310269564,0,1,7,-8517527664700,23,4,1,1198075024705,0,1,7,8183413314736,31,5,1,3327456940880,0,2,23,-10646909580875,15,10229266643420,47,5,1,2139322005909,0,1,15,16169941318275,63,6,1,93468677225,0,2,47,12275119972104]) ++ ([31,19403929581930,79,5,1,7379872535152,0,1,15,-10032811327940,95,6,1,5334019206468,0,2,79,12275119972104,31,-12039373593528,111,6,1,4145884271497,0,2,79,19403929581930,47,-12039373593528,127,7,1,2100030942813,0,3,111,14320973300788,95,22637917845585,63,-14045935859116,175,6,1,2049690110512,0,1] ++ ([47,537791372382,191,7,1,3836781828,0,2,175,14320973300788,63,627423267779,239,7,1,4056252376100,0,2,175,-14045935859116,111,627423267779,255,8,1,2010399047416,0,3,239,16366826629472,191,-16052498124704,127,717055163176,335,6,1,5369473487736,0,1,79,12062394284496,351,7,1,3323620159052,0,2] ++ [335,14320973300788,95,14072793331912,367,7,1,2135485224081,0,2,335,22637917845585,111,14072793331912,383,8,1,89631895397,0,3,367,16366826629472,351,25871906109240,127,16083192379328,495,8,1,2045853328684,0,2,367,717055163176,239,16083192379328,511,9,1,0,0,3,495,18412679958156,383,806687058573,255,18093591426744])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511],25,511,-26578203147126,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3110982497542,0,19204357145327,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] [⟨1,3109064106628,0,19202438754413,[(0, 1918390914)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩]) (HAppend.hAppend [⟨2,3109064106628,0,19202438754413,[(0, 1918390914)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] (HAppend.hAppend [⟨3,3107145715714,0,19198601972585,[(2, 3836781828),(1, 3836781828)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3107145715714,0,19198601972585,[(1, 3836781828)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3243928353389,0,19608949885610,[(5, -410347913025),(3, -410347913025)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,5373310269564,0,31113577860198,[(7, -8517527664700)],[15,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1198075024705,0,11425536570874,[(7, 8183413314736)],[23,31,63,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,3327456940880,0,22072446151749,[(23, -10646909580875),(15, 10229266643420)],[31,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,2139322005909,0,14943636541923,[(15, 16169941318275)],[47,63,111,127,175,191,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,93468677225,0,2668516569819,[(47, 12275119972104),(31, 19403929581930)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,7379872535152,0,50614782320619,[(15, -10032811327940)],[79,95,111,127,239,255,335,351,367,383,495,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,5334019206468,0,39527797283486,[(79, 12275119972104),(31, -12039373593528)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,4145884271497,0,31210852738689,[(79, 19403929581930),(47, -12039373593528)],[111,127,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,2100030942813,0,16889879437901,[(111, 14320973300788),(95, 22637917845585),(63, -14045935859116)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,2049690110512,0,16362066602828,[(47, 537791372382)],[175,191,239,255,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,3836781828,0,2041093302040,[(175, 14320973300788),(63, 627423267779)],[191,255,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨17,4056252376100,0,34460418056216,[(175, -14045935859116),(111, 627423267779)],[239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,2010399047416,0,18093591426744,[(239, 16366826629472),(191, -16052498124704),(127, 717055163176)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) (HAppend.hAppend [⟨19,5369473487736,0,39811431533630,[(79, 12062394284496)],[335,351,367,383,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,3323620159052,0,26678593167813,[(335, 14320973300788),(95, 14072793331912)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,2135485224081,0,17173513688045,[(335, 22637917845585),(111, 14072793331912)],[367,383,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,89631895397,0,806687058573,[(367, 16366826629472),(351, 25871906109240),(127, 16083192379328)],[383,511]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨23,2045853328684,0,18412679958156,[(367, 717055163176),(239, 16083192379328)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(495, 18412679958156),(383, 806687058573),(255, 18093591426744)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495]⟩
def initial : Sparse.Cells := [(24, 108, 200953297588776),(23, 18, -236604287683812),(22, 45, 41946047430795),(21, 9, -120558591634875),(20, 12, -266956495368801),(19, 3, -100412221786659),(18, 45, -786329233244280),(17, 9, -267247923931473),(16, 12, -76662299752302),(15, 3, -56377772584356),(14, 24, -414299795645529),(13, 6, -172496883376443),(12, 9, -336162333471714),(11, 3, -136599404640147),(10, 9, -68894256480321),(9, 3, -57991146701502),(8, 6, -164152047186711),(7, 3, -56398147718019),(6, 3, -106500970656327),(5, 3, -80948387662227),(4, 1, -26572447974384),(3, 2, -53144895948768),(2, 1, -26576284756212),(1, 1, -26576284756212),(0, 1, -26578203147126)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,22,[]⟩,⟨5,22,[]⟩,⟨7,21,[]⟩,⟨15,11,[]⟩,⟨23,15,[]⟩]
def batchB005 : List Choice := [⟨31,8,[]⟩,⟨47,10,[]⟩,⟨63,5,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,2,[]⟩,⟨191,1,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R10308

namespace NOTTKernel.R10308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10308

namespace NOTTKernel.R10308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10308

namespace NOTTKernel.R10308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10308

namespace NOTTKernel.R10308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10308

namespace NOTTKernel.R10308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10308

namespace NOTTKernel.R10308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R10308

namespace NOTTKernel.R10308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10308
