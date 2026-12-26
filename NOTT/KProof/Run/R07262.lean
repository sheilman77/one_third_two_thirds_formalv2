import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,47,191],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10049040684631,[],[[250000000000000000,2,6,7],[250000000000000000000,26,8,20,177],[54489649590000000,1,0],[54489649590000000,1,1],[54489649590000000,1,2],[54489649590000000,1,3],[54489649590000000,1,4],[54489649590000000,1,5],[54489649590000000,1,6],[54489649590000000,1,7],[54489649590000000,1,8]]⟩
def wire : List Int := (([9,1,-41238648764303,20,0,0,0,5049040684631,0,0,1,1,1,5043591719672,0,1,0,5448964959,2,1,1,5043591719672,0,1,0,5448964959,3,2,1,5038142754713,0,2,2,10897929918,1,10897929918,5,2,1,5038142754713,0,1,1,10897929918,7,3,1,5032693789754] ++ [0,2,5,16346894877,3,16346894877,11,3,1,5032693789754,0,1,3,16346894877,15,4,1,5027244824795,0,2,11,21795859836,7,21795859836,21,3,1,5032693789754,0,1,5,16346894877,23,4,1,5027244824795,0,2,21,21795859836,7,21795859836,31,5,1,5021795859836,0,2]) ++ ([23,27244824795,15,27244824795,47,5,1,5021795859836,0,1,15,27244824795,63,6,1,5016346894877,0,2,47,32693789754,31,32693789754,95,6,1,16346894877,0,1,31,30032693789754,127,7,1,10897929918,0,2,95,38142754713,63,35038142754713,175,6,1,10016346894877,0,1,47,-29967306210246] ++ [191,7,1,10010897929918,0,2,175,38142754713,63,-34961857245287,255,8,1,5005448964959,0,2,191,40043591719672,127,-39956408280328,447,8,1,5005448964959,0,1,191,40043591719672,511,9,1,0,0,2,447,45049040684631,255,45049040684631]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,447,511],20,511,-41238648764303,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5049040684631,0,35245203423155,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,447,511]⟩] [⟨1,5043591719672,0,35239754458196,[(0, 5448964959)],[1,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,5043591719672,0,35239754458196,[(0, 5448964959)],[2,3,7,11,15,23,31,47,63,95,127,175,191,255,447,511]⟩] [⟨3,5038142754713,0,35228856528278,[(2, 10897929918),(1, 10897929918)],[3,7,11,15,23,31,47,63,95,127,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5038142754713,0,35228856528278,[(1, 10897929918)],[5,7,15,21,23,31,47,63,95,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5032693789754,0,35212509633401,[(5, 16346894877),(3, 16346894877)],[7,15,23,31,47,63,95,127,175,191,255,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5032693789754,0,35212509633401,[(3, 16346894877)],[11,15,31,47,63,95,127,175,191,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5027244824795,0,35190713773565,[(11, 21795859836),(7, 21795859836)],[15,31,47,63,95,127,175,191,255,447,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,5032693789754,0,35212509633401,[(5, 16346894877)],[21,23,31,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,5027244824795,0,35190713773565,[(21, 21795859836),(7, 21795859836)],[23,31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5021795859836,0,35163468948770,[(23, 27244824795),(15, 27244824795)],[31,63,95,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5021795859836,0,40163468948770,[(15, 27244824795)],[47,63,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5016346894877,0,40130775159016,[(47, 32693789754),(31, 32693789754)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,16346894877,0,5130775159016,[(31, 30032693789754)],[95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,10897929918,0,5092632404303,[(95, 38142754713),(63, 35038142754713)],[127,255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,10016346894877,0,85130775159016,[(47, -29967306210246)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,10010897929918,0,85092632404303,[(175, 38142754713),(63, -34961857245287)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5005448964959,0,45049040684631,[(191, 40043591719672),(127, -39956408280328)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨18,5005448964959,0,45049040684631,[(191, 40043591719672)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 45049040684631),(255, 45049040684631)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,447]⟩
def initial : Sparse.Cells := [(19, 61, 324399834189972),(18, 19, -659807234489801),(17, 42, -1763784413082718),(16, 19, -1420635477163569),(15, 5, -355621102500820),(14, 23, -184979788145373),(13, 9, -100117984501476),(12, 14, -575739087002296),(11, 5, -205784571449590),(10, 9, -370412228609262),(9, 4, -164736636458852),(8, 1, -41205954974549),(7, 5, -205920795573565),(6, 2, -82411909949098),(5, 3, -123617864923647),(4, 1, -41222301869426),(3, 2, -82444603738852),(2, 1, -41233199799344),(1, 1, -41233199799344),(0, 1, -41238648764303)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,12,[]⟩,⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,9,[]⟩,⟨7,7,[]⟩,⟨11,6,[]⟩,⟨15,5,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩]
def batchB012 : List Choice := [⟨95,4,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R07262

namespace NOTTKernel.R07262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07262

namespace NOTTKernel.R07262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07262

namespace NOTTKernel.R07262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07262

namespace NOTTKernel.R07262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07262

namespace NOTTKernel.R07262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07262

namespace NOTTKernel.R07262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R07262

namespace NOTTKernel.R07262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,47,191],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07262
