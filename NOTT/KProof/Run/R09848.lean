import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09848
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,15,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008537871344,[],[[322533560359600000,0,1,2],[227658967530500000,4,1,2],[1054630167085000000000,5,2,3],[178740957903700000,4,5,6],[10556974010030000000,1,7],[601404807892000000000,5,6,7],[10672339180000000,1,0],[10672339180000000,1,1],[10672339180000000,1,2],[10672339180000000,1,3],[10672339180000000,1,4],[10672339180000000,1,5],[10672339180000000,1,6]]⟩
def wire : List Int := (([8,7,-9417175480907,19,0,0,0,1228903766788,0,0,1,1,0,2448202428318,0,1,0,-1219298661530,2,1,0,-1214488870797,0,1,0,2443392637585,3,2,1,4809790733,0,2,2,-2438597323060,1,4886785275170,5,2,1,2448728807173,0,1,1,3224282845886,7,3,1,5336169588] ++ [0,2,5,7330177912755,3,-1579136565,13,3,1,3632415157694,0,1,5,-3551059051563,15,4,1,1920550745355,0,2,13,6847457649356,7,-7660858303068,19,3,1,3742556815,0,1,3,3201701754,23,4,1,4268935670,0,2,19,-2105515420,7,4268935672,31,5,1,1919483511437,0,2]) ++ ([23,-9576072878835,15,5336169590,45,4,1,1713814927386,0,1,13,7674400921232,47,5,1,1950515047,0,2,45,8559322061695,15,9593001151540,63,6,1,883281129,0,2,47,6403403508,31,11511601381848,79,5,1,2373960057337,0,1,15,-2267046559910,95,6,1,2372892823419,0,2,79,6403403508] ++ [31,-2720455871892,111,6,1,455359827029,0,2,79,11511601381848,47,-2720455871892,127,7,1,454292593111,0,3,111,7470637426,95,13430201612156,63,-3173865183874,255,8,1,0,0,1,127,3634340744888]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,255],19,255,-9417175480907,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1228903766788,0,2401895564886,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,255]⟩] [⟨1,2448202428318,0,7283885525531,[(0, -1219298661530)],[1,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,-1214488870797,0,-41497072699,[(0, 2443392637585)],[2,3,7,15,19,23,31,47,63,79,95,111,127,255]⟩] [⟨3,4809790733,0,2397100250361,[(2, -2438597323060),(1, 4886785275170)],[3,7,15,19,23,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2448728807173,0,9729199725749,[(1, 3224282845886)],[5,7,13,15,23,31,45,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5336169588,0,2399021812994,[(5, 7330177912755),(3, -1579136565)],[7,15,23,31,47,63,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,3632415157694,0,16700601947449,[(5, -3551059051563)],[13,15,31,45,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1920550745355,0,10059880116062,[(13, 6847457649356),(7, -7660858303068)],[15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,3742556815,0,2393898548607,[(3, 3201701754)],[19,23,31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,4268935670,0,2396004064027,[(19, -2105515420),(7, 4268935672)],[23,31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1919483511437,0,11972076942862,[(23, -9576072878835),(15, 5336169590)],[31,63,95,127,255]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨11,1713814927386,0,9026201026217,[(13, 7674400921232)],[45,47,63,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1950515047,0,466878964522,[(45, 8559322061695),(15, 9593001151540)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,883281129,0,460475561014,[(47, 6403403508),(31, 11511601381848)],[63,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2373960057337,0,15153412764162,[(15, -2267046559910)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,2372892823419,0,17064542357044,[(79, 6403403508),(31, -2720455871892)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,455359827029,0,3641811382314,[(79, 11511601381848),(47, -2720455871892)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,454292593111,0,3634340744888,[(111, 7470637426),(95, 13430201612156),(63, -3173865183874)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(127, 3634340744888)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,45,47,63,79,95,111,127]⟩
def initial : Sparse.Cells := [(18, 36, 31252349016436),(17, 36, -99583917799532),(16, 9, -17672799427809),(15, 13, -196471222330065),(14, 4, -51413794538177),(13, 14, -15665640162284),(12, 5, 1296868942436),(11, 1, -3288849426882),(10, 9, -120598938558892),(9, 5, -30394310544540),(8, 2, -15155665630141),(7, 4, -42345608298537),(6, 1, -10963250348114),(5, 3, -15247240690575),(4, 1, -7412191296551),(3, 2, -15162069033649),(2, 1, -6973782843322),(1, 1, -10636474142437),(0, 1, -9417175480907)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,67,[]⟩,⟨5,5,[]⟩,⟨7,8,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB005 : List Choice := [⟨19,18,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨45,0,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R09848

namespace NOTTKernel.R09848
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09848

namespace NOTTKernel.R09848
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09848

namespace NOTTKernel.R09848
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09848

namespace NOTTKernel.R09848
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09848

namespace NOTTKernel.R09848
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09848

namespace NOTTKernel.R09848
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R09848

namespace NOTTKernel.R09848
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,15,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09848
