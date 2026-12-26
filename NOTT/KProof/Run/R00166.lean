import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,0,15],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003142888189,[],[[180339579867400000,0,1,2],[198938582862400000,0,2,3],[367211486740500000,0,3,4],[233279027504800000,0,4,5],[2028370449480000000,1,5],[5238146980000000,1,0],[5238146980000000,1,1],[5238146980000000,1,2],[5238146980000000,1,3],[5238146980000000,1,4]]⟩
def wire : List Int := (([6,3,-4773787896303,22,0,0,0,205456118438,0,0,1,1,1,204932303740,0,1,0,523814698,2,1,1,204932303740,0,1,0,523814698,3,2,1,204408489042,0,2,2,1047629396,1,1047629396,5,2,1,204408489042,0,1,1,1804443428070,7,3,1,203884674344] ++ [0,2,5,1571444094,3,1571444094,9,2,1,204408489042,0,1,1,1990433458020,11,3,1,203884674344,0,2,9,1571444094,3,1990957272718,13,3,1,203884674344,0,2,9,1804967242768,5,1571444094,15,4,1,203360859646,0,3,13,2095258792,11,2095258792,7,2095258792,16,1]) ++ ([1,204932303740,0,1,0,3672638682103,17,2,1,204408489042,0,2,16,1047629396,1,3673162496801,18,2,1,204408489042,0,2,16,1047629396,2,3673162496801,19,3,1,203884674344,0,3,18,1571444094,17,1571444094,3,3673686311499,21,3,1,203884674344,0,2,17,1804967242768,5,3673686311499] ++ ([23,4,1,203360859646,0,3,21,2095258792,19,2095258792,7,3674210126197,25,3,1,203884674344,0,2,17,1990957272718,9,1571444094,27,4,1,203360859646,0,3,25,2095258792,19,1991481087416,11,2095258792,29,4,1,203360859646,0,3,25,1805491057466,21,2095258792,13,2095258792,31,5] ++ [1,202837044948,0,4,29,2619073490,27,2619073490,23,2619073490,15,2619073490,47,5,1,523814698,0,1,15,3346975499788,63,6,1,0,0,2,47,3142888188,31,1217022269688])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,47,63],22,63,-4773787896303,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,205456118438,0,1224879490158,[],[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,47,63]⟩] [⟨1,204932303740,0,1224355675460,[(0, 523814698)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,47,63]⟩]) (HAppend.hAppend [⟨2,204932303740,0,1224355675460,[(0, 523814698)],[2,3,7,11,15,18,19,23,27,31,47,63]⟩] [⟨3,204408489042,0,1223308046064,[(2, 1047629396),(1, 1047629396)],[3,7,11,15,19,23,27,31,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,204408489042,0,1223308046064,[(1, 1804443428070)],[5,7,13,15,21,23,29,31,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,203884674344,0,1221736601970,[(5, 1571444094),(3, 1571444094)],[7,15,23,31,47,63]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,204408489042,0,1223308046064,[(1, 1990433458020)],[9,11,13,15,25,27,29,31,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,203884674344,0,1221736601970,[(9, 1571444094),(3, 1990957272718)],[11,15,27,31,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,203884674344,0,1221736601970,[(9, 1804967242768),(5, 1571444094)],[13,15,29,31,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,203360859646,0,1219641343178,[(13, 2095258792),(11, 2095258792),(7, 2095258792)],[15,31,47,63]⟩] (HAppend.hAppend [⟨10,204932303740,0,1224355675460,[(0, 3672638682103)],[16,17,18,19,21,23,25,27,29,31,63]⟩] [⟨11,204408489042,0,1223308046064,[(16, 1047629396),(1, 3673162496801)],[17,19,21,23,25,27,29,31,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,204408489042,0,1223308046064,[(16, 1047629396),(2, 3673162496801)],[18,19,23,27,31,63]⟩] [⟨13,203884674344,0,1221736601970,[(18, 1571444094),(17, 1571444094),(3, 3673686311499)],[19,23,27,31,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,203884674344,0,1221736601970,[(17, 1804967242768),(5, 3673686311499)],[21,23,29,31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,203360859646,0,1219641343178,[(21, 2095258792),(19, 2095258792),(7, 3674210126197)],[23,31,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,203884674344,0,1221736601970,[(17, 1990957272718),(9, 1571444094)],[25,27,29,31,63]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,203360859646,0,1219641343178,[(25, 2095258792),(19, 1991481087416),(11, 2095258792)],[27,31,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,203360859646,0,1219641343178,[(25, 1805491057466),(21, 2095258792),(13, 2095258792)],[29,31,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,202837044948,0,1217022269688,[(29, 2619073490),(27, 2619073490),(23, 2619073490),(15, 2619073490)],[31,63]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,523814698,0,3142888188,[(15, 3346975499788)],[47,63]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(47, 3142888188),(31, 1217022269688)],[63]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,47]⟩
def initial : Sparse.Cells := [(21, 48, 18705468811657),(20, 8, 1995136714238),(19, 40, -31995701795605),(18, 8, 2596886046329),(17, 12, -3973048109148),(16, 3, -999547803663),(15, 12, -5943635388320),(14, 3, 2114596973892),(13, 6, -6591180844260),(12, 2, -2200203169608),(11, 2, -2200203169608),(10, 1, -1101149214200),(9, 8, -24780667284066),(8, 2, -3945112590258),(7, 3, -8343777538473),(6, 1, -2782830623585),(5, 3, -12508539225671),(4, 1, -2968820653535),(3, 2, -9544432904418),(2, 1, -4773264081605),(1, 1, -4773264081605),(0, 1, -4773787896303)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,59,[58]⟩]
def batchB001 : List Choice := [⟨2,41,[38]⟩,⟨3,22,[19]⟩,⟨5,11,[10]⟩,⟨7,7,[4]⟩]
def batchB005 : List Choice := [⟨9,13,[]⟩,⟨11,7,[]⟩,⟨13,4,[]⟩,⟨15,2,[1]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB005))⟩
end NOTTKernel.R00166

namespace NOTTKernel.R00166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00166

namespace NOTTKernel.R00166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00166

namespace NOTTKernel.R00166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00166

namespace NOTTKernel.R00166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00166

namespace NOTTKernel.R00166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00166

namespace NOTTKernel.R00166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00166

namespace NOTTKernel.R00166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB005))
end NOTTKernel.R00166

namespace NOTTKernel.R00166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,0,15],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00166
