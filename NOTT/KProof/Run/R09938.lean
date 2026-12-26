import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09938
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,7,3,13],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001546226822,[],[[385685818432200000,0,1,2],[156149093868700000,0,3,4],[266217349571100000,0,4,5],[171445251455700000,0,5,6],[653272122560000000,1,5],[1401394335590000000,1,6],[2208895460000000,1,0],[2208895460000000,1,1],[2208895460000000,1,2],[2208895460000000,1,3],[2208895460000000,1,4]]⟩
def wire : List Int := (([7,7,-4925772550837,20,0,0,0,206571093545,0,0,1,1,0,206350203999,0,1,0,220889546,2,1,0,206350203999,0,1,0,220889546,3,2,1,206129314453,0,2,2,441779092,1,441779092,5,2,1,206129314453,0,1,1,3857299963414,7,3,1,205908424907] ++ [0,2,5,662668638,3,662668638,13,3,1,205908424907,0,1,5,662668638,15,4,1,205687535361,0,2,13,883558184,7,883558184,23,4,1,205687535361,0,1,7,1562374496871,31,5,1,205466645815,0,2,23,1104447730,15,1104447730,35,3,1,140802102197,0,1]) ++ ([3,2858155132479,39,4,1,140581212651,0,2,35,883558184,7,2923482344735,47,5,1,140360323105,0,2,39,1104447730,15,2988809556991,55,5,1,140360323105,0,2,39,1562595386417,23,326636061280,63,6,1,140139433559,0,3,55,1325337276,47,1325337276,31,391963273536,77,4,1,65768991348] ++ [0,1,13,2275010248793,79,5,1,65548101802,0,2,77,1104447730,15,2415149682352,95,6,1,65327212256,0,2,79,1325337276,31,2555289115911,111,6,1,220889546,0,2,79,3054136769247,47,840836601354,127,7,1,0,0,3,111,1546226822,95,457290485792,63,980976034913]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,77,79,95,111,127],20,127,-4925772550837,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,206571093545,0,1376252651639,[],[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,77,79,95,111,127]⟩] [⟨1,206350203999,0,1376031762093,[(0, 220889546)],[1,3,5,7,13,15,23,31,35,39,47,55,63,77,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,206350203999,0,1376031762093,[(0, 220889546)],[2,3,7,15,23,31,35,39,47,55,63,79,95,111,127]⟩] [⟨3,206129314453,0,1375589983001,[(2, 441779092),(1, 441779092)],[3,7,15,23,31,35,39,47,55,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,206129314453,0,1375589983001,[(1, 3857299963414)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,205908424907,0,1374927314363,[(5, 662668638),(3, 662668638)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,205908424907,0,1374927314363,[(5, 662668638)],[13,15,31,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,205687535361,0,1374043756179,[(13, 883558184),(7, 883558184)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,205687535361,0,1308937433469,[(7, 1562374496871)],[23,31,55,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨9,205466645815,0,1372939308449,[(23, 1104447730),(15, 1104447730)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,140802102197,0,844370834090,[(3, 2858155132479)],[35,39,47,55,63,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,140581212651,0,843487275906,[(35, 883558184),(7, 2923482344735)],[39,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,140360323105,0,842382828176,[(39, 1104447730),(15, 2988809556991)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,140360323105,0,982301372189,[(39, 1562595386417),(23, 326636061280)],[55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,140139433559,0,980976034913,[(55, 1325337276),(47, 1325337276),(31, 391963273536)],[63,127]⟩] (List.replicate 13 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,65768991348,0,459720270798,[(13, 2275010248793)],[77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨16,65548101802,0,458615823068,[(77, 1104447730),(15, 2415149682352)],[79,95,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,65327212256,0,457290485792,[(79, 1325337276),(31, 2555289115911)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,220889546,0,1546226822,[(79, 3054136769247),(47, 840836601354)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(111, 1546226822),(95, 457290485792),(63, 980976034913)],[127]⟩]))))))).toArray,[3,5,7,13,15,23,31,35,39,47,55,63,77,79,95,111]⟩
def initial : Sparse.Cells := [(19, 50, 17612966528191),(18, 14, 15428842810771),(17, 12, -1419930442917),(16, 5, -1111413856172),(15, 1, 1207421219554),(14, 24, -25448503682587),(13, 8, -3714653655051),(12, 9, -6297956591478),(11, 5, -6278178805228),(10, 2, -4133909499440),(9, 7, -18202167084502),(8, 3, -6229359965748),(7, 4, -11980538252864),(6, 1, -1067589029239),(5, 3, -10916483456361),(4, 1, -1068251697877),(3, 2, -9850219764398),(2, 1, -4925551661291),(1, 1, -4925551661291),(0, 1, -4925772550837)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,35,40,63,68,76,95]
def hB000P00000_2 : List Nat := [99,101,111,112,114,116,118,119,120,124,128,132]
def batchB000 : List Choice := [⟨3,138,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,21,[]⟩,⟨7,13,[11]⟩,⟨13,10,[8]⟩,⟨15,10,[4]⟩,⟨23,6,[]⟩,⟨31,6,[1,3,5]⟩,⟨35,21,[1,2,3,4,10,14,18]⟩,⟨39,1,[]⟩]
def batchB009 : List Choice := [⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB009))⟩
end NOTTKernel.R09938

namespace NOTTKernel.R09938
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09938

namespace NOTTKernel.R09938
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09938

namespace NOTTKernel.R09938
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09938

namespace NOTTKernel.R09938
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 14, 588033262685124093331395263314042441704786873789446792781619037976407930063377551591105086699984131311937577136880404811812548835754431721556929231041096517721529189016047496636851764248475994999663967710865576638531551362613313401648416491379940631171871330367251838027994219431906839177548647739549514821619655125134039330691050678874038709800793818656865466166130623976864069121828928424277901261617475055600423899302607633509439578041427480862739)] 11 102587810978750893207468124670015491)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 8, 207093711179235939044308304407738668671563637575902997400724418064930204469744549346772551704535000245655978306267674631335222415940116588407608593328229781281308529645936618526617533759757461322306601849954482986347041163531011802612554716066037486133761892371)] 2 63503),(Sparse.frame 126 [(562949953421312, 8, 3248454542564125867353948666631772007891179764771084485696379384365616953734630446091294851927764181801873253211972650778723849932163849199956765018227290773703847211466416430370111920891851422456982003402472900881362156387401876619235260822461306883253750906899)] 4 678869170207),(Sparse.frame 127 [(281474976710656, 14, 588033262685124093331395263314042441704786873789446792781619037976407930063377551591105086699984131311937577136880404811812548835754431721556929231041096517721529189016047496636851764248475994999663967710865576638531551362613313401648416491379940631171871330367251838027994219431906839177548647739549514821619655125134039330691050678874038709800793818656865466166130623976864069121828928424277901261617475055600423899302607633509439578041427480862739)] 8 11942793030612041848649751)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 138 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 42 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09938

namespace NOTTKernel.R09938
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09938

namespace NOTTKernel.R09938
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09938

namespace NOTTKernel.R09938
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09938

namespace NOTTKernel.R09938
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB009))
end NOTTKernel.R09938

namespace NOTTKernel.R09938
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,7,3,13],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09938
