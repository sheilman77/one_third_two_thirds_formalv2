import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10439
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029428541552,[],[[51492288735620000,7,6,7],[485077112643800000,6,7],[36785676940000000,1,0],[36785676940000000,1,1],[36785676940000000,1,2],[36785676940000000,1,3],[36785676940000000,1,4],[36785676940000000,1,5],[36785676940000000,1,6],[36785676940000000,1,7]]⟩
def wire : List Int := (([8,7,-43351120881671,20,0,0,0,4880199667988,0,0,1,1,0,4876521100294,0,1,0,3678567694,2,1,0,4876521100294,0,1,0,3678567694,3,2,1,6603805083883,0,2,2,-3454567967178,1,-3454567967178,5,2,1,4872842532600,0,1,1,7357135388,7,3,1,6600126516189] ++ [0,2,5,-5181851950767,3,11035703082,15,4,1,6596447948495,0,1,7,14714270776,23,4,1,6596447948495,0,1,7,14714270776,31,5,1,6592769380801,0,2,23,18392838470,15,18392838470,47,5,1,6592769380801,0,1,15,18392838470,63,6,1,6589090813107,0,2,47,22071406164]) ++ ([31,22071406164,127,7,1,156342535328,0,1,63,45029237944453,131,3,1,6447462548555,0,1,3,469027605984,135,4,1,6443783980861,0,2,131,14714270776,7,625370141312,143,5,1,6440105413167,0,2,135,18392838470,15,781712676640,151,5,1,6440105413167,0,2,135,18392838470,23,781712676640] ++ [159,6,1,6436426845473,0,3,151,22071406164,143,22071406164,31,938055211968,175,6,1,6436426845473,0,2,143,22071406164,47,938055211968,191,7,1,6432748277779,0,3,175,25749973858,159,25749973858,63,1094397747296,255,8,1,0,0,2,191,51461986222232,127,1250740282624]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,131,135,143,151,159,175,191,255],20,255,-43351120881671,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4880199667988,0,41164340494802,[],[0,1,2,3,5,7,15,23,31,47,63,127,131,135,143,151,159,175,191,255]⟩] [⟨1,4876521100294,0,41160661927108,[(0, 3678567694)],[1,3,5,7,15,23,31,47,63,127,131,135,143,151,159,175,191,255]⟩]) (HAppend.hAppend [⟨2,4876521100294,0,42891624478391,[(0, 3678567694)],[2,3,7,15,23,31,47,63,127,131,135,143,151,159,175,191,255]⟩] [⟨3,6603805083883,0,46346192445569,[(2, -3454567967178),(1, -3454567967178)],[3,7,15,23,31,47,63,127,131,135,143,151,159,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4872842532600,0,41153304791720,[(1, 7357135388)],[5,7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6600126516189,0,46335156742487,[(5, -5181851950767),(3, 11035703082)],[7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6596447948495,0,46320442471711,[(7, 14714270776)],[15,31,47,63,127,143,159,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,6596447948495,0,46320442471711,[(7, 14714270776)],[23,31,63,127,151,159,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,6592769380801,0,46302049633241,[(23, 18392838470),(15, 18392838470)],[31,63,127,159,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,6592769380801,0,46302049633241,[(15, 18392838470)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6589090813107,0,46279978227077,[(47, 22071406164),(31, 22071406164)],[63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,156342535328,0,1250740282624,[(63, 45029237944453)],[127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,6447462548555,0,51542914711500,[(3, 469027605984)],[131,135,143,151,159,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,6443783980861,0,51528200440724,[(131, 14714270776),(7, 625370141312)],[135,143,151,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,6440105413167,0,51509807602254,[(135, 18392838470),(15, 781712676640)],[143,159,175,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6440105413167,0,51509807602254,[(135, 18392838470),(23, 781712676640)],[151,159,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,6436426845473,0,51487736196090,[(151, 22071406164),(143, 22071406164),(31, 938055211968)],[159,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,6436426845473,0,51487736196090,[(143, 22071406164),(47, 938055211968)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,6432748277779,0,51461986222232,[(175, 25749973858),(159, 25749973858),(63, 1094397747296)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(191, 51461986222232),(127, 1250740282624)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,131,135,143,151,159,175,191]⟩
def initial : Sparse.Cells := [(19, 51, 202490103823359),(18, 42, -1949618069336262),(17, 11, -511500781993808),(16, 22, -1023001563987616),(15, 8, -372486953921260),(14, 8, -372486953921260),(13, 5, -232864312670356),(12, 2, -92665965350342),(11, 9, -20551910717739),(10, 9, -425815052217816),(9, 3, -142004564957764),(8, 6, -284009129915528),(7, 3, -142059743473174),(6, 3, -142059743473174),(5, 3, -142103886285502),(4, 1, -43340085178589),(3, 2, -93604020562310),(2, 1, -43347442313977),(1, 1, -43347442313977),(0, 1, -43351120881671)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,6,[1,2,3,4,5]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10439

namespace NOTTKernel.R10439
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10439

namespace NOTTKernel.R10439
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10439

namespace NOTTKernel.R10439
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10439

namespace NOTTKernel.R10439
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10439

namespace NOTTKernel.R10439
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10439

namespace NOTTKernel.R10439
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10439
