import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,11,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000802555393,[],[[413246309969500000,0,2,3],[251668983632300000,0,3,4],[293105687430700000,0,4,5],[21739693649000000,0,6,7],[2024935726100000000,1,7],[1003194240000000,1,0],[1003194240000000,1,1],[1003194240000000,1,2],[1003194240000000,1,3],[1003194240000000,1,4],[1003194240000000,1,5],[1003194240000000,1,6]]⟩
def wire : List Int := (([8,2,-5168565205832,26,0,0,0,203195808578,0,0,1,1,0,203095489154,0,1,0,100319424,2,1,1,203095489154,0,1,0,100319424,3,2,1,202995169730,0,2,2,200638848,1,200638848,5,2,1,202995169730,0,1,1,200638848,7,3,1,202894850306] ++ ([0,2,5,300958272,3,300958272,9,2,1,202995169730,0,1,1,4132663738543,11,3,1,202894850306,0,2,9,300958272,3,4132764057967,13,3,1,202894850306,0,2,9,300958272,5,300958272,15,4,1,202794530882,0,3,13,401277696,11,401277696,7,401277696,19,3] ++ [1,202894850306,0,1,3,2516990794595,23,4,1,202794530882,0,2,19,401277696,7,2517091114019,27,4,1,202794530882,0,2,19,4132864377391,11,401277696,31,5,1,202694211458,0,3,27,501597120,23,501597120,15,501597120,39,4,1,202794530882,0,1,7,2931458152003,47,5])) ++ ([1,202694211458,0,2,39,501597120,15,2931558471427,55,5,1,202694211458,0,2,39,2517191433443,23,501597120,63,6,1,202593892034,0,3,55,601916544,47,601916544,31,601916544,75,4,1,202794530882,0,1,11,401277696,79,5,1,202694211458,0,2,75,501597120,15,501597120] ++ ([91,5,1,202694211458,0,2,75,501597120,27,501597120,95,6,1,202593892034,0,3,91,601916544,79,601916544,31,601916544,111,6,1,202593892034,0,2,79,2931658790851,47,601916544,127,7,1,202493572610,0,3,111,702235968,95,702235968,63,702235968,191,7,1,100319424] ++ [0,1,63,1634851944760,255,8,1,0,0,2,191,802555392,127,1619948580880])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,75,79,91,95,111,127,191,255],26,255,-5168565205832,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,203195808578,0,1622757524752,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,75,79,91,95,111,127,191,255]⟩] (HAppend.hAppend [⟨1,203095489154,0,1622657205328,[(0, 100319424)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,75,79,91,95,111,127,191,255]⟩] [⟨2,203095489154,0,1622657205328,[(0, 100319424)],[2,3,7,11,15,19,23,27,31,39,47,55,63,75,79,91,95,111,127,191,255]⟩])) (HAppend.hAppend [⟨3,202995169730,0,1622456566480,[(2, 200638848),(1, 200638848)],[3,7,11,15,19,23,27,31,39,47,55,63,75,79,91,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,202995169730,0,1622456566480,[(1, 200638848)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,202894850306,0,1622155608208,[(5, 300958272),(3, 300958272)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,202995169730,0,1622456566480,[(1, 4132663738543)],[9,11,13,15,27,31,47,63,75,79,91,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,202894850306,0,1622155608208,[(9, 300958272),(3, 4132764057967)],[11,15,27,31,47,63,75,79,91,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,202894850306,0,1622155608208,[(9, 300958272),(5, 300958272)],[13,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,202794530882,0,1621754330512,[(13, 401277696),(11, 401277696),(7, 401277696)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,202894850306,0,1622155608208,[(3, 2516990794595)],[19,23,27,31,55,63,91,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,202794530882,0,1621754330512,[(19, 401277696),(7, 2517091114019)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,202794530882,0,1621754330512,[(19, 4132864377391),(11, 401277696)],[27,31,63,91,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,202694211458,0,1621252733392,[(27, 501597120),(23, 501597120),(15, 501597120)],[31,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,202794530882,0,1621754330512,[(7, 2931458152003)],[39,47,55,63,111,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,202694211458,0,1621252733392,[(39, 501597120),(15, 2931558471427)],[47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,202694211458,0,1621252733392,[(39, 2517191433443),(23, 501597120)],[55,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,202593892034,0,1620650816848,[(55, 601916544),(47, 601916544),(31, 601916544)],[63,127,191,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨18,202794530882,0,1621754330512,[(11, 401277696)],[75,79,91,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,202694211458,0,1621252733392,[(75, 501597120),(15, 501597120)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨20,202694211458,0,1621252733392,[(75, 501597120),(27, 501597120)],[91,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,202593892034,0,1620650816848,[(91, 601916544),(79, 601916544),(31, 601916544)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,202593892034,0,1620650816848,[(79, 2931658790851),(47, 601916544)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,202493572610,0,1619948580880,[(111, 702235968),(95, 702235968),(63, 702235968)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,100319424,0,802555392,[(63, 1634851944760)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 802555392),(127, 1619948580880)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,75,79,91,95,111,127,191]⟩
def initial : Sparse.Cells := [(25, 133, 25746711111950),(24, 37, 1837721613962),(23, 96, -131635768815996),(22, 22, -3721741623017),(21, 37, -69329641503749),(20, 8, -3243398845570),(19, 11, -27910422861327),(18, 3, -3105296735691),(17, 37, -58651800342158),(16, 8, -12409794002271),(15, 11, -8066186543035),(14, 3, -6709515411855),(13, 18, -38198090708980),(12, 5, -142114886839),(11, 5, -13254360876345),(10, 2, -5302546905930),(9, 8, -24810643693956),(8, 2, -6203463478881),(7, 3, -3106500568779),(6, 1, -1035801147865),(5, 3, -15503889867864),(4, 1, -5168264247560),(3, 2, -10336528495120),(2, 1, -5168464886408),(1, 1, -5168464886408),(0, 1, -5168565205832)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,81,[]⟩]
def batchB001 : List Choice := [⟨3,47,[]⟩]
def hB002P00000_2 : List Nat := [138,147,151,152,153,154,155,156,157,158,159,160,161]
def batchB002 : List Choice := [⟨5,170,(HAppend.hAppend [] hB002P00000_2)⟩]
def batchB003 : List Choice := [⟨7,42,[]⟩,⟨9,11,[]⟩,⟨11,6,[]⟩,⟨13,14,[]⟩,⟨15,8,[]⟩,⟨19,8,[]⟩]
def batchB009 : List Choice := [⟨23,7,[]⟩,⟨27,0,[]⟩,⟨31,2,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,2,[]⟩,⟨79,2,[]⟩,⟨91,0,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB009)))⟩
end NOTTKernel.R02655

namespace NOTTKernel.R02655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02655

namespace NOTTKernel.R02655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02655

namespace NOTTKernel.R02655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02655

namespace NOTTKernel.R02655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02655

namespace NOTTKernel.R02655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02655

namespace NOTTKernel.R02655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 16, 80663147821274349209505005859489118782479333790571693350368040922071524474814877178621094727806295058527890609673307317054103051221737741721772382167036119827966392381007073554082525897326845465536884083095896945287933698403751574200403296685023369830581828701547500347128101228354507960177607144770111669589536726587216019532684430724248132449056815848049297501164548536900181388140591897109237851252387093599622490323949567399009297433064300758549902445131459666104909655707060476120004631572569927267010123372718174524322843136691851313177)] 12 252655907010112766744786553583643408389)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 10, 10507793922282442196442018189312048828015833360756186501482944520131084972925667476801545207457623624212829342862576187528621352176087572085359056330273360471502831199653146947987383608465494161250537885046576458006101962912847809806026528556990266619754495333518558828747044646790048698206712094078865988934352725654123363296416030474265)] 4 816375199759),(Sparse.frame 126 [(2251799813685248, 14, 122259994762708617885727610967116789023968749297436697243306692378857547913406765007704208596651079044374314640989597809624259914488273710068209048639382995082431776951309652053627015554814638139282042560947194380735433323032463028567394655145979533167013064937270558994659913651457189527467678815591069592728009094134657585299561121087177352892845615982905420266494026828419062180665281296630536376535475928528933765574996032452048781640142231220468405562948903152982089753)] 4 816375199767),(Sparse.frame 127 [(2251799813685248, 16, 80663147821274349209505005859489118782479333790571693350368040922071524474814877178621094727806295058527890609673307317054103051221737741721772382167036119827966392381007073554082525897326845465536884083095896945287933698403751574200403296685023369830581828701547500347128101228354507960177607144770111669589536726587216019532684430724248132449056815848049297501164548536900181388140591897109237851252387093599622490323949567399009297433064300758549902445131459666104909655707060476120004631572569927267010123372718174524322843136691851313177)] 10 60237862350967590032765043636237)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 hB002P00000_2 [] 170 :=
  FilterStep.segment view sB002P00000_1 96 hB002P00000_2 [] 74 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02655

namespace NOTTKernel.R02655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R02655

namespace NOTTKernel.R02655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02655

namespace NOTTKernel.R02655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02655

namespace NOTTKernel.R02655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB009)))
end NOTTKernel.R02655

namespace NOTTKernel.R02655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,11,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02655
