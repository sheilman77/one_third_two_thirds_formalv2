import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,7,55],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1884960000000000,18854574003057703680,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,6,28,3,11,6,28,6,28,18,102,6,34,24,160],[[253699643781261216000000,0,3,4],[809803745145654336000000,0,4,5],[237735689131987200000000,1,6],[7189205359828060800000000,1,7],[747311550659926560000000,23],[6217503822129600000000,1,0],[6217503822129600000000,1,1],[6217503822129600000000,1,2],[6217503822129600000000,1,3],[6217503822129600000000,1,4],[6217503822129600000000,1,5],[1,33,11,0,22419346519797796800000000000],[1,34,11,1,7473115506599265600000000000],[1,33,13,1,29892462026397062400000000000],[1,34,13,0,14946231013198531200000000000],[1,33,15,1,7473115506599265600000000000],[1,34,15,0,934139438324908200000000000],[1,33,31,1,7473115506599265600000000000],[1,34,31,0,679374136963569600000000000],[1,33,47,1,7473115506599265600000000000],[1,34,47,0,679374136963569600000000000],[1,33,63,1,14946231013198531200000000000],[1,34,63,0,533793964757090400000000000],[1,33,79,1,7473115506599265600000000000],[1,34,79,0,679374136963569600000000000],[1,33,95,1,14946231013198531200000000000],[1,34,95,0,533793964757090400000000000],[1,33,111,1,14946231013198531200000000000],[1,34,111,0,533793964757090400000000000],[1,33,127,1,44838693039595593600000000000],[1,34,127,0,439595029799956800000000000],[1,33,191,1,14946231013198531200000000000],[1,34,191,0,439595029799956800000000000],[1,33,255,1,59784924052794124800000000000],[1,34,255,0,373655775329963280000000000]]⟩
def wire : List Int := (([8,5,-5572057098729,28,0,0,0,395989626936,0,0,1,1,0,395659778885,0,1,0,329848051,2,1,0,395659778885,0,1,0,329848051,3,2,0,395329930834,0,2,2,659696102,1,659696102,5,2,1,395329930834,0,1,1,659696102,7,3,1,395000082783] ++ ([0,2,5,989544153,3,989544153,9,2,1,395329930834,0,1,1,659696102,11,3,1,395000082783,-3964601639610,2,9,989544153,3,989544153,13,3,1,395000082783,7929203279220,2,9,989544153,5,989544153,15,4,1,394670234732,495575204951,3,13,1319392204,11,1319392204,7,1319392204,23,4] ++ [1,394670234732,0,1,7,1347234657150,31,5,1,394340386681,360418330873,2,23,1649240255,15,1649240255,39,4,1,394670234732,0,1,7,4297451645120,47,5,1,394340386681,360418330873,2,39,1649240255,15,4297781493171,55,5,1,394340386681,0,2,39,1347564505201,23,1649240255,63,6,1,394010538630])) ++ ([283185831400,3,55,1979088306,47,1979088306,31,1979088306,71,4,1,382387842251,0,1,7,50448962128,79,5,1,382057994200,360418330873,2,71,1649240255,15,63061202660,87,5,1,382057994200,0,2,71,1347564505201,23,63061202660,95,6,1,381728146149,283185831400,3,87,1979088306,79,1979088306,31,75673443192] ++ ([103,5,1,382057994200,0,2,71,4297781493171,39,63061202660,111,6,1,381728146149,283185831400,3,103,1979088306,79,4298111341222,47,75673443192,119,6,1,381728146149,0,3,103,1347894353252,87,1979088306,55,75673443192,127,7,1,381398298098,233211861153,4,119,2308936357,111,2308936357,95,2308936357,63,88285683724] ++ [183,6,1,12942088583,0,1,55,2288389788588,191,7,1,12612240532,233211861153,2,183,2308936357,63,2669788086686,247,7,1,329848051,0,2,183,88285683724,119,2669788086686,255,8,1,0,198230081980,3,247,2638784408,191,100897924256,127,3051186384784])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255],28,255,-5572057098729,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,395989626936,0,2777612820013,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (HAppend.hAppend [⟨1,395659778885,0,2777282971962,[(0, 329848051)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] [⟨2,395659778885,0,2777282971962,[(0, 329848051)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩])) (HAppend.hAppend [⟨3,395329930834,0,2776623275860,[(2, 659696102),(1, 659696102)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,395329930834,0,2776623275860,[(1, 659696102)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,395000082783,0,2775633731707,[(5, 989544153),(3, 989544153)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,395329930834,0,2776623275860,[(1, 659696102)],[9,11,13,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,395000082783,-3964601639610,2775633731707,[(9, 989544153),(3, 989544153)],[11,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,395000082783,7929203279220,2775633731707,[(9, 989544153),(5, 989544153)],[13,15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,394670234732,495575204951,2774314339503,[(13, 1319392204),(11, 1319392204),(7, 1319392204)],[15,31,47,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,394670234732,0,2380963496975,[(7, 1347234657150)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,394340386681,360418330873,2772665099248,[(23, 1649240255),(15, 1649240255)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,394670234732,0,2774314339503,[(7, 4297451645120)],[39,47,55,63,103,111,119,127,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,394340386681,360418330873,2772665099248,[(39, 1649240255),(15, 4297781493171)],[47,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,394340386681,0,2379314256720,[(39, 1347564505201),(23, 1649240255)],[55,63,119,127,183,191,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,394010538630,283185831400,2770686010942,[(55, 1979088306),(47, 1979088306),(31, 1979088306)],[63,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,382387842251,0,3057123649702,[(7, 50448962128)],[71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,382057994200,360418330873,3055474409447,[(71, 1649240255),(15, 63061202660)],[79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,382057994200,0,2674405959400,[(71, 1347564505201),(23, 63061202660)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,381728146149,283185831400,3053495321141,[(87, 1979088306),(79, 1979088306),(31, 75673443192)],[95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,382057994200,0,3055474409447,[(71, 4297781493171),(39, 63061202660)],[103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,381728146149,283185831400,3053495321141,[(103, 1979088306),(79, 4298111341222),(47, 75673443192)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,381728146149,0,2672426871094,[(103, 1347894353252),(87, 1979088306),(55, 75673443192)],[119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,381398298098,233211861153,3051186384784,[(119, 2308936357),(111, 2308936357),(95, 2308936357),(63, 88285683724)],[127,255]⟩] (List.replicate 55 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,12942088583,0,90924468132,[(55, 2288389788588)],[183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,12612240532,233211861153,100897924256,[(183, 2308936357),(63, 2669788086686)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨26,329848051,0,2638784408,[(183, 88285683724),(119, 2669788086686)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,198230081980,0,[(247, 2638784408),(191, 100897924256),(127, 3051186384784)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247]⟩
def initial : Sparse.Cells := [(27, 160, 59851396386400),(26, 24, 13702205629578),(25, 34, 424134951634),(24, 6, 1291570812168),(23, 102, -268989815693268),(22, 18, -36175264845282),(21, 28, -25821794839831),(20, 6, -7294238153301),(19, 28, -134000260536965),(18, 6, -24995540081121),(17, 11, -56634917108989),(16, 3, -16558887144885),(15, 28, -75635355905886),(14, 6, -12438767919360),(13, 11, -10016146735925),(12, 3, -3817879095909),(11, 11, -53235855723163),(10, 3, -12668530059819),(9, 8, -40585467306144),(8, 2, 4718250537594),(7, 3, -28604038950099),(6, 1, -5571067554576),(5, 3, -16710234031269),(4, 1, -5571067554576),(3, 2, -11142135109152),(2, 1, -5571727250678),(1, 1, -5571727250678),(0, 1, -5572057098729)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,36,[]⟩,⟨7,26,[]⟩]
def batchB002 : List Choice := [⟨9,41,[]⟩]
def batchB003 : List Choice := [⟨11,79,[1,22,23,27,28,29,30,31,35,36,37,38,39,47,54,55,59,60,61,62,63,64,68,69,70,71,72]⟩,⟨13,5,[]⟩]
def batchB005 : List Choice := [⟨15,10,[]⟩,⟨23,6,[]⟩,⟨31,11,[1,5,6,10]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,10,[]⟩,⟨79,2,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB005))⟩
end NOTTKernel.R01370

namespace NOTTKernel.R01370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01370

namespace NOTTKernel.R01370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01370

namespace NOTTKernel.R01370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01370

namespace NOTTKernel.R01370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01370

namespace NOTTKernel.R01370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01370

namespace NOTTKernel.R01370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01370

namespace NOTTKernel.R01370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01370

namespace NOTTKernel.R01370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB005))
end NOTTKernel.R01370

namespace NOTTKernel.R01370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,7,55],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01370
