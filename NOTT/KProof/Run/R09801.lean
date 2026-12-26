import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004355517323,[],[[412555565482900000,0,1,2],[286076808160600000,0,3,4],[280449482001400000,0,4,5],[2099073631040000000,1,5],[7259195540000000,1,0],[7259195540000000,1,1],[7259195540000000,1,2],[7259195540000000,1,3],[7259195540000000,1,4]]⟩
def wire : List Int := (([6,7,-4827939401015,17,0,0,0,213536960874,0,0,1,1,0,212811041320,0,1,0,725919554,2,1,0,212811041320,0,1,0,725919554,3,2,1,212085121766,0,2,2,1451839108,1,1451839108,5,2,1,212085121766,0,1,1,4127007493937,7,3,1,211359202212] ++ [0,2,5,2177758662,3,2177758662,13,3,1,211359202212,0,1,5,2177758662,15,4,1,210633282658,0,2,13,2903678216,7,2903678216,19,3,1,211359202212,0,1,3,2862945840268,23,4,1,210633282658,0,2,19,2903678216,7,2863671759822,31,5,1,209907363104,0,2]) ++ ([23,3629597770,15,3629597770,37,3,1,2177758662,0,1,5,3434216909326,39,4,1,1451839108,0,2,37,2903678216,7,3644124272430,45,4,1,1451839108,0,2,37,2903678216,13,3644124272430,47,5,1,725919554,0,3,45,3629597770,39,3629597770,15,3854031635534,55,5,1,725919554] ++ [0,2,39,2864397679376,23,1049536815520,63,6,1,0,0,3,55,4355517324,47,4355517324,31,1259444178624]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,37,39,45,47,55,63],17,63,-4827939401015,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,213536960874,0,1270332971934,[],[0,1,2,3,5,7,13,15,19,23,31,37,39,45,47,55,63]⟩] (HAppend.hAppend [⟨1,212811041320,0,1269607052380,[(0, 725919554)],[1,3,5,7,13,15,19,23,31,37,39,45,47,55,63]⟩] [⟨2,212811041320,0,1269607052380,[(0, 725919554)],[2,3,7,15,19,23,31,39,47,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,212085121766,0,1268155213272,[(2, 1451839108),(1, 1451839108)],[3,7,15,19,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,212085121766,0,1268155213272,[(1, 4127007493937)],[5,7,13,15,23,31,37,39,45,47,55,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,211359202212,0,1265977454610,[(5, 2177758662),(3, 2177758662)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨6,211359202212,0,1265977454610,[(5, 2177758662)],[13,15,31,45,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,210633282658,0,1263073776394,[(13, 2903678216),(7, 2903678216)],[15,31,47,63]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨8,211359202212,0,1056796011060,[(3, 2862945840268)],[19,23,31,55,63]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,210633282658,0,1053892332844,[(19, 2903678216),(7, 2863671759822)],[23,31,55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,209907363104,0,1259444178624,[(23, 3629597770),(15, 3629597770)],[31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,2177758662,0,10888793310,[(5, 3434216909326)],[37,39,45,47,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,1451839108,0,7985115094,[(37, 2903678216),(7, 3644124272430)],[39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,1451839108,0,7985115094,[(37, 2903678216),(13, 3644124272430)],[45,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,725919554,0,4355517324,[(45, 3629597770),(39, 3629597770),(15, 3854031635534)],[47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,725919554,0,4355517324,[(39, 2864397679376),(23, 1049536815520)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,0,0,0,[(55, 4355517324),(47, 4355517324),(31, 1259444178624)],[63]⟩])))))).toArray,[3,5,7,13,15,19,23,31,37,39,45,47,55]⟩
def initial : Sparse.Cells := [(16, 28, 22513562272760),(15, 9, 14355361251652),(14, 10, 13413396681164),(13, 2, 5683010643586),(12, 4, 3324091421064),(11, 1, 2734010921802),(10, 9, -16672948096828),(9, 5, -5674004964516),(8, 2, -3925631604170),(7, 4, -11031609512242),(6, 1, -698028228862),(5, 3, -10345195996244),(4, 1, -700205987524),(3, 2, -9651523284706),(2, 1, -4827213481461),(1, 1, -4827213481461),(0, 1, -4827939401015)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,20,21,23,24,26,27,31,32,34,40,44,45,48,49,51,52,56,57,59,60,64,65,67,73,74,76,77,79,80,83,84,86,87,91,92,93,95,96]
def hB000P00000_2 : List Nat := [97,99,104,105]
def batchB000 : List Choice := [⟨3,106,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,10,[]⟩,⟨7,18,[6,7,9,10,12,13,16,17]⟩,⟨13,7,[5,6]⟩,⟨15,9,[1,3,4,6,7,8]⟩,⟨19,5,[1]⟩,⟨23,2,[]⟩,⟨31,2,[1]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R09801

namespace NOTTKernel.R09801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09801

namespace NOTTKernel.R09801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09801

namespace NOTTKernel.R09801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09801

namespace NOTTKernel.R09801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 10, 1581950112826205593718270444163530118379989374175309464458801898316028919249237751822105870070764739379464314171708748747494566090454211094155306154038479840959618845888461769083058700330845216578267638978888556973875551217092752782314748621926401773354255175030261316441587848138753115979224314165090077924775133200)] 6 1117297491138590723)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(140737488355328, 2, 1479956289375364890851648324540912423718907264385400501062172688)] 1 31),(Sparse.frame 127 [(140737488355328, 10, 1581950112826205593718270444163530118379989374175309464458801898316028919249237751822105870070764739379464314171708748747494566090454211094155306154038479840959618845888461769083058700330845216578267638978888556973875551217092752782314748621926401773354255175030261316441587848138753115979224314165090077924775133200)] 3 130070547)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 106 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 10 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09801

namespace NOTTKernel.R09801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09801

namespace NOTTKernel.R09801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09801

namespace NOTTKernel.R09801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R09801

namespace NOTTKernel.R09801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09801
