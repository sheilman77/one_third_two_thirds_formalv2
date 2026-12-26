import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,23,87],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003521737624,[],[[348752593946600000,0,2,3],[600138877428700000,0,3,4],[9319333191400000,0,4,5],[4183321715360000000,1,7],[4402172030000000,1,0],[4402172030000000,1,1],[4402172030000000,1,2],[4402172030000000,1,3],[4402172030000000,1,4],[4402172030000000,1,5],[4402172030000000,1,6]]⟩
def wire : List Int := (([8,2,-7129655539877,28,0,0,0,421413691957,0,0,1,1,0,420973474754,0,1,0,440217203,2,1,1,420973474754,0,1,0,440217203,3,2,1,420533257551,0,2,2,880434406,1,880434406,5,2,1,420533257551,0,1,1,880434406,7,3,1,420093040348] ++ ([0,2,5,1320651609,3,1320651609,9,2,1,420533257551,0,1,1,3488406373872,11,3,1,420093040348,0,2,9,1320651609,3,3488846591075,13,3,1,420093040348,0,2,9,1320651609,5,1320651609,15,4,1,419652823145,0,3,13,1760868812,11,1760868812,7,1760868812,19,3] ++ [1,420093040348,0,1,3,6002709425896,23,4,1,419652823145,0,2,19,1760868812,7,6003149643099,27,4,1,419652823145,0,2,19,3489286808278,11,1760868812,31,5,1,419212605942,0,3,27,2201086015,23,2201086015,15,2201086015,37,3,1,420093040348,0,1,5,94513983523,39,4])) ++ ([1,419652823145,0,2,37,1760868812,7,94954200726,45,4,1,419652823145,0,2,37,1760868812,13,94954200726,47,5,1,419212605942,0,3,45,2201086015,39,2201086015,15,95394417929,55,5,1,419212605942,0,2,39,6003589860302,23,2201086015,63,6,1,418772388739,0,3,55,2641303218] ++ ([47,2641303218,31,2641303218,87,5,1,419212605942,0,1,23,2201086015,95,6,1,418772388739,0,2,87,2641303218,31,2641303218,119,6,1,418772388739,0,2,87,2641303218,55,2641303218,127,7,1,418332171536,0,3,119,3081520421,95,3081520421,63,3081520421,215,6,1,880434406] ++ [0,1,87,2509993029216,223,7,1,440217203,0,2,215,3081520421,95,2928325200752,247,7,1,440217203,0,2,215,3081520421,119,2928325200752,255,8,1,0,0,3,247,3521737624,223,3521737624,127,3346657372288])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,215,223,247,255],28,255,-7129655539877,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,421413691957,0,2941091499639,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,420973474754,0,2940651282436,[(0, 440217203)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,215,223,247,255]⟩] [⟨2,420973474754,0,2940651282436,[(0, 440217203)],[2,3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend [⟨3,420533257551,0,2939770848030,[(2, 880434406),(1, 880434406)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,420533257551,0,2939770848030,[(1, 880434406)],[5,7,13,15,23,31,37,39,45,47,55,63,87,95,119,127,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,420093040348,0,2938450196421,[(5, 1320651609),(3, 1320651609)],[7,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,420533257551,0,2939770848030,[(1, 3488406373872)],[9,11,13,15,27,31,45,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,420093040348,0,2938450196421,[(9, 1320651609),(3, 3488846591075)],[11,15,27,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,420093040348,0,2938450196421,[(9, 1320651609),(5, 1320651609)],[13,15,31,45,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,419652823145,0,2936689327609,[(13, 1760868812),(11, 1760868812),(7, 1760868812)],[15,31,47,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,420093040348,0,2520558242088,[(3, 6002709425896)],[19,23,27,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,419652823145,0,2518797373276,[(19, 1760868812),(7, 6003149643099)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,419652823145,0,2936689327609,[(19, 3489286808278),(11, 1760868812)],[27,31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,419212605942,0,2934488241594,[(27, 2201086015),(23, 2201086015),(15, 2201086015)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,420093040348,0,3356342150754,[(5, 94513983523)],[37,39,45,47,55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,419652823145,0,3354581281942,[(37, 1760868812),(7, 94954200726)],[39,47,55,63,119,127,247,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨16,419652823145,0,3354581281942,[(37, 1760868812),(13, 94954200726)],[45,47,63,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,419212605942,0,3352380195927,[(45, 2201086015),(39, 2201086015),(15, 95394417929)],[47,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,419212605942,0,2934488241594,[(39, 6003589860302),(23, 2201086015)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,418772388739,0,3349738892709,[(55, 2641303218),(47, 2641303218),(31, 2641303218)],[63,127,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,419212605942,0,2516596287261,[(23, 2201086015)],[87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,418772388739,0,2931846938376,[(87, 2641303218),(31, 2641303218)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,418772388739,0,2931846938376,[(87, 2641303218),(55, 2641303218)],[119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,418332171536,0,3346657372288,[(119, 3081520421),(95, 3081520421),(63, 3081520421)],[127,255]⟩] (List.replicate 87 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,880434406,0,6603258045,[(87, 2509993029216)],[215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,440217203,0,3521737624,[(215, 3081520421),(95, 2928325200752)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,440217203,0,3521737624,[(215, 3081520421),(119, 2928325200752)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(247, 3521737624),(223, 3521737624),(127, 3346657372288)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(27, 126, 83300850197965),(26, 19, 32660070488066),(25, 28, 13943481066272),(24, 5, 6941647608355),(23, 79, -227854155435453),(22, 14, -15293537532922),(21, 23, -60365053761484),(20, 5, -5608317537725),(19, 42, -152439004254306),(18, 9, -9722198240249),(17, 15, -88010254551440),(16, 3, -17608654168333),(15, 4, -28128240143732),(14, 1, -7033820904745),(13, 18, -54817486197773),(12, 5, -6185859593331),(11, 5, -5619322967800),(10, 2, -2251250924744),(9, 8, -43051923184912),(8, 2, -10766502533852),(7, 3, -10918464891579),(6, 1, -3640808948802),(5, 3, -21381042709977),(4, 1, -7128334888268),(3, 2, -14256669776536),(2, 1, -7129215322674),(1, 1, -7129215322674),(0, 1, -7129655539877)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,50,[]⟩,⟨3,25,[]⟩]
def batchB002 : List Choice := [⟨5,71,[]⟩,⟨7,18,[]⟩]
def batchB004 : List Choice := [⟨9,14,[]⟩,⟨11,6,[]⟩,⟨13,22,[]⟩,⟨15,8,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,17,[]⟩,⟨39,8,[]⟩,⟨45,8,[]⟩]
def batchB015 : List Choice := [⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 batchB015))⟩
end NOTTKernel.R02454

namespace NOTTKernel.R02454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02454

namespace NOTTKernel.R02454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02454

namespace NOTTKernel.R02454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02454

namespace NOTTKernel.R02454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02454

namespace NOTTKernel.R02454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02454

namespace NOTTKernel.R02454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02454

namespace NOTTKernel.R02454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02454

namespace NOTTKernel.R02454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 passB015))
end NOTTKernel.R02454

namespace NOTTKernel.R02454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,23,87],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02454
