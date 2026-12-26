import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,2],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006614116110,[],[[35021466082920000,7,2,3],[29957067834160000,7,5,6],[175107330414600000000,25,6,20,157],[9448737300000000,1,0],[9448737300000000,1,1],[9448737300000000,1,2],[9448737300000000,1,3],[9448737300000000,1,4],[9448737300000000,1,5],[9448737300000000,1,6]]⟩
def wire : List Int := (([7,4,-24738536967016,21,0,0,0,3508760724400,0,0,1,1,1,4378274390161,0,1,0,-869513665761,2,1,1,4252398771689,0,1,0,-743638047289,3,2,1,5121912437450,0,2,2,-1739027331522,1,-1487276094578,5,2,1,4724368649,0,1,1,8747100043024,7,3,1,748362415938] ++ [0,2,5,-2230914141867,3,13120650064536,9,2,1,7879476124723,0,1,1,-7002403469124,11,3,1,8623114172012,0,2,9,-2230914141867,3,-10503605203686,13,3,1,3505926103211,0,2,9,13120650064536,5,-10503605203686,15,4,1,4249564150500,0,3,13,-2974552189156,11,17494200086048,7,-14004806938248,23,4]) ++ ([1,747417542208,0,1,7,3779494920,31,5,1,4248619276770,0,2,23,-17506008672810,15,4724368650,63,6,1,507384698606,0,1,31,22447407468984,66,2,1,3745014073083,0,1,2,1014769397212,67,3,1,4614527738844,0,2,66,-2608540997283,3,1522154095818,71,4,1,240977717332,0,2] ++ ([67,17494200086048,7,2029538794424,75,4,1,8115729473406,0,2,67,-14004806938248,11,2029538794424,79,5,1,3742179451894,0,3,75,21867750107560,71,-17506008672810,15,2536923493030,87,5,1,240032843602,0,2,71,4724368650,23,2536923493030,95,6,1,3741234578164,0,3,87,-21007210407372,79,5669242380,31,3044308191636] ++ [127,7,1,0,0,2,95,26188642047148,63,3551692890242])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,66,67,71,75,79,87,95,127],21,127,-24738536967016,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3508760724400,0,12862367038246,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,66,67,71,75,79,87,95,127]⟩] [⟨1,4378274390161,0,13731880704007,[(0, -869513665761)],[1,3,5,7,9,11,13,15,23,31,63,67,71,75,79,87,95,127]⟩]) (HAppend.hAppend [⟨2,4252398771689,0,18597317535864,[(0, -743638047289)],[2,3,7,11,15,23,31,63,66,67,71,75,79,87,95,127]⟩] [⟨3,5121912437450,0,20336344867386,[(2, -1739027331522),(1, -1487276094578)],[3,7,11,15,23,31,63,67,71,75,79,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4724368649,0,4984780660983,[(1, 8747100043024)],[5,7,13,15,23,31,63,71,79,87,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,748362415938,0,7215694802850,[(5, -2230914141867),(3, 13120650064536)],[7,15,23,31,63,71,79,87,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,7879476124723,0,36149922603256,[(1, -7002403469124)],[9,11,13,15,31,63,75,79,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,8623114172012,0,43498024813924,[(9, -2230914141867),(3, -10503605203686)],[11,15,31,63,75,79,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,3505926103211,0,23029272538720,[(9, 13120650064536),(5, -10503605203686)],[13,15,31,63,79,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,4249564150500,0,26003824727876,[(13, -2974552189156),(11, 17494200086048),(7, -14004806938248)],[15,31,63,79,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,747417542208,0,7718355132806,[(7, 3779494920)],[23,31,63,87,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4248619276770,0,25999100359226,[(23, -17506008672810),(15, 4724368650)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,507384698606,0,3551692890242,[(31, 22447407468984)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨13,3745014073083,0,20071815097191,[(2, 1014769397212)],[66,67,71,75,79,87,95,127]⟩]) (HAppend.hAppend [⟨14,4614527738844,0,22680356094474,[(66, -2608540997283),(3, 1522154095818)],[67,71,75,79,87,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,240977717332,0,5186156008426,[(67, 17494200086048),(7, 2029538794424)],[71,79,87,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,8115729473406,0,48062061397088,[(67, -14004806938248),(11, 2029538794424)],[75,79,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,3742179451894,0,26194311289528,[(75, 21867750107560),(71, -17506008672810),(15, 2536923493030)],[79,95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,240032843602,0,5181431639776,[(71, 4724368650),(23, 2536923493030)],[87,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,3741234578164,0,26188642047148,[(87, -21007210407372),(79, 5669242380),(31, 3044308191636)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(95, 26188642047148),(63, 3551692890242)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,66,67,71,75,79,87,95]⟩
def initial : Sparse.Cells := [(20, 51, 28419265449522),(19, 40, -1005813047961916),(18, 9, -106460683030216),(17, 20, -444584773794980),(16, 6, -224439079651716),(15, 6, -66944044530236),(14, 3, -78348167495922),(13, 1, -24467405617093),(12, 11, -52381990267144),(11, 11, -299303472425968),(10, 3, -47155755190970),(9, 8, -199667486165768),(8, 2, -46854359830804),(7, 3, -110165107724322),(6, 1, -32610454101901),(5, 3, -47167093675730),(4, 1, -16860950589753),(3, 2, -54316529073182),(2, 1, -25482175014305),(1, 1, -25608050632777),(0, 1, -24738536967016)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,78,[]⟩]
def batchB001 : List Choice := [⟨2,38,[]⟩,⟨3,31,[]⟩]
def batchB003 : List Choice := [⟨5,60,[]⟩,⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨63,2,[1]⟩]
def batchB012 : List Choice := [⟨66,13,[]⟩,⟨67,8,[]⟩,⟨71,4,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,1,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB012))⟩
end NOTTKernel.R01312

namespace NOTTKernel.R01312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01312

namespace NOTTKernel.R01312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01312

namespace NOTTKernel.R01312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01312

namespace NOTTKernel.R01312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01312

namespace NOTTKernel.R01312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01312

namespace NOTTKernel.R01312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01312

namespace NOTTKernel.R01312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01312

namespace NOTTKernel.R01312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB012))
end NOTTKernel.R01312

namespace NOTTKernel.R01312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,2],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01312
