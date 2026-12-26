import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨2162160000000000,21623619545413966080,[1,1,1,2,1,3,2,5,1,4,9,3,8,7,24,4,13,11,48],[[919966620676567464000000,0,3,4],[37340156625427656000000,0,5,6],[385575933922130952000000,15],[4815427158038296800000000,1,6],[2885064877094400000000,1,0],[2885064877094400000000,1,1],[2885064877094400000000,1,2],[2885064877094400000000,1,3],[2885064877094400000000,1,4],[2885064877094400000000,1,5],[1,33,5,0,11567278017663928560000000000],[1,34,5,1,11567278017663928560000000000],[1,33,7,0,11567278017663928560000000000],[1,34,7,1,3855759339221309520000000000],[1,33,15,0,11567278017663928560000000000],[1,34,15,1,2313455603532785712000000000],[1,33,21,0,11567278017663928560000000000],[1,34,21,1,11567278017663928560000000000],[1,33,23,0,23134556035327857120000000000],[1,34,23,1,5783639008831964280000000000],[1,33,31,0,34701834052991785680000000000],[1,34,31,1,3855759339221309520000000000],[1,33,39,0,11567278017663928560000000000],[1,34,39,1,3855759339221309520000000000],[1,33,47,0,23134556035327857120000000000],[1,34,47,1,2891819504415982140000000000],[1,33,55,0,34701834052991785680000000000],[1,34,55,1,4957404864713112240000000000],[1,33,63,0,92538224141311428480000000000],[1,34,63,1,3855759339221309520000000000],[1,33,87,0,23134556035327857120000000000],[1,34,87,1,5783639008831964280000000000],[1,33,95,0,57836390088319642800000000000],[1,34,95,1,4448953083716895600000000000],[1,33,119,0,57836390088319642800000000000],[1,34,119,1,5257853644392694800000000000],[1,33,127,0,208211004317950714080000000000],[1,34,127,1,4337729256623973210000000000]]⟩
def wire : List Int := (([7,7,-1563883349108,19,0,0,0,223514335077,0,0,1,1,0,223380900693,0,1,0,133434384,2,1,0,223380900693,0,1,0,133434384,3,2,1,223247466309,0,2,2,266868768,1,266868768,5,2,1,223247466309,-5349871433041,1,1,266868768,7,3,1,223114031925] ++ [-1783290477681,2,5,400303152,3,400303152,11,3,1,223114031925,0,1,3,400303152,15,4,1,222980597541,-1069974286609,2,11,533737536,7,533737536,21,3,1,223114031925,-5349871433041,1,5,4255250178631,23,4,1,222980597541,-2674935716521,2,21,533737536,7,4255383613015,31,5,1,222847163157,-1783290477681,2]) ++ ([23,667171920,15,667171920,39,4,1,222980597541,-1783290477681,1,7,533737536,47,5,1,222847163157,-1337467858261,2,39,667171920,15,667171920,55,5,1,222847163157,-2292802042732,2,39,4255517047399,23,667171920,63,6,1,222713728773,-1783290477681,3,55,800606304,47,800606304,31,800606304,87,5,1,266868768] ++ [-2674935716521,1,23,1286267040956,95,6,1,133434384,-2057642858862,2,87,800606304,31,1508980769729,119,6,1,133434384,-2431759742292,2,87,800606304,55,1336282372638,127,7,1,0,-2006201787391,3,119,934040688,95,934040688,63,1558996101411]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,87,95,119,127],19,127,-1563883349108,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,223514335077,0,1511916326177,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,87,95,119,127]⟩] [⟨1,223380900693,0,1511782891793,[(0, 133434384)],[1,3,5,7,11,15,21,23,31,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,223380900693,0,1511782891793,[(0, 133434384)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩] [⟨3,223247466309,0,1511516023025,[(2, 266868768),(1, 266868768)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,223247466309,-5349871433041,1511516023025,[(1, 266868768)],[5,7,15,21,23,31,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,223114031925,-1783290477681,1511115719873,[(5, 400303152),(3, 400303152)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,223114031925,0,1511115719873,[(3, 400303152)],[11,15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,222980597541,-1069974286609,1510581982337,[(11, 533737536),(7, 533737536)],[15,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,223114031925,-5349871433041,1288535425484,[(5, 4255250178631)],[21,23,31,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,222980597541,-2674935716521,1288001687948,[(21, 533737536),(7, 4255383613015)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,222847163157,-1783290477681,1509914810417,[(23, 667171920),(15, 667171920)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,222980597541,-1783290477681,1560463879635,[(7, 533737536)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,222847163157,-1337467858261,1559796707715,[(39, 667171920),(15, 667171920)],[47,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,222847163157,-2292802042732,1337216413326,[(39, 4255517047399),(23, 667171920)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,222713728773,-1783290477681,1558996101411,[(55, 800606304),(47, 800606304),(31, 800606304)],[63,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨15,266868768,-2674935716521,1734646992,[(23, 1286267040956)],[87,95,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,133434384,-2057642858862,934040688,[(87, 800606304),(31, 1508980769729)],[95,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨17,133434384,-2431759742292,934040688,[(87, 800606304),(55, 1336282372638)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,0,-2006201787391,0,[(119, 934040688),(95, 934040688),(63, 1558996101411)],[127]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(18, 48, 27061027769317),(17, 11, 17372869808055),(16, 13, 5711406834023),(15, 4, 5214528778584),(14, 24, -33461572283131),(13, 7, 2801161995793),(12, 8, -23194797532872),(11, 3, -10037518448847),(10, 9, -13087151297345),(9, 4, 69460614760),(8, 1, -2658104300366),(7, 5, -13162616459385),(6, 2, -3126165485608),(5, 3, -10039119661455),(4, 1, -6913354478997),(3, 2, -3126966091912),(2, 1, -1563749914724),(1, 1, -1563749914724),(0, 1, -1563883349108)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,18,[]⟩]
def hB001P00000_1 : List Nat := [1,2,31,32,33,61,62,63,64,81]
def hB001P00000_2 : List Nat := [97,98,99,100,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,131,136,144]
def batchB001 : List Choice := [⟨5,145,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨7,14,[6]⟩,⟨11,11,[2,8]⟩,⟨15,13,[1,2,10]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,6,[]⟩,⟨47,3,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R08512

namespace NOTTKernel.R08512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08512

namespace NOTTKernel.R08512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08512

namespace NOTTKernel.R08512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08512

namespace NOTTKernel.R08512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08512

namespace NOTTKernel.R08512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 14, 416827893006404990199176599115295803166653059964714243032247900390543970783515820222101834430748529383308917825309593428968317539174034618599234054354298594210489558993774986143719946919981612169391133676690213412656491795991112645638966166907010641887992798631076193402755625095587837548341477527227203163644587319127826444622544641253952231076440142537452582565777607577614420223822373411575982533337111195889032275528159276483811852292081897685010)] 6 1694039735598594053)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 14, 416827893006404990199176599115295803166653059964714243032247900390543970783515820222101834430748529383308917825309593428968317539174034618599234054354298594210489558993774986143719946919981612169391133676690213412656491795991112645638966166907010641887992798631076193402755625095587837548341477527227203163644587319127826444622544641253952231076440142537452582565777607577614420223822373411575982533337111195889032275528159276483811852292081897685010)] 4 403890546703)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 145 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 49 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08512

namespace NOTTKernel.R08512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R08512

namespace NOTTKernel.R08512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08512

namespace NOTTKernel.R08512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R08512

namespace NOTTKernel.R08512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08512
