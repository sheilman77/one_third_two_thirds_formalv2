import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,23,223],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011294407025,[],[[77824627325300000,4,5,6],[77824627325300000,4,6,7],[1967117575140000000000,5,7,8],[3861270052976000,12,4,7],[2615119825377000000,27,9418],[12549341140000000,1,0],[12549341140000000,1,1],[12549341140000000,1,2],[12549341140000000,1,3],[12549341140000000,1,4],[12549341140000000,1,5],[12549341140000000,1,6],[12549341140000000,1,7],[12549341140000000,1,8]]⟩
def wire : List Int := (([9,6,-15387388652285,29,0,0,0,2626414232400,-15690718952262,0,1,1,0,2625159298286,-15690718952262,1,0,1254934114,2,1,1,2625159298286,0,1,0,1254934114,3,2,1,2623904364172,0,2,2,2509868228,1,2509868228,5,2,1,2623904364172,-15690718952262,1,1,2509868228,7,3,1,2679305758751] ++ ([0,2,5,-166204183737,3,-166204183737,9,2,1,2623904364172,-15690718952262,1,1,2509868228,11,3,1,2735962087444,0,2,9,-336173169816,3,-336173169816,13,3,1,2622649430058,-15690718952262,2,9,3764802342,5,3764802342,15,4,1,2791363482023,0,3,13,-674856207860,11,-221605578316,7,-448230893088,23,4] ++ [1,840554675494,0,1,7,7355004333028,31,5,1,952612398766,0,2,23,-560288616360,15,9193755416285,39,4,1,1843148222692,0,1,7,3344630144236,47,5,1,1955205945964,0,2,39,-560288616360,15,4180787680295,55,5,1,4397139435,0,2,39,9193755416285,23,4180787680295,63,6,1,116454862707])) ++ ([0,3,55,-672346339632,47,11032506499542,31,5016945216354,75,4,1,2621394495945,0,1,11,458270365996,79,5,1,2676795890524,0,2,75,-277006972895,15,572837957495,95,6,1,838044807267,0,2,79,11032506499542,31,687405548994,111,6,1,1840638354465,0,2,79,5016945216354,47,687405548994,127,7] ++ ([1,1887271208,0,3,111,12871257582799,95,5853102752413,63,801973140493,151,5,1,1487924588637,0,1,23,-3236849565715,159,6,1,1599982311909,0,2,151,-672346339632,31,-3884219478858,183,6,1,651767052578,0,2,151,5016945216354,55,-3884219478858,191,7,1,763824775850,0,3,183,-784404062904,159,5853102752413] ++ [63,-4531589392001,223,7,1,1485414720410,0,2,159,801973140493,95,-4531589392001,255,8,1,649257184351,0,3,223,6689260288472,191,916540731992,127,-5178959305144,479,8,1,836157536059,0,1,223,5194057474808,511,9,1,0,0,2,479,7525417824531,255,5843314659159])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,479,511],29,511,-15387388652285,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2626414232400,-15690718952262,12167334786804,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,2625159298286,-15690718952262,12166079852690,[(0, 1254934114)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,479,511]⟩] [⟨2,2625159298286,0,12166079852690,[(0, 1254934114)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,479,511]⟩])) (HAppend.hAppend [⟨3,2623904364172,0,12163569984462,[(2, 2509868228),(1, 2509868228)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2623904364172,-15690718952262,12163569984462,[(1, 2509868228)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2679305758751,0,12329774168199,[(5, -166204183737),(3, -166204183737)],[7,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2623904364172,-15690718952262,15005937721629,[(1, 2509868228)],[9,11,13,15,31,47,63,75,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2735962087444,0,15455423548831,[(9, -336173169816),(3, -336173169816)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2622649430058,-15690718952262,15002172919287,[(9, 3764802342),(5, 3764802342)],[13,15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2791363482023,0,15677029127147,[(13, -674856207860),(11, -221605578316),(7, -448230893088)],[15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,840554675494,0,4974769835171,[(7, 7355004333028)],[23,31,55,63,95,127,151,159,183,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,952612398766,0,6483273710862,[(23, -560288616360),(15, 9193755416285)],[31,63,95,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,1843148222692,0,9987737571161,[(7, 3344630144236)],[39,47,55,63,111,127,183,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1955205945964,0,12498834994050,[(39, -560288616360),(15, 4180787680295)],[47,63,111,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,4397139435,0,793982154876,[(39, 9193755416285),(23, 4180787680295)],[55,63,127,183,191,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,116454862707,0,1466328494508,[(55, -672346339632),(47, 11032506499542),(31, 5016945216354)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨16,2621394495945,0,17272957633075,[(11, 458270365996)],[75,79,95,111,127,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,2676795890524,0,17549964605970,[(75, -277006972895),(15, 572837957495)],[79,95,111,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,838044807267,0,6517458106428,[(79, 11032506499542),(31, 687405548994)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1840638354465,0,13535612936814,[(79, 5016945216354),(47, 687405548994)],[111,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1887271208,0,664355354015,[(111, 12871257582799),(95, 5853102752413),(63, 801973140493)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,1487924588637,0,10992396544601,[(23, -3236849565715)],[151,159,183,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,1599982311909,0,12612958143564,[(151, -672346339632),(31, -3884219478858)],[159,191,223,255,479,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,651767052578,0,5975451328247,[(151, 5016945216354),(55, -3884219478858)],[183,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,763824775850,0,6759855391151,[(183, -784404062904),(159, 5853102752413),(63, -4531589392001)],[191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1485414720410,0,12532574947631,[(159, 801973140493),(95, -4531589392001)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,649257184351,0,5843314659159,[(223, 6689260288472),(191, 916540731992),(127, -5178959305144)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨27,836157536059,0,7525417824531,[(223, 5194057474808)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(479, 7525417824531),(255, 5843314659159)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,479]⟩
def initial : Sparse.Cells := [(28, 195, 235424680935030),(27, 36, -182847643833450),(26, 159, -781729747720917),(25, 36, -369833712926538),(24, 51, -337295845813953),(23, 9, -63625936503735),(22, 14, -159681581791642),(21, 3, -34295019799101),(20, 72, 10727933273358),(19, 22, -239990827047140),(18, 22, -121684788477776),(17, 11, -169960712305465),(16, 3, -45784579961289),(15, 28, -61987626510194),(14, 6, -21076435480548),(13, 11, -132777973160503),(12, 3, -36615593668332),(11, 11, -80643108706207),(10, 3, -24584471101956),(9, 8, -127927815085451),(8, 2, -62141155999726),(7, 3, -47159391059277),(6, 1, -31074342802205),(5, 3, -46649484101040),(4, 1, -31074342802205),(3, 2, -30767247699886),(2, 1, -15386133718171),(1, 1, -31076852670433),(0, 1, -31078107604547)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,15,[]⟩,⟨3,14,[]⟩]
def batchB002 : List Choice := [⟨5,94,[]⟩]
def batchB003 : List Choice := [⟨7,13,[]⟩,⟨9,14,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,0,[]⟩,⟨23,30,[]⟩,⟨31,4,[]⟩,⟨39,13,[]⟩,⟨47,0,[]⟩]
def batchB012 : List Choice := [⟨55,13,[]⟩,⟨63,3,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,2,[]⟩,⟨159,0,[]⟩,⟨183,1,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB012))⟩
end NOTTKernel.R05720

namespace NOTTKernel.R05720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05720

namespace NOTTKernel.R05720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05720

namespace NOTTKernel.R05720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05720

namespace NOTTKernel.R05720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05720

namespace NOTTKernel.R05720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05720

namespace NOTTKernel.R05720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05720

namespace NOTTKernel.R05720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05720

namespace NOTTKernel.R05720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB012))
end NOTTKernel.R05720

namespace NOTTKernel.R05720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,23,223],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05720
