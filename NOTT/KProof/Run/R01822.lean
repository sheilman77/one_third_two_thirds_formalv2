import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,9],5)
def packet : Insertion.Rows.Replay.Packet := ⟨120120000000000,1201441190802052200,[1,1,1,2,1,3,1,3,2,8,3,11,3,14,1,4,3,15,26,40],[[42426102551128296000000,0,2,3],[27940949913244368000000,0,3,4],[14402999522223312000000,0,5,6],[21903838860103200000000,1,5],[160985813248260000000000,1,6],[33527942658101892000000,23],[344558288474400000000,1,0],[344558288474400000000,1,1],[344558288474400000000,1,2],[344558288474400000000,1,3],[344558288474400000000,1,4],[1,33,11,0,1005838279743056760000000000],[1,34,11,1,335279426581018920000000000],[1,33,13,1,1341117706324075680000000000],[1,34,13,0,670558853162037840000000000],[1,33,15,1,335279426581018920000000000],[1,34,15,0,41909928322627365000000000],[1,33,31,1,335279426581018920000000000],[1,34,31,0,30479947871001720000000000],[1,33,63,1,335279426581018920000000000],[1,34,63,0,23948530470072780000000000],[1,33,75,0,1005838279743056760000000000],[1,34,75,1,251459569935764190000000000],[1,33,77,1,1341117706324075680000000000],[1,34,77,0,447039235441358560000000000],[1,33,79,1,670558853162037840000000000],[1,34,79,0,44703923544135856000000000],[1,33,95,1,1005838279743056760000000000],[1,34,95,0,38686087682425260000000000],[1,33,127,1,1341117706324075680000000000],[1,34,127,0,33527942658101892000000000]]⟩
def wire : List Int := (([7,5,-3618905880748,20,0,0,0,153690012946,0,0,1,1,0,153403167884,0,1,0,286845062,2,1,0,153403167884,0,1,0,286845062,3,2,0,153116322822,0,2,2,573690124,1,573690124,5,2,1,153116322822,0,1,1,573690124,7,3,1,152829477760] ++ [0,2,5,860535186,3,860535186,9,2,1,153116322822,0,1,1,3532550259482,11,3,1,152829477760,-2791204017491,2,9,860535186,3,3532837104544,13,3,1,152829477760,5582408034982,2,9,860535186,5,860535186,15,4,1,152542632698,348900502186,3,13,1147380248,11,1147380248,7,1147380248,23,4]) ++ ([1,152542632698,0,1,7,2327233786612,31,5,1,152255787636,253745819771,2,23,1434225310,15,1434225310,55,5,1,134307668612,0,1,23,91174820430,63,6,1,134020823550,199371715535,2,55,1721070372,31,109409784516,73,3,1,19095499272,0,1,9,1601113379926,75,4,1,18808654210,-2093403013119,2] ++ [73,1147380248,11,1735134203476,77,4,1,18808654210,3721605356654,2,73,1147380248,13,1735134203476,79,5,1,18521809148,372160535665,3,77,1434225310,75,1434225310,15,1869155027026,95,6,1,18234964086,322062002018,2,79,1721070372,31,2003175850576,127,7,1,0,279120401749,2,95,127644748602,63,938145764850]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127],20,127,-3618905880748,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,153690012946,0,1051858225296,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127]⟩] [⟨1,153403167884,0,1051571380234,[(0, 286845062)],[1,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127]⟩]) (HAppend.hAppend [⟨2,153403167884,0,1051571380234,[(0, 286845062)],[2,3,7,11,15,23,31,55,63,75,79,95,127]⟩] [⟨3,153116322822,0,1050997690110,[(2, 573690124),(1, 573690124)],[3,7,11,15,23,31,55,63,75,79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,153116322822,0,1050997690110,[(1, 573690124)],[5,7,13,15,23,31,55,63,77,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,152829477760,0,1050137154924,[(5, 860535186),(3, 860535186)],[7,15,23,31,55,63,79,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,153116322822,0,1050997690110,[(1, 3532550259482)],[9,11,13,15,31,63,73,75,77,79,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,152829477760,-2791204017491,1050137154924,[(9, 860535186),(3, 3532837104544)],[11,15,31,63,75,79,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,152829477760,5582408034982,1050137154924,[(9, 860535186),(5, 860535186)],[13,15,31,63,77,79,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,152542632698,348900502186,1048989774676,[(13, 1147380248),(11, 1147380248),(7, 1147380248)],[15,31,63,79,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,152542632698,0,1031041655652,[(7, 2327233786612)],[23,31,55,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,152255787636,253745819771,1047555549366,[(23, 1434225310),(15, 1434225310)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,134307668612,0,939866835222,[(23, 91174820430)],[55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,134020823550,199371715535,938145764850,[(55, 1721070372),(31, 109409784516)],[63,127]⟩]) (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨14,19095499272,0,131947424532,[(9, 1601113379926)],[73,75,77,79,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,18808654210,-2093403013119,130800044284,[(73, 1147380248),(11, 1735134203476)],[75,79,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨16,18808654210,3721605356654,130800044284,[(73, 1147380248),(13, 1735134203476)],[77,79,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,18521809148,372160535665,129365818974,[(77, 1434225310),(75, 1434225310),(15, 1869155027026)],[79,95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,18234964086,322062002018,127644748602,[(79, 1721070372),(31, 2003175850576)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,279120401749,0,[(95, 127644748602),(63, 938145764850)],[127]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,55,63,73,75,77,79,95]⟩
def initial : Sparse.Cells := [(19, 40, 17894697211928),(18, 26, 19692816548568),(17, 15, 13495331875633),(16, 3, 12448883409490),(15, 4, -1907642181132),(14, 1, 1515044603722),(13, 14, -18250923508194),(12, 3, -3596328610002),(11, 11, -15863265738993),(10, 3, -3869853071292),(9, 8, -12009189146104),(8, 2, 7462423018570),(7, 3, -8629236775527),(6, 1, -86068776204),(5, 3, -10851554431128),(4, 1, -3618045345562),(3, 2, -7236090691124),(2, 1, -3618619035686),(1, 1, -3618619035686),(0, 1, -3618905880748)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,56,[1,32,52,55]⟩]
def batchB001 : List Choice := [⟨7,56,[1,15,21,25,28,29,31,37,38,48,49,52,54,55]⟩,⟨9,8,[]⟩]
def hB003P00000_1 : List Nat := [1,2,3,15,17,18,19,32,33,35,36,37,38,39,47,53,54,59,60,62,63,64,65,66,67,75,81,82,87,88,90,91,92,93,94,95]
def batchB003 : List Choice := [⟨11,99,(HAppend.hAppend hB003P00000_1 [])⟩]
def batchB004 : List Choice := [⟨13,0,[]⟩,⟨15,4,[3]⟩,⟨23,7,[3,6]⟩,⟨31,3,[2]⟩,⟨55,5,[1,4]⟩,⟨63,2,[1]⟩,⟨73,0,[]⟩,⟨75,5,[1,2]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R01822

namespace NOTTKernel.R01822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01822

namespace NOTTKernel.R01822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01822

namespace NOTTKernel.R01822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01822

namespace NOTTKernel.R01822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01822

namespace NOTTKernel.R01822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01822

namespace NOTTKernel.R01822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 8, 851291685523887580513194481490992097499478376970574685717195370409071283799053497313608969250762459651121345815961383155671874519116626735100344325284941936258414024978290739273909914526319726482104867046480253161490771890421529202695547757241794416659)] 5 1319955249264651)]
theorem rootB003 : Sparse.beginGate view 11 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 120 [(281474976710656, 4, 648461371012228469724690944929189175012177931996613918847014579476319208040401541508239528291914535951310614460717639321763859)] 2 161867),(Sparse.frame 121 [(2251799813685248, 4, 41396459089043388129563554095868289803452603397240011068046928478201694444089298671928863534610495314745526714713679973256451324641299)] 1 79)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  FilterStep.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 [] [] 99 :=
  FilterStep.segment view sB003P00000_1 96 [] [] 3 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01822

namespace NOTTKernel.R01822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R01822

namespace NOTTKernel.R01822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01822

namespace NOTTKernel.R01822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB004))
end NOTTKernel.R01822

namespace NOTTKernel.R01822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,9],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01822
