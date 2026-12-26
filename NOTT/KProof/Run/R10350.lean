import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,23,47,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005095907416,[],[[771702943701400000,0,3,4],[11353151196620000,7,3,4],[617016183150000,32,7,20000,171607,9245,3],[5676575598310000000,32,8,200,1849,9245,3],[5662119350000000,1,0],[5662119350000000,1,1],[5662119350000000,1,2],[5662119350000000,1,3],[5662119350000000,1,4],[5662119350000000,1,5],[5662119350000000,1,6],[5662119350000000,1,7],[5662119350000000,1,8]]⟩
def wire : List Int := (([9,7,-12831225049598,19,0,0,0,1152751350739,0,0,1,1,0,1152185138804,0,1,0,566211935,2,1,0,1152185138804,0,1,0,566211935,3,2,1,1151618926869,0,2,2,1132423870,1,1132423870,5,2,1,1151618926869,0,1,1,1132423870,7,3,1,1433235287926] ++ [0,2,5,-844849083171,3,-844849083171,15,4,1,15171383338,0,1,7,5672255618352,23,4,1,2567984195653,0,1,7,3178033806106,31,5,1,1149920291065,0,2,23,7090319522940,15,-5673744538635,47,5,1,14605171403,0,1,15,2831059675,63,6,1,1149354079130,0,2,47,-6808493446362]) ++ ([31,3397271610,87,5,1,2567417983718,0,1,23,2831059675,95,6,1,1149354079130,0,2,87,8508383427528,31,3397271610,127,7,1,1148787867195,0,2,95,3963483545,63,3963483545,175,6,1,1698635805,0,1,47,77439213588,191,7,1,1136447543532,0,2,175,-7943242354089,63,90345749186] ++ [255,8,1,1135881331597,0,2,191,4529695480,127,103252284784,383,8,1,12906535598,0,1,127,9087050652776,511,9,1,0,0,2,383,116158820382,255,10222931984373]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,87,95,127,175,191,255,383,511],19,511,-12831225049598,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1152751350739,0,7193594770013,[],[0,1,2,3,5,7,15,23,31,47,63,87,95,127,175,191,255,383,511]⟩] [⟨1,1152185138804,0,7193028558078,[(0, 566211935)],[1,3,5,7,15,23,31,47,63,87,95,127,175,191,255,383,511]⟩]) (HAppend.hAppend [⟨2,1152185138804,0,7193028558078,[(0, 566211935)],[2,3,7,15,23,31,47,63,87,95,127,175,191,255,383,511]⟩] [⟨3,1151618926869,0,7191896134208,[(2, 1132423870),(1, 1132423870)],[3,7,15,23,31,47,63,87,95,127,175,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1151618926869,0,7191896134208,[(1, 1132423870)],[5,7,15,23,31,47,63,87,95,127,175,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1433235287926,0,8036745217379,[(5, -844849083171),(3, -844849083171)],[7,15,23,31,47,63,87,95,127,175,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,15171383338,0,2364489599027,[(7, 5672255618352)],[15,31,47,63,95,127,175,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,2567984195653,0,16300889751253,[(7, 3178033806106)],[23,31,63,87,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,1149920291065,0,9210570228313,[(23, 7090319522940),(15, -5673744538635)],[31,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,14605171403,0,2361658539352,[(15, 2831059675)],[47,63,127,175,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1149354079130,0,9207172956703,[(47, -6808493446362),(31, 3397271610)],[63,127,191,255,383,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨11,2567417983718,0,17715556384231,[(23, 2831059675)],[87,95,127,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1149354079130,0,9207172956703,[(87, 8508383427528),(31, 3397271610)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,1148787867195,0,9203209473158,[(95, 3963483545),(63, 3963483545)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1698635805,0,2284219325764,[(47, 77439213588)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,1136447543532,0,10227461679853,[(175, -7943242354089),(63, 90345749186)],[191,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1135881331597,0,10222931984373,[(191, 4529695480),(127, 103252284784)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨17,12906535598,0,116158820382,[(127, 9087050652776)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(383, 116158820382),(255, 10222931984373)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,87,95,127,175,191,255,383]⟩
def initial : Sparse.Cells := [(18, 48, 26311964553090),(17, 18, 10808973795246),(16, 30, -293275827540222),(15, 12, -142430787057372),(14, 3, -23765548816047),(13, 18, -152757937954722),(12, 9, -57180657736800),(11, 3, -31480531893549),(10, 9, -95648622921732),(9, 3, -23997866456811),(8, 6, -51245659755495),(7, 3, -31489025072574),(6, 3, -24006359635836),(5, 3, -41023126490892),(4, 1, -12829526413793),(3, 2, -25659052827586),(2, 1, -12830658837663),(1, 1, -12830658837663),(0, 1, -12831225049598)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,91,[]⟩]
def batchB001 : List Choice := [⟨5,91,[]⟩]
def batchB002 : List Choice := [⟨7,43,[]⟩,⟨15,21,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,8,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,2,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R10350

namespace NOTTKernel.R10350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10350

namespace NOTTKernel.R10350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10350

namespace NOTTKernel.R10350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10350

namespace NOTTKernel.R10350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10350

namespace NOTTKernel.R10350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10350

namespace NOTTKernel.R10350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10350

namespace NOTTKernel.R10350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R10350

namespace NOTTKernel.R10350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,23,47,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10350
