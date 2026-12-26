import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,11],4)
def packet : Insertion.Rows.Replay.Packet := ⟨146520000000000,1465437970005546240,[1,1,1,2,1,3,1,3,2,8,2,5,5,18,3,11,8,37],[[17300720489460012000000,0,1,2],[81344200148993232000000,0,2,3],[3912922885593348000000,0,4,5],[598663819987596000000000,1,5],[9494871110709138000000000,11,1],[396616675910400000000,1,0],[396616675910400000000,1,1],[396616675910400000000,1,2],[396616675910400000000,1,3],[396616675910400000000,1,4],[1,33,1,1,9494871110709138000000000],[1,34,1,1,370299973317656382000000000],[1,33,3,1,9494871110709138000000000],[1,34,3,0,4747435555354569000000000],[1,33,5,1,9494871110709138000000000],[1,34,5,0,9494871110709138000000000],[1,33,7,1,18989742221418276000000000],[1,34,7,0,6329914073806092000000000],[1,33,9,1,9494871110709138000000000],[1,34,9,0,9494871110709138000000000],[1,33,11,1,18989742221418276000000000],[1,34,11,0,6329914073806092000000000],[1,33,13,1,18989742221418276000000000],[1,34,13,0,9494871110709138000000000],[1,33,15,1,56969226664254828000000000],[1,34,15,0,7121153333031853500000000],[1,33,19,1,9494871110709138000000000],[1,34,19,0,4747435555354569000000000],[1,33,23,1,28484613332127414000000000],[1,34,23,0,5696922666425482800000000],[1,33,27,1,28484613332127414000000000],[1,34,27,0,5696922666425482800000000],[1,33,31,1,113938453328509656000000000],[1,34,31,0,6329914073806092000000000],[1,33,43,1,18989742221418276000000000],[1,34,43,0,6329914073806092000000000],[1,33,47,1,75958968885673104000000000],[1,34,47,0,6905360807788464000000000],[1,33,59,1,47474355553545690000000000],[1,34,59,0,5934294444193211250000000],[1,33,63,1,237371777767728450000000000],[1,34,63,0,6415453453181850000000000]]⟩
def wire : List Int := (([6,4,-5348871970855,18,0,0,0,409941921490,0,0,1,1,1,409671230338,-2527299845193,1,0,270691152,2,1,1,409671230338,0,1,0,270691152,3,2,1,409400539186,32401280066,2,2,541382304,1,541382304,5,2,1,409400539186,64802560133,1,1,1181316736485,7,3,1,409129848034] ++ [43201706755,2,5,812073456,3,812073456,9,2,1,409400539186,64802560133,1,1,5552288594220,11,3,1,409129848034,43201706755,2,9,812073456,3,5552559285372,13,3,1,409129848034,64802560133,2,9,1181587427637,5,812073456,15,4,1,408859156882,48601920099,3,13,1082764608,11,1082764608,7,1082764608,19,3]) ++ ([1,409129848034,32401280066,1,3,812073456,23,4,1,408859156882,38881536079,2,19,1082764608,7,1082764608,27,4,1,408859156882,38881536079,2,19,5552829976524,11,1082764608,31,5,1,408588465730,43201706755,3,27,1353455760,23,1353455760,15,1353455760,43,4,1,541382304,43201706755,1,11,1901411116919,47,5] ++ [1,270691152,47129134642,2,43,1353455760,15,2309999582649,59,5,1,270691152,40501600083,2,43,1353455760,27,2042942328650,63,6,1,0,43785513603,3,59,1624146912,47,1624146912,31,2451530794380]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,43,47,59,63],18,63,-5348871970855,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,409941921490,0,2314330641081,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,43,47,59,63]⟩] [⟨1,409671230338,-2527299845193,2314059949929,[(0, 270691152)],[1,3,5,7,9,11,13,15,19,23,27,31,43,47,59,63]⟩]) (HAppend.hAppend [⟨2,409671230338,0,2314059949929,[(0, 270691152)],[2,3,7,11,15,19,23,27,31,43,47,59,63]⟩] [⟨3,409400539186,32401280066,2313518567625,[(2, 541382304),(1, 541382304)],[3,7,11,15,19,23,27,31,43,47,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,409400539186,64802560133,2313518567625,[(1, 1181316736485)],[5,7,13,15,23,31,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,409129848034,43201706755,2312706494169,[(5, 812073456),(3, 812073456)],[7,15,23,31,47,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,409400539186,64802560133,1905200793047,[(1, 5552288594220)],[9,11,13,15,27,31,43,47,59,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,409129848034,43201706755,1904388719591,[(9, 812073456),(3, 5552559285372)],[11,15,27,31,43,47,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,409129848034,64802560133,2312706494169,[(9, 1181587427637),(5, 812073456)],[13,15,31,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,408859156882,48601920099,2311623729561,[(13, 1082764608),(11, 1082764608),(7, 1082764608)],[15,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,409129848034,32401280066,2453967014748,[(3, 812073456)],[19,23,27,31,59,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,408859156882,38881536079,2452884250140,[(19, 1082764608),(7, 1082764608)],[23,31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,408859156882,38881536079,2044566475562,[(19, 5552829976524),(11, 1082764608)],[27,31,59,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,408588465730,43201706755,2451530794380,[(27, 1353455760),(23, 1353455760),(15, 1353455760)],[31,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨14,541382304,43201706755,2977602672,[(11, 1901411116919)],[43,47,59,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,270691152,47129134642,1624146912,[(43, 1353455760),(15, 2309999582649)],[47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨16,270691152,40501600083,1624146912,[(43, 1353455760),(27, 2042942328650)],[59,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,0,43785513603,0,[(59, 1624146912),(47, 1624146912),(31, 2451530794380)],[63]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,43,47,59]⟩
def initial : Sparse.Cells := [(17, 37, 29606891819883),(16, 8, 17888427088775),(15, 11, 8300203459737),(14, 3, 6447336634941),(13, 18, -40740151818792),(12, 5, 1222318443300),(11, 5, -25355642262099),(10, 2, -10629693087754),(9, 8, -16631190203681),(8, 2, -2651592607342),(7, 3, 743103284184),(6, 1, 268489874650),(5, 3, -14731362997383),(4, 1, -4102481983085),(3, 2, -10631317234666),(2, 1, -5348601279703),(1, 1, -7875901124896),(0, 1, -5348871970855)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,62,[28,29,41,50,51]⟩,⟨2,29,[21]⟩]
def batchB002 : List Choice := [⟨3,14,[6]⟩,⟨5,18,[1,8,15]⟩,⟨7,14,[1,2,11]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,6,[]⟩,⟨23,2,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R00693

namespace NOTTKernel.R00693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00693

namespace NOTTKernel.R00693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00693

namespace NOTTKernel.R00693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00693

namespace NOTTKernel.R00693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00693

namespace NOTTKernel.R00693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00693

namespace NOTTKernel.R00693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R00693

namespace NOTTKernel.R00693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,11],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00693
