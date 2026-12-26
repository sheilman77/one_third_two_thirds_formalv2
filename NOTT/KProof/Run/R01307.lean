import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,95],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009334762439,[],[[277632358880300000,3,3,4,3],[180591910279900000,2,5,6],[835514616795000000000,5,6,7],[138816179440150000000,25,7,20,173],[11668453050000000,1,0],[11668453050000000,1,1],[11668453050000000,1,2],[11668453050000000,1,3],[11668453050000000,1,4],[11668453050000000,1,5],[11668453050000000,1,6],[11668453050000000,1,7]]⟩
def wire : List Int := (([8,4,-20443268000888,18,0,0,0,2785658351242,0,0,1,1,1,3042689599696,0,1,0,-257031248454,2,1,1,2784491505937,0,1,0,1166845305,3,2,1,3041522754391,0,2,2,-514062496908,1,2333690610,5,2,1,3041522754391,0,1,1,2333690610,7,3,1,3040355909086] ++ [0,2,5,3500535915,3,3500535915,9,2,1,7001071830,0,1,1,6071377055732,11,3,1,5834226525,0,2,9,3500535915,3,9107065583598,13,3,1,5834226525,0,2,9,3500535915,5,9107065583598,15,4,1,4667381220,0,3,13,4667381220,11,4667381220,7,12142754111464,23,4]) ++ ([1,5815512652584,0,1,7,-11100626973992,31,5,1,3615338741513,0,2,23,11000869555355,15,-18053356801465,55,5,1,2202507601681,0,1,23,18065025254515,63,6,1,2333690610,0,2,55,13201043466426,31,21678030305418,95,6,1,5554980868216,0,1,31,-11637852760218,127,7,1,1941975817313,0,2] ++ [95,25291035356321,63,-13577494886921,223,7,1,3613005050903,0,1,95,13593830721191,255,8,1,0,0,2,223,28904040407224,127,15535806538504]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,223,255],18,255,-20443268000888,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2785658351242,0,11405498879949,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,223,255]⟩] [⟨1,3042689599696,0,11662530128403,[(0, -257031248454)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,2784491505937,0,14180655623446,[(0, 1166845305)],[2,3,7,11,15,23,31,55,63,95,127,223,255]⟩] [⟨3,3041522754391,0,14694718120354,[(2, -514062496908),(1, 2333690610)],[3,7,11,15,23,31,55,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3041522754391,0,14694718120354,[(1, 2333690610)],[5,7,13,15,23,31,55,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3040355909086,0,17725739267000,[(5, 3500535915),(3, 3500535915)],[7,15,23,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,7001071830,0,5591153072671,[(1, 6071377055732)],[9,11,13,15,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5834226525,0,5587652536756,[(9, 3500535915),(3, 9107065583598)],[11,15,31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5834226525,0,5587652536756,[(9, 3500535915),(5, 9107065583598)],[13,15,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4667381220,0,5582985155536,[(13, 4667381220),(11, 4667381220),(7, 12142754111464)],[15,31,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5815512652584,0,33224380372524,[(7, -11100626973992)],[23,31,55,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3615338741513,0,23636341957001,[(23, 11000869555355),(15, -18053356801465)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,2202507601681,0,15159355118009,[(23, 18065025254515)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2333690610,0,1958311651583,[(55, 13201043466426),(31, 21678030305418)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,5554980868216,0,40826841894825,[(31, -11637852760218)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,1941975817313,0,15535806538504,[(95, 25291035356321),(63, -13577494886921)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨16,3613005050903,0,28904040407224,[(95, 13593830721191)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(223, 28904040407224),(127, 15535806538504)],[255]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,223]⟩
def initial : Sparse.Cells := [(17, 36, 32850145832911),(16, 11, -275723697515407),(15, 25, -397765764593746),(14, 11, -425255835448508),(13, 14, -60626389647875),(12, 3, -41448398320641),(11, 11, -297239455086110),(10, 3, -95643474084186),(9, 8, -90171735256269),(8, 2, -26216321632829),(7, 3, -38065419701722),(6, 1, -14628922193610),(5, 3, -62341593162210),(4, 1, -20697965558732),(3, 2, -41654129211223),(2, 1, -20442101155583),(1, 1, -20700299249342),(0, 1, -20443268000888)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,72,[]⟩,⟨2,22,[]⟩]
def batchB002 : List Choice := [⟨3,12,[]⟩,⟨5,12,[]⟩,⟨7,2,[]⟩,⟨9,42,[]⟩,⟨11,11,[]⟩,⟨13,11,[]⟩]
def batchB008 : List Choice := [⟨15,6,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R01307

namespace NOTTKernel.R01307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01307

namespace NOTTKernel.R01307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01307

namespace NOTTKernel.R01307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01307

namespace NOTTKernel.R01307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01307

namespace NOTTKernel.R01307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01307

namespace NOTTKernel.R01307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01307

namespace NOTTKernel.R01307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB008))
end NOTTKernel.R01307

namespace NOTTKernel.R01307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,95],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01307
