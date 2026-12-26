import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,31,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037736079516,[],[[121910977825700000,4,4,5],[455794976472500000,4,6,7],[973705039252000000000,5,7,8],[32492354177660000000,32,8,100,953,9530,5],[41928977240000000,1,0],[41928977240000000,1,1],[41928977240000000,1,2],[41928977240000000,1,3],[41928977240000000,1,4],[41928977240000000,1,5],[41928977240000000,1,6],[41928977240000000,1,7],[41928977240000000,1,8]]⟩
def wire : List Int := (([9,7,-28958516550804,20,0,0,0,3286971497278,0,0,1,1,0,3282778599554,0,1,0,4192897724,2,1,0,3282778599554,0,1,0,4192897724,3,2,1,3278585701830,0,2,2,8385795448,1,8385795448,5,2,1,3367336893688,0,1,1,-169116588268,7,3,1,3363143995964] ++ [0,2,5,12578693172,3,-253674882402,11,3,1,3274392804106,0,1,3,12578693172,15,4,1,3447702290098,0,2,11,-693237943968,7,-338233176536,21,3,1,2055283025850,0,1,5,3936161603514,23,4,1,2051090128126,0,2,21,16771590896,7,5248215471352,31,5,1,3441172204384,0,2]) ++ ([23,-6950410381290,15,32650428570,47,5,1,4905686721646,0,1,15,-7289922157740,63,6,1,4899156635932,0,2,47,39180514284,31,-8747906589288,111,6,1,11725316326,0,1,47,29363768431920,127,7,1,5195230612,0,2,111,45710599998,63,34257729837240,159,6,1,5715700250010,0,1,31,-13647168273756] ++ [191,7,1,7173684681558,0,2,159,-10205891020836,63,-15921696319382,255,8,1,2279723276238,0,2,191,39151691242560,127,-18196224365008,447,8,1,4893961405320,0,1,191,18237786209904,511,9,1,0,0,2,447,44045652647880,255,20517509486142]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,159,191,255,447,511],20,511,-28958516550804,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3286971497278,0,23772761437688,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,159,191,255,447,511]⟩] [⟨1,3282778599554,0,23768568539964,[(0, 4192897724)],[1,3,5,7,11,15,21,23,31,47,63,111,127,159,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,3282778599554,0,23768568539964,[(0, 4192897724)],[2,3,7,11,15,23,31,47,63,111,127,159,191,255,447,511]⟩] [⟨3,3278585701830,0,23760182744516,[(2, 8385795448),(1, 8385795448)],[3,7,11,15,23,31,47,63,111,127,159,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3367336893688,0,24115187511948,[(1, -169116588268)],[5,7,15,21,23,31,47,63,111,127,159,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3363143995964,0,24102608818776,[(5, 12578693172),(3, -253674882402)],[7,15,23,31,47,63,111,127,159,191,255,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3274392804106,0,23747604051344,[(3, 12578693172)],[11,15,31,47,63,111,127,159,191,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,3447702290098,0,24440841995312,[(11, -693237943968),(7, -338233176536)],[15,31,47,63,111,127,159,191,255,447,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2055283025850,0,20897469578692,[(5, 3936161603514)],[21,23,31,63,127,159,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,2051090128126,0,20880697987796,[(21, 16771590896),(7, 5248215471352)],[23,31,63,127,159,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3441172204384,0,27831108369086,[(23, -6950410381290),(15, 32650428570)],[31,63,127,159,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,4905686721646,0,31730764153052,[(15, -7289922157740)],[47,63,111,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4899156635932,0,36579014958374,[(47, 39180514284),(31, -8747906589288)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,11725316326,0,2366995721132,[(47, 29363768431920)],[111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,5195230612,0,2321285121134,[(111, 45710599998),(63, 34257729837240)],[127,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5715700250010,0,49463309707866,[(31, -13647168273756)],[159,191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,7173684681558,0,59669200728702,[(159, -10205891020836),(63, -15921696319382)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2279723276238,0,20517509486142,[(191, 39151691242560),(127, -18196224365008)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨18,4893961405320,0,44045652647880,[(191, 18237786209904)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 44045652647880),(255, 20517509486142)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,111,127,159,191,255,447]⟩
def initial : Sparse.Cells := [(19, 65, 266230450885454),(18, 23, -825579683226752),(17, 42, -782975275206998),(16, 23, -1245048766054544),(15, 9, -395176832281948),(14, 19, -92687144796182),(13, 5, -37408749403808),(12, 14, -535115166113724),(11, 5, -184227591563408),(10, 9, -272352317818144),(9, 4, -96935947661126),(8, 1, -25187278637834),(7, 5, -147777980774708),(6, 2, -57866718328920),(5, 3, -87510087028244),(4, 1, -29123440241348),(3, 2, -57891875715264),(2, 1, -28954323653080),(1, 1, -28954323653080),(0, 1, -28958516550804)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,9,[]⟩,⟨5,9,[]⟩,⟨7,7,[]⟩,⟨11,6,[]⟩,⟨15,5,[]⟩,⟨21,5,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,6,[]⟩,⟨63,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09609

namespace NOTTKernel.R09609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09609

namespace NOTTKernel.R09609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09609

namespace NOTTKernel.R09609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09609

namespace NOTTKernel.R09609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09609

namespace NOTTKernel.R09609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09609

namespace NOTTKernel.R09609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,31,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09609
