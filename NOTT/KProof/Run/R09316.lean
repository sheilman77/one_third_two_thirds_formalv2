import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,47,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011358759735,[],[[336270640536300000,4,4,5],[176087305503400000,4,6,7],[1026096383218000000000,5,5,7],[38503241563850000000,32,8,100,953,9530,5],[12620844150000000,1,0],[12620844150000000,1,1],[12620844150000000,1,2],[12620844150000000,1,3],[12620844150000000,1,4],[12620844150000000,1,5],[12620844150000000,1,6],[12620844150000000,1,7],[12620844150000000,1,8]]⟩
def wire : List Int := (([9,7,-34773270880127,23,0,0,0,3861682916116,0,0,1,1,0,3860420831701,0,1,0,1262084415,2,1,0,3860420831701,0,1,0,1262084415,3,2,1,3859158747286,0,2,2,2524168830,1,2524168830,5,2,1,4103963773597,0,1,1,-487085883792,7,3,1,4102701689182] ++ [0,2,5,3786253245,3,-730628825688,11,3,1,3857896662871,0,1,3,3786253245,15,4,1,5500532572703,0,2,11,-6570543639328,7,-5591323534084,21,3,1,495190257509,0,1,5,10826320548264,23,4,1,493928173094,0,2,21,5048337660,7,14435094064352,31,5,1,1891759056615,0,2]) ++ ([23,-6989154417605,15,18043867580440,47,5,1,6693170659312,0,1,15,-5963190433045,63,6,1,3084397143224,0,2,47,21652641096528,31,-7155828519654,79,5,1,3610205874848,0,1,15,9451633489275,95,6,1,1432358760,0,2,79,21652641096528,31,11341960187130,111,6,1,4802843961457,0,2,79,-7155828519654] ++ ([47,11341960187130,127,7,1,1194070445369,0,3,111,25261414612616,95,-8348466606263,63,13232286884985,175,6,1,9350686454743,0,1,47,-15945094772586,191,7,1,5741912938655,0,2,175,25261414612616,63,-18602610568017,239,7,1,7460359756888,0,2,175,13232286884985,111,-18602610568017,255,8,1,3851586240800,0,3] ++ [239,28870188128704,191,15122613582840,127,-21260126363448,447,8,1,1890326697855,0,1,191,30812689926400,511,9,1,0,0,2,447,17012940280695,255,34664276167200])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,447,511],23,511,-34773270880127,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3861682916116,0,19754034053561,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩] [⟨1,3860420831701,0,19752771969146,[(0, 1262084415)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩]) (HAppend.hAppend [⟨2,3860420831701,0,23115478374508,[(0, 1262084415)],[2,3,7,11,15,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩] (HAppend.hAppend [⟨3,3859158747286,0,23112954205678,[(2, 2524168830),(1, 2524168830)],[3,7,11,15,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4103963773597,0,20239857852938,[(1, -487085883792)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4102701689182,0,23843583031366,[(5, 3786253245),(3, -730628825688)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3857896662871,0,27870967325731,[(3, 3786253245)],[11,15,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5500532572703,0,34441510965059,[(11, -6570543639328),(7, -5591323534084)],[15,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,495190257509,0,9413537304674,[(5, 10826320548264)],[21,23,31,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,493928173094,0,9408488967014,[(21, 5048337660),(7, 14435094064352)],[23,31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1891759056615,0,16397643384619,[(23, -6989154417605),(15, 18043867580440)],[31,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,6693170659312,0,48289077785265,[(15, -5963190433045)],[47,63,111,127,175,191,239,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,3084397143224,0,26636436688737,[(47, 21652641096528),(31, -7155828519654)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,3610205874848,0,26708324294017,[(15, 9451633489275)],[79,95,111,127,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1432358760,0,5055683197489,[(79, 21652641096528),(31, 11341960187130)],[95,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,4802843961457,0,38665564416368,[(79, -7155828519654),(47, 11341960187130)],[111,127,239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,1194070445369,0,13404149803752,[(111, 25261414612616),(95, -8348466606263),(63, 13232286884985)],[127,255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,9350686454743,0,73087044819711,[(47, -15945094772586)],[175,191,239,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,5741912938655,0,47825630207095,[(175, 25261414612616),(63, -18602610568017)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨19,7460359756888,0,63534464295904,[(175, 13232286884985),(111, -18602610568017)],[239,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,3851586240800,0,34664276167200,[(239, 28870188128704),(191, 15122613582840),(127, -21260126363448)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨21,1890326697855,0,17012940280695,[(191, 30812689926400)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 17012940280695),(255, 34664276167200)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,447]⟩
def initial : Sparse.Cells := [(22, 91, 111740534654488),(21, 19, -286406224254070),(20, 72, -2420926990463047),(19, 15, -808139193543613),(18, 19, -871847332855670),(17, 5, -315243415987736),(16, 38, -653438142257260),(15, 10, -373031106300632),(14, 14, -178920224006120),(13, 5, -158443822513206),(12, 14, -422474441978776),(11, 5, -235517942124806),(10, 9, -230817248659724),(9, 4, -87377978931923),(8, 1, -24432774131240),(7, 5, -205701989959581),(6, 2, -69531396747274),(5, 3, -106255535331399),(4, 1, -35259094679504),(3, 2, -69538969253764),(2, 1, -34772008795712),(1, 1, -34772008795712),(0, 1, -34773270880127)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,37,[]⟩]
def batchB001 : List Choice := [⟨5,72,[]⟩]
def batchB002 : List Choice := [⟨7,32,[]⟩,⟨11,13,[]⟩,⟨15,12,[]⟩]
def batchB005 : List Choice := [⟨21,53,[]⟩,⟨23,23,[]⟩,⟨31,10,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩]
def batchB010 : List Choice := [⟨79,6,[]⟩,⟨95,4,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB005 batchB010)))⟩
end NOTTKernel.R09316

namespace NOTTKernel.R09316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09316

namespace NOTTKernel.R09316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09316

namespace NOTTKernel.R09316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09316

namespace NOTTKernel.R09316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09316

namespace NOTTKernel.R09316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09316

namespace NOTTKernel.R09316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09316

namespace NOTTKernel.R09316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09316

namespace NOTTKernel.R09316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09316

namespace NOTTKernel.R09316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB005 passB010)))
end NOTTKernel.R09316

namespace NOTTKernel.R09316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,47,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09316
