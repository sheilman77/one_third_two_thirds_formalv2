import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,7,3,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002322057962,[],[[66301112212700000,0,1,2],[210740218449700000,0,3,4],[341183903355300000,0,4,5],[342395133230700000,0,5,6],[147891247340000,7,4,5],[3191835227850000000,1,6],[6015540256300000,4,5,6],[3317225660000000,1,0],[3317225660000000,1,1],[3317225660000000,1,2],[3317225660000000,1,3],[3317225660000000,1,4],[3317225660000000,1,5]]⟩
def wire : List Int := (([7,7,-5855316023056,23,0,0,0,321173858178,0,0,1,1,0,320842135612,0,1,0,331722566,2,1,0,320842135612,0,1,0,331722566,3,2,1,328565563306,0,2,2,-15446855388,1,-15446855388,5,2,1,320510413046,0,1,1,663674567259,7,3,1,332613154047] ++ [0,2,5,-36308223003,3,-12142772223,13,3,1,320178690480,0,1,5,995167698,15,4,1,332281431481,0,2,13,-48410964004,7,1326890264,23,4,1,313816469795,0,1,7,2182588921505,31,5,1,313484747229,0,2,23,1658612830,15,93983421260,35,3,1,278488249605,0,1]) ++ ([3,3562070974656,39,4,1,282535840346,0,2,35,-16190362964,7,3612148288357,47,5,1,282204117780,0,2,39,1658612830,15,3662225602058,55,5,1,263739156094,0,2,39,2201385605757,23,250386568505,63,6,1,263407433528,0,3,55,1990335396,47,112780105512,31,300463882206,71,4,1,69205720519] ++ ([0,1,7,4477581066419,79,5,1,68873997953,0,2,71,1658612830,15,4740988499947,87,5,1,50409036267,0,2,71,2201385605757,23,4740988499947,95,6,1,50077313701,0,3,87,1990335396,79,112780105512,31,5004395933475,103,5,1,19128406818,0,2,71,3662225602058,39,1317037167640,111,6] ++ [1,18796684252,0,3,103,1990335396,79,3712302915759,47,1580444601168,119,6,1,331722566,0,3,103,2220182290009,87,300463882206,55,1580444601168,127,7,1,0,0,4,119,2322057962,111,131576789764,95,350541195907,63,1843852034696])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,71,79,87,95,103,111,119,127],23,127,-5855316023056,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,321173858178,0,2212368323381,[],[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,71,79,87,95,103,111,119,127]⟩] [⟨1,320842135612,0,2212036600815,[(0, 331722566)],[1,3,5,7,13,15,23,31,35,39,47,55,63,71,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,320842135612,0,2212036600815,[(0, 331722566)],[2,3,7,15,23,31,35,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨3,328565563306,0,2227483456203,[(2, -15446855388),(1, -15446855388)],[3,7,15,23,31,35,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,320510413046,0,2190883541856,[(1, 663674567259)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,332613154047,0,2239626228426,[(5, -36308223003),(3, -12142772223)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,320178690480,0,2189888374158,[(5, 995167698)],[13,15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,332281431481,0,2238299338162,[(13, -48410964004),(7, 1326890264)],[15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,313816469795,0,1833153227635,[(7, 2182588921505)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,313484747229,0,2144315916902,[(23, 1658612830),(15, 93983421260)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,278488249605,0,1434413929836,[(3, 3562070974656)],[35,39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,282535840346,0,1450604292800,[(35, -16190362964),(7, 3612148288357)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,282204117780,0,1712021390932,[(39, 1658612830),(15, 3662225602058)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,263739156094,0,1582766659130,[(39, 2201385605757),(23, 250386568505)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,263407433528,0,1843852034696,[(55, 1990335396),(47, 112780105512),(31, 300463882206)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,69205720519,0,464979914249,[(7, 4477581066419)],[71,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,68873997953,0,463321301419,[(71, 1658612830),(15, 4740988499947)],[79,95,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,50409036267,0,302785940168,[(71, 2201385605757),(23, 4740988499947)],[87,95,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,50077313701,0,350541195907,[(87, 1990335396),(79, 112780105512),(31, 5004395933475)],[95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,19128406818,0,133567125160,[(71, 3662225602058),(39, 1317037167640)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,18796684252,0,131576789764,[(103, 1990335396),(79, 3712302915759),(47, 1580444601168)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,331722566,0,2322057962,[(103, 2220182290009),(87, 300463882206),(55, 1580444601168)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,0,0,0,[(119, 2322057962),(111, 131576789764),(95, 350541195907),(63, 1843852034696)],[127]⟩]))))))).toArray,[3,5,7,13,15,23,31,35,39,47,55,63,71,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(22, 90, 51972897852336),(21, 22, 32743983724764),(20, 24, 18238121818833),(19, 8, 3206417995458),(18, 20, 3544071299643),(17, 6, 6822100656012),(16, 7, -6818603446082),(15, 3, -3560022613179),(14, 24, -57025479971248),(13, 8, -9492333349358),(12, 9, -18375737234536),(11, 5, -10805422035737),(10, 2, -4616720362444),(9, 7, -32291600195572),(8, 3, -10444999047921),(7, 4, -22227510671181),(6, 1, -5190314565533),(5, 3, -16992765812436),(4, 1, -5191309733231),(3, 2, -11740862311756),(2, 1, -5854984300490),(1, 1, -5854984300490),(0, 1, -5855316023056)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,61,[29,33,42,46,48,60]⟩]
def batchB001 : List Choice := [⟨5,72,[28,36,38,41,43,47,49,52,58,62,67]⟩]
def batchB002 : List Choice := [⟨7,31,[14,18,25,30]⟩,⟨13,53,[1,13,17,18,21,22,24,28,32,33,36,37,40,41,43,44,46,47,50,51]⟩]
def batchB004 : List Choice := [⟨15,29,[1,5,7,8,11,14,15,17,18,20,21,24,25]⟩,⟨23,12,[6,8,11]⟩,⟨31,10,[1,5,6,8,9]⟩,⟨35,10,[1]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,2,[1]⟩,⟨71,8,[4,5]⟩,⟨79,3,[1,2]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R09937

namespace NOTTKernel.R09937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09937

namespace NOTTKernel.R09937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09937

namespace NOTTKernel.R09937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09937

namespace NOTTKernel.R09937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09937

namespace NOTTKernel.R09937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09937

namespace NOTTKernel.R09937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09937

namespace NOTTKernel.R09937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09937

namespace NOTTKernel.R09937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R09937

namespace NOTTKernel.R09937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,7,3,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09937
