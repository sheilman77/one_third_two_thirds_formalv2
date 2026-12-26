import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06898
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004840558471,[],[[676315622421100000,0,3,4],[248016250872800000,0,5,6],[37834063353000000000,25,7,20,173],[6050698090000000,1,0],[6050698090000000,1,1],[6050698090000000,1,2],[6050698090000000,1,3],[6050698090000000,1,4],[6050698090000000,1,5],[6050698090000000,1,6],[6050698090000000,1,7]]⟩
def wire : List Int := (([8,1,-9658154103902,21,0,0,0,761521825532,0,0,1,1,1,760916755723,0,1,0,605069809,2,1,1,760916755723,0,1,0,605069809,3,2,1,760311685914,0,2,2,1210139618,1,1210139618,5,2,1,760311685914,0,1,1,1210139618,7,3,1,759706616105] ++ [0,2,5,1815209427,3,1815209427,11,3,1,759706616105,0,1,3,1815209427,15,4,1,759101546296,0,2,11,2420279236,7,2420279236,21,3,1,759706616105,0,1,5,6764971433638,23,4,1,759101546296,0,2,21,2420279236,7,6765576503447,31,5,1,758496476487,0,2]) ++ ([23,3025349045,15,3025349045,37,3,1,759706616105,0,1,5,1815209427,39,4,1,759101546296,0,2,37,2420279236,7,2420279236,47,5,1,758496476487,0,2,39,3025349045,15,3025349045,53,4,1,759101546296,0,2,37,6765576503447,21,2420279236,55,5,1,758496476487,0,3] ++ ([53,3025349045,39,6766181573256,23,3025349045,63,6,1,757891406678,0,3,55,3630418854,47,3630418854,31,3630418854,95,6,1,757891406678,0,1,31,2483792927582,127,7,1,757286336869,0,2,95,4235488663,63,4235488663,223,7,1,605069809,0,1,95,5301004358083,255,8,1,0] ++ [0,2,223,4840558472,127,6058290694952])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,223,255],21,255,-9658154103902,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,761521825532,0,6075232649604,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,223,255]⟩] [⟨1,760916755723,0,6074627579795,[(0, 605069809)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,760916755723,0,6074627579795,[(0, 605069809)],[2,3,7,11,15,23,31,39,47,55,63,95,127,223,255]⟩] [⟨3,760311685914,0,6073417440177,[(2, 1210139618),(1, 1210139618)],[3,7,11,15,23,31,39,47,55,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,760311685914,0,6073417440177,[(1, 1210139618)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,759706616105,0,6071602230750,[(5, 1815209427),(3, 1815209427)],[7,15,23,31,39,47,55,63,95,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,759706616105,0,6071602230750,[(3, 1815209427)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,759101546296,0,6069181951514,[(11, 2420279236),(7, 2420279236)],[15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,759706616105,0,6071602230750,[(5, 6764971433638)],[21,23,31,53,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,759101546296,0,6069181951514,[(21, 2420279236),(7, 6765576503447)],[23,31,55,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,758496476487,0,6066156602469,[(23, 3025349045),(15, 3025349045)],[31,63,95,127,223,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,759706616105,0,6071602230750,[(5, 1815209427)],[37,39,47,53,55,63,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨12,759101546296,0,6069181951514,[(37, 2420279236),(7, 2420279236)],[39,47,55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,758496476487,0,6066156602469,[(39, 3025349045),(15, 3025349045)],[47,63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,759101546296,0,6069181951514,[(37, 6765576503447),(21, 2420279236)],[53,55,63,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,758496476487,0,6066156602469,[(53, 3025349045),(39, 6766181573256),(23, 3025349045)],[55,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,757891406678,0,6062526183615,[(55, 3630418854),(47, 3630418854),(31, 3630418854)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,757891406678,0,5305844916555,[(31, 2483792927582)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,757286336869,0,6058290694952,[(95, 4235488663),(63, 4235488663)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨19,605069809,0,4840558472,[(95, 5301004358083)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 4840558472),(127, 6058290694952)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,223]⟩
def initial : Sparse.Cells := [(20, 46, 21807843788498),(19, 9, 10274097956926),(18, 37, -212666574907900),(17, 9, -37434941265821),(16, 28, -175388346722610),(15, 10, -28859218325560),(14, 2, -5777894363202),(13, 9, -86841702510903),(12, 4, -38608413623248),(11, 1, -9654523685048),(10, 9, -59789077614059),(9, 4, -11555788726404),(8, 1, -2891367460837),(7, 5, -48260517029060),(6, 2, -19309047370096),(5, 3, -28963571055144),(4, 1, -9656338894475),(3, 2, -19312677788950),(2, 1, -9657549034093),(1, 1, -9657549034093),(0, 1, -9658154103902)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,45,[]⟩,⟨2,35,[]⟩]
def batchB002 : List Choice := [⟨3,27,[]⟩,⟨5,19,[]⟩,⟨7,8,[]⟩,⟨11,14,[]⟩,⟨15,8,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,6,[]⟩,⟨39,2,[]⟩]
def batchB012 : List Choice := [⟨47,2,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB012))⟩
end NOTTKernel.R06898

namespace NOTTKernel.R06898
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06898

namespace NOTTKernel.R06898
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06898

namespace NOTTKernel.R06898
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06898

namespace NOTTKernel.R06898
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06898

namespace NOTTKernel.R06898
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06898

namespace NOTTKernel.R06898
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06898

namespace NOTTKernel.R06898
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB012))
end NOTTKernel.R06898

namespace NOTTKernel.R06898
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06898
