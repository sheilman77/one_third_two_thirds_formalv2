import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10069821877928,[],[[50000000000000000,7,5,6],[2176595861648000000000,5,6,7],[141170206917600000000,25,7,20,173],[87277347410000000,1,0],[87277347410000000,1,1],[87277347410000000,1,2],[87277347410000000,1,3],[87277347410000000,1,4],[87277347410000000,1,5],[87277347410000000,1,6],[87277347410000000,1,7]]⟩
def wire : List Int := (([8,1,-23165852011473,20,0,0,0,2893226016280,0,0,1,1,1,2884498281539,0,1,0,8727734741,2,1,1,2884498281539,0,1,0,8727734741,3,2,1,2875770546798,0,2,2,17455469482,1,17455469482,5,2,1,2875770546798,0,1,1,17455469482,7,3,1,2867042812057] ++ [0,2,5,26183204223,3,26183204223,11,3,1,6286388673705,0,1,3,-10231854380721,15,4,1,6277660938964,0,2,11,34910938964,7,-13642472507628,21,3,1,2867042812057,0,1,5,26183204223,23,4,1,2858315077316,0,2,21,34910938964,7,34910938964,31,5,1,6268933204223,0,2]) ++ ([23,-17053090634535,15,43638673705,47,5,1,26183204223,0,1,15,31257388673705,63,6,1,17455469482,0,2,47,52366408446,31,37508866408446,75,4,1,6924469215668,0,1,11,-2552322167852,79,5,1,6915741480927,0,2,75,43638673705,15,-3190402709815,95,6,1,6907013746186,0,2,79,52366408446] ++ [31,-3828483251778,111,6,1,664263746186,0,2,79,37508866408446,47,-3828483251778,127,7,1,655536011445,0,3,111,61094143187,95,43760344143187,63,-4466563793741,223,7,1,6251477734741,0,1,95,4588752080115,255,8,1,0,0,2,223,50011821877928,127,5244288091560]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,223,255],20,255,-23165852011473,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2893226016280,0,18497373280788,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,223,255]⟩] [⟨1,2884498281539,0,18488645546047,[(0, 8727734741)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,2884498281539,0,18488645546047,[(0, 8727734741)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,223,255]⟩] [⟨3,2875770546798,0,18471190076565,[(2, 17455469482),(1, 17455469482)],[3,7,11,15,23,31,47,63,75,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2875770546798,0,18471190076565,[(1, 17455469482)],[5,7,15,21,23,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2867042812057,0,18445006872342,[(5, 26183204223),(3, 26183204223)],[7,15,23,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6286388673705,0,32122390318934,[(3, -10231854380721)],[11,15,31,47,63,75,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6277660938964,0,32087479379970,[(11, 34910938964),(7, -13642472507628)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2867042812057,0,21268411010694,[(5, 26183204223)],[21,23,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,2858315077316,0,21233500071730,[(21, 34910938964),(7, 34910938964)],[23,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6268933204223,0,38286590706265,[(23, -17053090634535),(15, 43638673705)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,26183204223,0,830090706265,[(15, 31257388673705)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,17455469482,0,777724297819,[(47, 52366408446),(31, 37508866408446)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨13,6924469215668,0,42857887316898,[(11, -2552322167852)],[75,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,6915741480927,0,42814248643193,[(75, 43638673705),(15, -3190402709815)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6907013746186,0,49004632234747,[(79, 52366408446),(31, -3828483251778)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,664263746186,0,5305382234747,[(79, 37508866408446),(47, -3828483251778)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,655536011445,0,5244288091560,[(111, 61094143187),(95, 43760344143187),(63, -4466563793741)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨18,6251477734741,0,50011821877928,[(95, 4588752080115)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 50011821877928),(127, 5244288091560)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(19, 58, 398300147455470),(18, 16, -562572843524176),(17, 42, -59576258912722),(16, 12, -41888032604512),(15, 16, -635992876806016),(14, 7, -264653525743290),(13, 2, -71847690711646),(12, 14, -20062092399056),(11, 5, -20654155461454),(10, 9, -337249566655846),(9, 4, -92314298656252),(8, 1, -23113485603027),(7, 5, -176941098829979),(6, 2, -66743046375942),(5, 3, -69340456809081),(4, 1, -23139668807250),(3, 2, -46279337614500),(2, 1, -23157124276732),(1, 1, -23157124276732),(0, 1, -23165852011473)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,7,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨11,0,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,5,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07135

namespace NOTTKernel.R07135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07135

namespace NOTTKernel.R07135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07135

namespace NOTTKernel.R07135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07135

namespace NOTTKernel.R07135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07135

namespace NOTTKernel.R07135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07135

namespace NOTTKernel.R07135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07135
