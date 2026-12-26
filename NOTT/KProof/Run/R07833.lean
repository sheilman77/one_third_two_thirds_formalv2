import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10070854311496,[],[[50000000000000000,7,6,7],[250000000000000000000,25,7,20,173],[88567889370000000,1,0],[88567889370000000,1,1],[88567889370000000,1,2],[88567889370000000,1,3],[88567889370000000,1,4],[88567889370000000,1,5],[88567889370000000,1,6],[88567889370000000,1,7]]⟩
def wire : List Int := (([8,1,-38874956275438,20,0,0,0,5070854311496,0,0,1,1,1,5061997522559,0,1,0,8856788937,2,1,1,5061997522559,0,1,0,8856788937,3,2,1,5053140733622,0,2,2,17713577874,1,17713577874,5,2,1,6295890733622,0,1,1,-2467786422126,7,3,1,6287033944685] ++ [0,2,5,26570366811,3,-3701679633189,15,4,1,6278177155748,0,1,7,35427155748,23,4,1,6278177155748,0,1,7,35427155748,31,5,1,6269320366811,0,2,23,44283944685,15,44283944685,47,5,1,6269320366811,0,1,15,44283944685,63,6,1,6260463577874,0,2,47,53140733622]) ++ ([31,53140733622,127,7,1,8856788937,0,1,63,43761247522559,133,3,1,6287033944685,0,1,5,26570366811,135,4,1,6278177155748,0,2,133,35427155748,7,35427155748,143,5,1,6269320366811,0,2,135,44283944685,15,44283944685,151,5,1,6269320366811,0,2,135,44283944685,23,44283944685] ++ [159,6,1,6260463577874,0,3,151,53140733622,143,53140733622,31,53140733622,175,6,1,6260463577874,0,2,143,53140733622,47,53140733622,191,7,1,6251606788937,0,3,175,61997522559,159,61997522559,63,61997522559,255,8,1,0,0,2,191,50012854311496,127,70854311496]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,133,135,143,151,159,175,191,255],20,255,-38874956275438,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5070854311496,0,40289844401732,[],[0,1,2,3,5,7,15,23,31,47,63,127,133,135,143,151,159,175,191,255]⟩] [⟨1,5061997522559,0,40280987612795,[(0, 8856788937)],[1,3,5,7,15,23,31,47,63,127,133,135,143,151,159,175,191,255]⟩]) (HAppend.hAppend [⟨2,5061997522559,0,40280987612795,[(0, 8856788937)],[2,3,7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩] [⟨3,5053140733622,0,40263274034921,[(2, 17713577874),(1, 17713577874)],[3,7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6295890733622,0,43991524034921,[(1, -2467786422126)],[5,7,15,23,31,47,63,127,133,135,143,151,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6287033944685,0,43964953668110,[(5, 26570366811),(3, -3701679633189)],[7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6278177155748,0,43929526512362,[(7, 35427155748)],[15,31,47,63,127,143,159,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,6278177155748,0,43929526512362,[(7, 35427155748)],[23,31,63,127,151,159,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,6269320366811,0,43885242567677,[(23, 44283944685),(15, 44283944685)],[31,63,127,159,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,6269320366811,0,43885242567677,[(15, 44283944685)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6260463577874,0,43832101834055,[(47, 53140733622),(31, 53140733622)],[63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,8856788937,0,70854311496,[(63, 43761247522559)],[127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,6287033944685,0,50207703668110,[(5, 26570366811)],[133,135,143,151,159,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,6278177155748,0,50172276512362,[(133, 35427155748),(7, 35427155748)],[135,143,151,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,6269320366811,0,50127992567677,[(135, 44283944685),(15, 44283944685)],[143,159,175,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6269320366811,0,50127992567677,[(135, 44283944685),(23, 44283944685)],[151,159,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,6260463577874,0,50074851834055,[(151, 53140733622),(143, 53140733622),(31, 53140733622)],[159,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,6260463577874,0,50074851834055,[(143, 53140733622),(47, 53140733622)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,6251606788937,0,50012854311496,[(175, 61997522559),(159, 61997522559),(63, 61997522559)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(191, 50012854311496),(127, 70854311496)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,133,135,143,151,159,175,191]⟩
def initial : Sparse.Cells := [(19, 48, 333751380062112),(18, 39, -1633212181222878),(17, 10, -419201137077610),(16, 20, -838402274155220),(15, 7, -293564231089681),(14, 7, -293564231089681),(13, 4, -167573053544272),(12, 1, -41307315541816),(11, 9, 15824554333182),(10, 9, -378026673369849),(9, 3, -126168313324149),(8, 6, -252336626648298),(7, 3, -126301165158204),(6, 3, -126301165158204),(5, 3, -126407446625448),(4, 1, -41333885908627),(3, 2, -77696771817254),(2, 1, -38866099486501),(1, 1, -38866099486501),(0, 1, -38874956275438)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07833

namespace NOTTKernel.R07833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07833

namespace NOTTKernel.R07833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07833

namespace NOTTKernel.R07833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07833

namespace NOTTKernel.R07833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07833

namespace NOTTKernel.R07833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07833

namespace NOTTKernel.R07833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07833
