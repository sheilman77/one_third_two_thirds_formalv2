import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,3],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012312162896,[],[[142962109245800000,2,5,6],[33747930042750000,7,6,7],[188298240540450000000,25,7,20,173],[15390203620000000,1,0],[15390203620000000,1,1],[15390203620000000,1,2],[15390203620000000,1,3],[15390203620000000,1,4],[15390203620000000,1,5],[15390203620000000,1,6],[15390203620000000,1,7]]⟩
def wire : List Int := (([8,4,-28920067907712,26,0,0,0,3778276973704,0,0,1,1,1,3776737953342,0,1,0,1539020362,2,1,1,3776737953342,0,1,0,1539020362,3,2,1,4614003734193,0,2,2,-1674531561702,1,-1674531561702,5,2,1,3775198932980,0,1,1,3078040724,7,3,1,4612464713831] ++ ([0,2,5,-2511797342553,3,4617061086,9,2,1,3775198932980,0,1,1,3078040724,11,3,1,4612464713831,0,2,9,-2511797342553,3,4617061086,13,3,1,3773659912618,0,2,9,4617061086,5,4617061086,15,4,1,4610925693469,0,3,13,-3349063123404,11,6156081448,7,6156081448,23,4] ++ [1,4610925693469,0,1,7,6156081448,31,5,1,4609386673107,0,2,23,7695101810,15,7695101810,55,5,1,1750144488191,0,1,23,14303906026390,63,6,1,1748605467829,0,2,55,9234122172,31,17164687231668,95,6,1,3253492032174,0,1,31,8135367845598,127,7,1,392710826896,0,2])) ++ ([95,20025468436946,63,9491262486531,131,3,1,4221292907297,0,1,3,1178132480688,135,4,1,4219753886935,0,2,131,6156081448,7,1570843307584,139,4,1,4219753886935,0,2,131,6156081448,11,1570843307584,143,5,1,4218214866573,0,3,139,7695101810,135,7695101810,15,1963554134480,151,5,1,4218214866573] ++ ([0,2,135,7695101810,23,1963554134480,159,6,1,4216675846211,0,3,151,9234122172,143,9234122172,31,2356264961376,183,6,1,1357433661295,0,2,151,17164687231668,55,2356264961376,191,7,1,1355894640933,0,3,183,10773142534,159,20025468436946,63,2748975788272,223,7,1,2860781205278,0,2,159,9491262486531] ++ [95,2748975788272,255,8,1,0,0,3,223,22886249642224,191,10847157127464,127,3141686615168])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,131,135,139,143,151,159,183,191,223,255],26,255,-28920067907712,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3778276973704,0,24445065050242,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,131,135,139,143,151,159,183,191,223,255]⟩] (HAppend.hAppend [⟨1,3776737953342,0,24443526029880,[(0, 1539020362)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,131,135,139,143,151,159,183,191,223,255]⟩] [⟨2,3776737953342,0,25282330831093,[(0, 1539020362)],[2,3,7,11,15,23,31,55,63,95,127,131,135,139,143,151,159,183,191,223,255]⟩])) (HAppend.hAppend [⟨3,4614003734193,0,26956862392795,[(2, -1674531561702),(1, -1674531561702)],[3,7,11,15,23,31,55,63,95,127,131,135,139,143,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3775198932980,0,24440447989156,[(1, 3078040724)],[5,7,13,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4612464713831,0,26952245331709,[(5, -2511797342553),(3, 4617061086)],[7,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3775198932980,0,26460885372859,[(1, 3078040724)],[9,11,13,15,31,63,95,127,139,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4612464713831,0,29811487516625,[(9, -2511797342553),(3, 4617061086)],[11,15,31,63,95,127,139,143,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3773659912618,0,26456268311773,[(9, 4617061086),(5, 4617061086)],[13,15,31,63,95,127,143,159,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4610925693469,0,29805331435177,[(13, -3349063123404),(11, 6156081448),(7, 6156081448)],[15,31,63,95,127,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4610925693469,0,26946089250261,[(7, 6156081448)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,4609386673107,0,29797636333367,[(23, 7695101810),(15, 7695101810)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨12,1750144488191,0,12642183223871,[(23, 14303906026390)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1748605467829,0,12632949101699,[(55, 9234122172),(31, 17164687231668)],[63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,3253492032174,0,23167155052114,[(31, 8135367845598)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨15,392710826896,0,3141686615168,[(95, 20025468436946),(63, 9491262486531)],[127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,4221292907297,0,28036468684924,[(3, 1178132480688)],[131,135,139,143,151,159,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,4219753886935,0,28030312603476,[(131, 6156081448),(7, 1570843307584)],[135,143,151,159,183,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,4219753886935,0,30889554788392,[(131, 6156081448),(11, 1570843307584)],[139,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,4218214866573,0,30881859686582,[(139, 7695101810),(135, 7695101810),(15, 1963554134480)],[143,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,4218214866573,0,28022617501666,[(135, 7695101810),(23, 1963554134480)],[151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,4216675846211,0,30872625564410,[(151, 9234122172),(143, 9234122172),(31, 2356264961376)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,1357433661295,0,10857930269998,[(151, 17164687231668),(55, 2356264961376)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1355894640933,0,10847157127464,[(183, 10773142534),(159, 20025468436946),(63, 2748975788272)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,2860781205278,0,22886249642224,[(159, 9491262486531),(95, 2748975788272)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 22886249642224),(191, 10847157127464),(127, 3141686615168)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,131,135,139,143,151,159,183,191,223]⟩
def initial : Sparse.Cells := [(25, 135, 160166726287858),(24, 48, -948010520417065),(23, 62, -638856534875924),(22, 11, -138653333528593),(21, 37, -1076722864531003),(20, 8, -233365677624468),(19, 18, -527324040797864),(18, 5, -146709148816191),(17, 5, -146709148816191),(16, 2, -58829855936728),(15, 25, -102572108527873),(14, 11, -252703101558701),(13, 14, -203026834587012),(12, 3, -49673948641597),(11, 11, -342192147860279),(10, 3, -92585666720767),(9, 8, -249691127259422),(8, 2, -57821667571080),(7, 3, -92604134965111),(6, 1, -28915450846626),(5, 3, -92604134965111),(4, 1, -28915450846626),(3, 2, -61186120898104),(2, 1, -28918528887350),(1, 1, -28918528887350),(0, 1, -28920067907712)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,6,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨55,5,[3]⟩,⟨63,3,[2]⟩,⟨95,0,[]⟩,⟨127,2,[1]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,1,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01296

namespace NOTTKernel.R01296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01296

namespace NOTTKernel.R01296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01296

namespace NOTTKernel.R01296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01296

namespace NOTTKernel.R01296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01296

namespace NOTTKernel.R01296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01296

namespace NOTTKernel.R01296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,3],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01296
