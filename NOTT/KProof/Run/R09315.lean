import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09315
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,47,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004342258917,[],[[685140506650400000,0,4,5],[210574339418400000,0,6,7],[10428515393120000000,32,8,100,997,9970,5],[4824732130000000,1,0],[4824732130000000,1,1],[4824732130000000,1,2],[4824732130000000,1,3],[4824732130000000,1,4],[4824732130000000,1,5],[4824732130000000,1,6],[4824732130000000,1,7],[4824732130000000,1,8]]⟩
def wire : List Int := (([9,7,-13413847064989,25,0,0,0,1047193798229,0,0,1,1,0,1046711325016,0,1,0,482473213,2,1,0,1046711325016,0,1,0,482473213,3,2,1,1046228851803,0,2,2,964946426,1,964946426,5,2,1,1046228851803,0,1,1,964946426,7,3,1,1045746378590] ++ [0,2,5,1447419639,3,1447419639,11,3,1,1045746378590,0,1,3,1447419639,15,4,1,1045263905377,0,2,11,1929892852,7,1929892852,21,3,1,1045746378590,0,1,5,1447419639,23,4,1,1045263905377,0,2,21,1929892852,7,1929892852,31,5,1,1044781432164,0,2]) ++ ([23,2412366065,15,2412366065,47,5,1,1044781432164,0,1,15,6853817432569,63,6,1,1044298958951,0,2,47,2894839278,31,2894839278,79,5,1,1044781432164,0,1,15,2412366065,95,6,1,1044298958951,0,2,79,2894839278,31,2894839278,111,6,1,1044298958951,0,2,79,6854299905782] ++ ([47,2894839278,127,7,1,1043816485738,0,3,111,3377312491,95,3377312491,63,3377312491,175,6,1,1044298958951,0,1,47,2108638233462,191,7,1,1043816485738,0,2,175,3377312491,63,2109120706675,239,7,1,1043816485738,0,2,175,3377312491,111,3377312491,255,8,1,1043334012525,0,3] ++ [239,3859785704,191,3859785704,127,3859785704,431,7,1,964946426,0,1,175,7303338087675,447,8,1,482473213,0,2,431,3859785704,191,8346672100200,495,8,1,482473213,0,2,431,3859785704,239,8346672100200,511,9,1,0,0,3,495,4342258917,447,4342258917,255,9390006112725])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511],25,511,-13413847064989,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1047193798229,0,9407375148393,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] [⟨1,1046711325016,0,9406892675180,[(0, 482473213)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩]) (HAppend.hAppend [⟨2,1046711325016,0,9406892675180,[(0, 482473213)],[2,3,7,11,15,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] (HAppend.hAppend [⟨3,1046228851803,0,9405927728754,[(2, 964946426),(1, 964946426)],[3,7,11,15,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1046228851803,0,9405927728754,[(1, 964946426)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1045746378590,0,9404480309115,[(5, 1447419639),(3, 1447419639)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,1045746378590,0,9404480309115,[(3, 1447419639)],[11,15,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1045263905377,0,9402550416263,[(11, 1929892852),(7, 1929892852)],[15,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1045746378590,0,9404480309115,[(5, 1447419639)],[21,23,31,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1045263905377,0,9402550416263,[(21, 1929892852),(7, 1929892852)],[23,31,63,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,1044781432164,0,9400138050198,[(23, 2412366065),(15, 2412366065)],[31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1044781432164,0,8357286510886,[(15, 6853817432569)],[47,63,111,127,175,191,239,255,431,447,495,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,1044298958951,0,9397243210920,[(47, 2894839278),(31, 2894839278)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,1044781432164,0,9400138050198,[(15, 2412366065)],[79,95,111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,1044298958951,0,9397243210920,[(79, 2894839278),(31, 2894839278)],[95,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1044298958951,0,8354391671608,[(79, 6854299905782),(47, 2894839278)],[111,127,239,255,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,1043816485738,0,9393865898429,[(111, 3377312491),(95, 3377312491),(63, 3377312491)],[127,255,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨17,1044298958951,0,7311540132296,[(47, 2108638233462)],[175,191,239,255,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,1043816485738,0,8351014359117,[(175, 3377312491),(63, 2109120706675)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨19,1043816485738,0,8351014359117,[(175, 3377312491),(111, 3377312491)],[239,255,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,1043334012525,0,9390006112725,[(239, 3859785704),(191, 3859785704),(127, 3859785704)],[255,511]⟩] (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨21,964946426,0,8202044621,[(175, 7303338087675)],[431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,482473213,0,4342258917,[(431, 3859785704),(191, 8346672100200)],[447,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨23,482473213,0,4342258917,[(431, 3859785704),(239, 8346672100200)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(495, 4342258917),(447, 4342258917),(255, 9390006112725)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495]⟩
def initial : Sparse.Cells := [(24, 116, 114923771402488),(23, 20, 51797963278860),(22, 24, 26806682605616),(21, 5, 14283857104235),(20, 72, -639952373990536),(19, 15, -87705274256895),(18, 19, -146083243330939),(17, 5, -22232833334140),(16, 38, -406441760973390),(15, 10, -65523100610120),(14, 14, -187652011785224),(13, 5, -67033049833970),(12, 14, -153394986452704),(11, 5, -32776024501450),(10, 9, -120659489701146),(9, 4, -53636089331436),(8, 1, -13410952225711),(7, 5, -67045111664295),(6, 2, -26821904451422),(5, 3, -40232856677133),(4, 1, -13412399645350),(3, 2, -26824799290700),(2, 1, -13413364591776),(1, 1, -13413364591776),(0, 1, -13413847064989)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,40,[]⟩,⟨5,41,[]⟩]
def batchB002 : List Choice := [⟨7,25,[]⟩,⟨11,18,[]⟩,⟨15,12,[]⟩,⟨21,21,[]⟩,⟨23,14,[]⟩]
def batchB007 : List Choice := [⟨31,8,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨79,4,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R09315

namespace NOTTKernel.R09315
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09315

namespace NOTTKernel.R09315
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09315

namespace NOTTKernel.R09315
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09315

namespace NOTTKernel.R09315
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09315

namespace NOTTKernel.R09315
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09315

namespace NOTTKernel.R09315
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09315

namespace NOTTKernel.R09315
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R09315

namespace NOTTKernel.R09315
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,47,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09315
