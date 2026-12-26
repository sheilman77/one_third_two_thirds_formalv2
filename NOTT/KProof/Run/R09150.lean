import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,7,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036199360568,[],[[34243360037950000,7,5,6],[25045249200710000000,1,7],[2500000000000000000000,5,6,7],[1575663996205000,28,4,6,5],[45249200710000000,1,0],[45249200710000000,1,1],[45249200710000000,1,2],[45249200710000000,1,3],[45249200710000000,1,4],[45249200710000000,1,5],[45249200710000000,1,6]]⟩
def wire : List Int := (([8,7,-20321159634080,20,0,0,0,2536199360567,0,0,1,1,0,2531674440496,0,1,0,4524920071,2,1,0,2531674440496,0,1,0,4524920071,3,2,1,2527149520425,0,2,2,9049840142,1,9049840142,5,2,1,2527149520425,0,1,1,9049840142,7,3,1,5873743314098] ++ [0,2,5,-10039781381019,3,-10039781381019,11,3,1,2522624600354,0,1,3,13574760213,15,4,1,5869218394027,0,2,11,-13386375174692,7,18099680284,21,3,1,946960604149,0,1,5,4740566748828,23,4,1,4293554397822,0,2,21,-13386375174692,7,6320755665104,31,5,1,4289029477751,0,2]) ++ ([23,22624600355,15,7900944581380,47,5,1,1589238756418,0,1,15,21399898188045,63,6,1,9049840142,0,2,47,9481133497656,31,25679877825654,71,4,1,5869218394027,0,1,7,18099680284,79,5,1,5864693473956,0,2,71,22624600355,15,22624600355,87,5,1,4289029477751,0,2,71,7900944581380] ++ [23,22624600355,95,6,1,4284504557680,0,3,87,27149520426,79,9481133497656,31,27149520426,111,6,1,1584713836347,0,2,79,25679877825654,47,27149520426,127,7,1,4524920071,0,3,111,11061322413932,95,29959857463263,63,31674440497,255,8,1,0,0,1,127,36199360568]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,255],20,255,-20321159634080,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2536199360567,0,17138142561423,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,255]⟩] [⟨1,2531674440496,0,17133617641352,[(0, 4524920071)],[1,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,2531674440496,0,17585154912429,[(0, 4524920071)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,255]⟩] [⟨3,2527149520425,0,17576105072287,[(2, 9049840142),(1, 9049840142)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2527149520425,0,17124567801210,[(1, 9049840142)],[5,7,15,21,23,31,47,63,71,79,87,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5873743314098,0,30967005167050,[(5, -10039781381019),(3, -10039781381019)],[7,15,23,31,47,63,71,79,87,95,111,127,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2522624600354,0,17562530312074,[(3, 13574760213)],[11,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5869218394027,0,30948905486766,[(11, -13386375174692),(7, 18099680284)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,946960604149,0,12384001052382,[(5, 4740566748828)],[21,23,31,63,87,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,4293554397822,0,25770376227074,[(21, -13386375174692),(7, 6320755665104)],[23,31,63,87,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4289029477751,0,25747751626719,[(23, 22624600355),(15, 7900944581380)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1589238756418,0,9549007298721,[(15, 21399898188045)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,9049840142,0,67873801065,[(47, 9481133497656),(31, 25679877825654)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5869218394027,0,36800024200509,[(7, 18099680284)],[71,79,87,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,5864693473956,0,36777399600154,[(71, 22624600355),(15, 22624600355)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4289029477751,0,30023206344257,[(71, 7900944581380),(23, 22624600355)],[87,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,4284504557680,0,29996056823831,[(87, 27149520426),(79, 9481133497656),(31, 27149520426)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1584713836347,0,11097521774500,[(79, 25679877825654),(47, 27149520426)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,4524920071,0,36199360568,[(111, 11061322413932),(95, 29959857463263),(63, 31674440497)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨19,0,0,0,[(127, 36199360568)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127]⟩
def initial : Sparse.Cells := [(19, 51, 216696432556639),(18, 51, 214850265167671),(17, 13, -94929682374375),(16, 24, -560886179621978),(15, 7, -168227692647323),(14, 8, -249155373221464),(13, 3, -90987799723806),(12, 14, 7388914497638),(11, 5, -51349079360273),(10, 9, -219786574061255),(9, 4, -101033225069077),(8, 1, -15567018125039),(7, 5, -158348570300498),(6, 2, -40588020227308),(5, 3, -91042098764658),(4, 1, -20307584873867),(3, 2, -40615169747734),(2, 1, -20316634714009),(1, 1, -20316634714009),(0, 1, -20321159634080)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09150

namespace NOTTKernel.R09150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09150

namespace NOTTKernel.R09150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09150

namespace NOTTKernel.R09150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09150

namespace NOTTKernel.R09150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09150

namespace NOTTKernel.R09150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09150

namespace NOTTKernel.R09150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,7,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09150
