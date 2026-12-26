import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003708366691,[],[[279991388982000000,0,2,3],[325030005343500000,0,3,4],[372710112913400000,0,4,5],[2232146942820000000,1,6],[5297666700000000,1,0],[5297666700000000,1,1],[5297666700000000,1,2],[5297666700000000,1,3],[5297666700000000,1,4],[5297666700000000,1,5]]⟩
def wire : List Int := (([7,2,-5144212889955,21,0,0,0,226393294302,0,0,1,1,0,225863527632,0,1,0,529766670,2,1,1,225863527632,0,1,0,529766670,3,2,1,225333760962,0,2,2,1059533340,1,1059533340,5,2,1,225333760962,0,1,1,1059533340,7,3,1,224803994292] ++ [0,2,5,1589300010,3,1589300010,9,2,1,225333760962,0,1,1,2800973423160,11,3,1,224803994292,0,2,9,1589300010,3,2801503189830,13,3,1,224803994292,0,2,9,1589300010,5,1589300010,15,4,1,224274227622,0,3,13,2119066680,11,2119066680,7,2119066680,18,2]) ++ ([1,225333760962,0,1,2,3251359586775,19,3,1,224803994292,0,2,18,1589300010,3,3251889353445,23,4,1,224274227622,0,2,19,2119066680,7,3252419120115,27,4,1,224274227622,0,2,19,2802032956500,11,2119066680,31,5,1,223744460952,0,3,27,2648833350,23,2648833350,15,2648833350] ++ ([39,4,1,224274227622,0,1,7,3729220195814,47,5,1,223744460952,0,2,39,2648833350,15,3729749962484,55,5,1,223744460952,0,2,39,3252948886785,23,2648833350,63,6,1,223214694282,0,3,55,3178600020,47,3178600020,31,3178600020,111,6,1,529766670,0,1,47,1339288165692] ++ [127,7,1,0,0,2,111,3708366690,63,1562502859974])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,111,127],21,127,-5144212889955,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,226393294302,0,1573627960044,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,111,127]⟩] [⟨1,225863527632,0,1573098193374,[(0, 529766670)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,111,127]⟩]) (HAppend.hAppend [⟨2,225863527632,0,1573098193374,[(0, 529766670)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,111,127]⟩] [⟨3,225333760962,0,1572038660034,[(2, 1059533340),(1, 1059533340)],[3,7,11,15,19,23,27,31,39,47,55,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,225333760962,0,1572038660034,[(1, 1059533340)],[5,7,13,15,23,31,39,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,224803994292,0,1570449360024,[(5, 1589300010),(3, 1589300010)],[7,15,23,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,225333760962,0,1572038660034,[(1, 2800973423160)],[9,11,13,15,27,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,224803994292,0,1570449360024,[(9, 1589300010),(3, 2801503189830)],[11,15,27,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,224803994292,0,1570449360024,[(9, 1589300010),(5, 1589300010)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,224274227622,0,1568330293344,[(13, 2119066680),(11, 2119066680),(7, 2119066680)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,225333760962,0,1572038660034,[(2, 3251359586775)],[18,19,23,27,31,55,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,224803994292,0,1570449360024,[(18, 1589300010),(3, 3251889353445)],[19,23,27,31,55,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,224274227622,0,1568330293344,[(19, 2119066680),(7, 3252419120115)],[23,31,55,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,224274227622,0,1568330293344,[(19, 2802032956500),(11, 2119066680)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,223744460952,0,1565681459994,[(27, 2648833350),(23, 2648833350),(15, 2648833350)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,224274227622,0,1345645365732,[(7, 3729220195814)],[39,47,55,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,223744460952,0,1342996532382,[(39, 2648833350),(15, 3729749962484)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,223744460952,0,1565681459994,[(39, 3252948886785),(23, 2648833350)],[55,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,223214694282,0,1562502859974,[(55, 3178600020),(47, 3178600020),(31, 3178600020)],[63,127]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨19,529766670,0,3708366690,[(47, 1339288165692)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(111, 3708366690),(63, 1562502859974)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,111]⟩
def initial : Sparse.Cells := [(20, 51, 17532013577747),(19, 11, 10431007513411),(18, 40, -55439900368214),(17, 9, -5792393640828),(16, 11, -4301162309201),(15, 3, -4235442282363),(14, 20, -45473488418985),(13, 6, -4283107840305),(12, 6, -11331691018920),(11, 3, -5672202709500),(10, 1, -1892323536510),(9, 8, -29911666226760),(8, 2, -7482154690050),(7, 3, -7023361200345),(6, 1, -2342709700125),(5, 3, -15423102869805),(4, 1, -5142623589945),(3, 2, -10285247179890),(2, 1, -5143683123285),(1, 1, -5143683123285),(0, 1, -5144212889955)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,44,[]⟩,⟨3,22,[]⟩]
def batchB002 : List Choice := [⟨5,40,[]⟩,⟨7,12,[]⟩,⟨9,21,[]⟩,⟨11,10,[]⟩]
def batchB006 : List Choice := [⟨13,10,[]⟩,⟨15,4,[]⟩,⟨18,3,[]⟩,⟨19,2,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R02146

namespace NOTTKernel.R02146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02146

namespace NOTTKernel.R02146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02146

namespace NOTTKernel.R02146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02146

namespace NOTTKernel.R02146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02146

namespace NOTTKernel.R02146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02146

namespace NOTTKernel.R02146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02146

namespace NOTTKernel.R02146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R02146

namespace NOTTKernel.R02146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02146
