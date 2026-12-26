import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,47,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017537140188,[],[[243437764606250000,2,6,7],[25656223539375000000,32,8,200,1849,9245,3],[19485711320000000,1,0],[19485711320000000,1,1],[19485711320000000,1,2],[19485711320000000,1,3],[19485711320000000,1,4],[19485711320000000,1,5],[19485711320000000,1,6],[19485711320000000,1,7],[19485711320000000,1,8]]⟩
def wire : List Int := (([9,7,-44313875341007,18,0,0,0,5148781848063,0,0,1,1,0,5146833276931,0,1,0,1948571132,2,1,0,5146833276931,0,1,0,1948571132,3,2,1,5144884705799,0,2,2,3897142264,1,3897142264,5,2,1,5144884705799,0,1,1,3897142264,7,3,1,5142936134667] ++ [0,2,5,5845713396,3,5845713396,15,4,1,5140987563535,0,1,7,7794284528,23,4,1,5140987563535,0,1,7,7794284528,31,5,1,5139038992403,0,2,23,9742855660,15,9742855660,47,5,1,5139038992403,0,1,15,9742855660,63,6,1,5137090421271,0,2,47,11691426792]) ++ ([31,11691426792,95,6,1,268335129146,0,1,31,29224223179542,127,7,1,266386558014,0,2,95,13639997924,63,34094927042799,175,6,1,10005845713396,0,1,47,-29200840325958,191,7,1,10003897142264,0,2,175,13639997924,63,-34067647046951,255,8,1,5133193279007,0,2,191,38965630906056,127,-38934453767944] ++ [447,8,1,4870703863257,0,1,191,41065546232056,511,9,1,0,0,2,447,43836334769313,255,46198739511063]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,447,511],18,511,-44313875341007,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5148781848063,0,36531377487565,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,447,511]⟩] [⟨1,5146833276931,0,36529428916433,[(0, 1948571132)],[1,3,5,7,15,23,31,47,63,95,127,175,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,5146833276931,0,36529428916433,[(0, 1948571132)],[2,3,7,15,23,31,47,63,95,127,175,191,255,447,511]⟩] [⟨3,5144884705799,0,36525531774169,[(2, 3897142264),(1, 3897142264)],[3,7,15,23,31,47,63,95,127,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5144884705799,0,36525531774169,[(1, 3897142264)],[5,7,15,23,31,47,63,95,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5142936134667,0,36519686060773,[(5, 5845713396),(3, 5845713396)],[7,15,23,31,47,63,95,127,175,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5140987563535,0,36511891776245,[(7, 7794284528)],[15,31,47,63,95,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5140987563535,0,36511891776245,[(7, 7794284528)],[23,31,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5139038992403,0,36502148920585,[(23, 9742855660),(15, 9742855660)],[31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,5139038992403,0,41370904212710,[(15, 9742855660)],[47,63,127,175,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5137090421271,0,41359212785918,[(47, 11691426792),(31, 11691426792)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,268335129146,0,7277925741043,[(31, 29224223179542)],[95,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,266386558014,0,7264285743119,[(95, 13639997924),(63, 34094927042799)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,10005845713396,0,84915520999293,[(47, -29200840325958)],[175,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,10003897142264,0,84901881001369,[(175, 13639997924),(63, -34067647046951)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,5133193279007,0,46198739511063,[(191, 38965630906056),(127, -38934453767944)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨16,4870703863257,0,43836334769313,[(191, 41065546232056)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(447, 43836334769313),(255, 46198739511063)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,95,127,175,191,255,447]⟩
def initial : Sparse.Cells := [(17, 39, 116914421141637),(16, 12, -432694408069185),(15, 27, -1223793154819635),(14, 12, -925480962853857),(13, 3, -220456461299955),(12, 15, -181882956319290),(11, 6, -90362541566910),(10, 9, -398456598125115),(9, 3, -132853940322081),(8, 6, -265707880644162),(7, 3, -132883168889061),(6, 3, -132883168889061),(5, 3, -132906551742645),(4, 1, -44308029627611),(3, 2, -88616059255222),(2, 1, -44311926769875),(1, 1, -44311926769875),(0, 1, -44313875341007)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,11,[]⟩,⟨5,11,[]⟩,⟨7,10,[]⟩,⟨15,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10390

namespace NOTTKernel.R10390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10390

namespace NOTTKernel.R10390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10390

namespace NOTTKernel.R10390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10390

namespace NOTTKernel.R10390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10390

namespace NOTTKernel.R10390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10390

namespace NOTTKernel.R10390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,47,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10390
