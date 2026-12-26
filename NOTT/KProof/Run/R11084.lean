import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,7,15,15,31,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1226858886861700000000000,[],[[8509881095610965235671900000,2,5,6],[5222570736288903476432810000,8,6,7],[429943207009300000,24,7,1214711769170000,9492800247880647],[15183897114625000000000000000,1,0],[15183897114625000000000000000,1,1],[15183897114625000000000000000,1,2],[15183897114625000000000000000,1,3],[15183897114625000000000000000,1,4],[15183897114625000000000000000,1,5],[15183897114625000000000000000,1,6],[15183897114625000000000000000,1,7]]⟩
def wire : List Int := (([8,0,-21826081678793,19,0,0,1,4399432070093,0,0,1,1,1,4386932070093,0,1,0,12500000000,3,2,1,4374432070093,0,1,1,25000000000,7,3,1,4361932070093,0,1,3,37500000000,15,4,1,4349432070093,0,1,7,50000000000,31,5,1,4336932070093,0,1] ++ [15,62500000000,47,5,1,2935796210279,0,1,15,7068179299070,63,6,1,2923296210279,0,2,47,75000000000,31,8481815158884,95,6,1,1426135859814,0,1,31,17464777261674,127,7,1,12500000000,0,2,95,9895451018698,63,20375573471953,129,2,1,4374432070093,0,1,1,25000000000,131,3]) ++ ([1,4361932070093,0,2,129,37500000000,3,37500000000,135,4,1,4349432070093,0,2,131,50000000000,7,50000000000,143,5,1,4336932070093,0,2,135,62500000000,15,62500000000,159,6,1,4324432070093,0,2,143,75000000000,31,75000000000,175,6,1,2923296210279,0,2,143,8481815158884,47,75000000000] ++ [191,7,1,2910796210279,0,3,175,87500000000,159,9895451018698,63,87500000000,223,7,1,1413635859814,0,2,159,20375573471953,95,87500000000,255,8,1,0,0,3,223,11309086878512,191,23286369682232,127,100000000000]))
def view : Image := ⟨[0,1,3,7,15,31,47,63,95,127,129,131,135,143,159,175,191,223,255],19,255,-21826081678793,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4399432070093,0,27647728280372,[],[0,1,3,7,15,31,47,63,95,127,129,131,135,143,159,175,191,223,255]⟩] [⟨1,4386932070093,0,27635228280372,[(0, 12500000000)],[1,3,7,15,31,47,63,95,127,129,131,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨2,4374432070093,0,27610228280372,[(1, 25000000000)],[3,7,15,31,47,63,95,127,131,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨3,4361932070093,0,27572728280372,[(3, 37500000000)],[7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨4,4349432070093,0,27522728280372,[(7, 50000000000)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4336932070093,0,27460228280372,[(15, 62500000000)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨6,2935796210279,0,20550573471953,[(15, 7068179299070)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2923296210279,0,20475573471953,[(47, 75000000000),(31, 8481815158884)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,1426135859814,0,9995451018698,[(31, 17464777261674)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,12500000000,0,100000000000,[(95, 9895451018698),(63, 20375573471953)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,4374432070093,0,31909660350465,[(1, 25000000000)],[129,131,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,4361932070093,0,31872160350465,[(129, 37500000000),(3, 37500000000)],[131,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,4349432070093,0,31822160350465,[(131, 50000000000),(7, 50000000000)],[135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,4336932070093,0,31759660350465,[(135, 62500000000),(15, 62500000000)],[143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4324432070093,0,31684660350465,[(143, 75000000000),(31, 75000000000)],[159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,2923296210279,0,23373869682232,[(143, 8481815158884),(47, 75000000000)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2910796210279,0,23286369682232,[(175, 87500000000),(159, 9895451018698),(63, 87500000000)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,1413635859814,0,11309086878512,[(159, 20375573471953),(95, 87500000000)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 11309086878512),(191, 23286369682232),(127, 100000000000)],[255]⟩]))))))).toArray,[0,1,3,7,15,31,47,63,95,127,129,131,135,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(18, 21, 203694945992924),(17, 6, -10026345451319),(16, 12, -152627790659466),(15, 5, -67184968459359),(14, 5, -107817908393965),(13, 4, -86554326715172),(12, 3, -65103245036379),(11, 2, -43502163357586),(10, 1, -21788581678793),(9, 3, 18758124645853),(8, 1, -4173804417119),(7, 2, -27714668899632),(6, 1, -14632902379723),(5, 1, -21638581678793),(4, 1, -21701081678793),(3, 1, -21751081678793),(2, 1, -21788581678793),(1, 1, -21813581678793),(0, 1, -21826081678793)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R11084

namespace NOTTKernel.R11084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11084

namespace NOTTKernel.R11084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11084

namespace NOTTKernel.R11084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11084

namespace NOTTKernel.R11084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11084

namespace NOTTKernel.R11084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R11084

namespace NOTTKernel.R11084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,7,15,15,31,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11084
