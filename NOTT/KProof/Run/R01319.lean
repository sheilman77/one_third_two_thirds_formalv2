import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,15],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002152213903,[],[[265690525268300000,0,1,2],[543703435664500000,0,2,3],[160427105767900000,0,5,6],[15089466649650000000,25,6,20,157],[3074591290000000,1,0],[3074591290000000,1,1],[3074591290000000,1,2],[3074591290000000,1,3],[3074591290000000,1,4],[3074591290000000,1,5],[3074591290000000,1,6]]⟩
def wire : List Int := (([7,4,-5616875040098,16,0,0,0,303941546896,0,0,1,1,1,303634087767,0,1,0,307459129,2,1,1,303634087767,0,1,0,307459129,3,2,1,303326628638,0,2,2,614918258,1,614918258,5,2,1,303326628638,0,1,1,2657520170941,7,3,1,303019169509] ++ [0,2,5,922377387,3,922377387,9,2,1,303326628638,0,1,1,5437649274903,11,3,1,303019169509,0,2,9,922377387,3,5437956734032,13,3,1,303019169509,0,2,9,2657827630070,5,922377387,15,4,1,302711710380,0,3,13,1229836516,11,1229836516,7,1229836516,23,4]) ++ ([1,302711710380,0,1,7,1229836516,31,5,1,302404251251,0,2,23,1537295645,15,1537295645,63,6,1,302096792122,0,1,31,1844754774,79,5,1,614918258,0,1,15,3114755018289,95,6,1,307459129,0,2,79,1844754774,31,3416851810411,127,7,1,0,0,2] ++ [95,2152213903,63,2114677544854]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,79,95,127],16,127,-5616875040098,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,303941546896,0,2121134186563,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,79,95,127]⟩] (HAppend.hAppend [⟨1,303634087767,0,2120826727434,[(0, 307459129)],[1,3,5,7,9,11,13,15,23,31,63,79,95,127]⟩] [⟨2,303634087767,0,2120826727434,[(0, 307459129)],[2,3,7,11,15,23,31,63,79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,303326628638,0,2120211809176,[(2, 614918258),(1, 614918258)],[3,7,11,15,23,31,63,79,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,303326628638,0,2120211809176,[(1, 2657520170941)],[5,7,13,15,23,31,63,79,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,303019169509,0,2119289431789,[(5, 922377387),(3, 922377387)],[7,15,23,31,63,79,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,303326628638,0,2120211809176,[(1, 5437649274903)],[9,11,13,15,31,63,79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,303019169509,0,2119289431789,[(9, 922377387),(3, 5437956734032)],[11,15,31,63,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,303019169509,0,2119289431789,[(9, 2657827630070),(5, 922377387)],[13,15,31,63,79,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,302711710380,0,2118059595273,[(13, 1229836516),(11, 1229836516),(7, 1229836516)],[15,31,63,79,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,302711710380,0,2118059595273,[(7, 1229836516)],[23,31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,302404251251,0,2116522299628,[(23, 1537295645),(15, 1537295645)],[31,63,95,127]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,302096792122,0,2114677544854,[(31, 1844754774)],[63,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,614918258,0,3996968677,[(15, 3114755018289)],[79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,307459129,0,2152213903,[(79, 1844754774),(31, 3416851810411)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,0,0,[(95, 2152213903),(63, 2114677544854)],[127]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,79,95]⟩
def initial : Sparse.Cells := [(15, 30, 11930982558293),(14, 19, 17967481445709),(13, 8, 9726489740477),(12, 11, -29338843944967),(11, 11, -29359136247481),(10, 3, -14184496093741),(9, 8, -15191550405835),(8, 2, -479215708637),(7, 3, -533987786037),(6, 1, -178918306066),(5, 3, -14188185603289),(4, 1, -2959047410028),(3, 2, -11231905325422),(2, 1, -5616567580969),(1, 1, -5616567580969),(0, 1, -5616875040098)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,46,[]⟩]
def hB001P00000_1 : List Nat := [1,46,48,72,74,75,88,96]
def hB001P00000_2 : List Nat := [100,106,109]
def batchB001 : List Choice := [⟨2,110,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,37,[14,27,36]⟩,⟨5,23,[22]⟩,⟨7,27,[1,14,17,23,26]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩]
def batchB008 : List Choice := [⟨15,3,[]⟩,⟨23,7,[6]⟩,⟨31,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R01319

namespace NOTTKernel.R01319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01319

namespace NOTTKernel.R01319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01319

namespace NOTTKernel.R01319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01319

namespace NOTTKernel.R01319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01319

namespace NOTTKernel.R01319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 11, 77487112902125868157069067022272434448643602565674252687866355288074315772302342354289903229445579118167217837111183914495565291424398088002217546557481727672447241675028581683787192229679025470166180424700794104055560913237138199019567953515459995420407882455462484535309777750807236875741952131353576619836395751169886010587779136853437931846053298191)] 8 9522579054656653480695810)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 2, 3680693036934077196497737842822310658322724099490606357989030420495)] 1 63),(Sparse.frame 127 [(281474976710656, 11, 77487112902125868157069067022272434448643602565674252687866355288074315772302342354289903229445579118167217837111183914495565291424398088002217546557481727672447241675028581683787192229679025470166180424700794104055560913237138199019567953515459995420407882455462484535309777750807236875741952131353576619836395751169886010587779136853437931846053298191)] 5 1108574105270283)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 110 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 14 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01319

namespace NOTTKernel.R01319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01319

namespace NOTTKernel.R01319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01319

namespace NOTTKernel.R01319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01319

namespace NOTTKernel.R01319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB008))
end NOTTKernel.R01319

namespace NOTTKernel.R01319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,15],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01319
