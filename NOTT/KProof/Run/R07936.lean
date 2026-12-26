import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07936
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,191],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10067777941843,[],[[50000000000000000,7,6,7],[2178637574062000000000,5,7,8],[141068121296900000000,26,8,20,177],[75308824270000000,1,0],[75308824270000000,1,1],[75308824270000000,1,2],[75308824270000000,1,3],[75308824270000000,1,4],[75308824270000000,1,5],[75308824270000000,1,6],[75308824270000000,1,7],[75308824270000000,1,8]]⟩
def wire : List Int := (([9,1,-23734375189741,18,0,0,0,2889140367781,0,0,1,1,1,2881609485354,0,1,0,7530882427,2,1,1,2881609485354,0,1,0,7530882427,3,2,1,2874078602927,0,2,2,15061764854,1,15061764854,5,2,1,2874078602927,0,1,1,15061764854,7,3,1,2866547720500] ++ [0,2,5,22592647281,3,22592647281,15,4,1,2859016838073,0,1,7,30123529708,31,5,1,6272873529708,0,1,15,-17069283458175,47,5,1,2851485955646,0,1,15,37654412135,63,6,1,6265342647281,0,2,47,-20483140149810,31,45185294562,95,6,1,22592647281,0,1,31,37501685294562]) ++ ([127,7,1,15061764854,0,2,95,52716176989,63,43751966176989,159,6,1,6908067499157,0,1,31,-3811163816694,191,7,1,6900536616730,0,2,159,52716176989,63,-4446357786143,223,7,1,657786616730,0,2,159,43751966176989,95,-4446357786143,255,8,1,650255734303,0,3,223,60247059416,191,50002247059416] ++ [127,-5081551755592,447,8,1,6250280882427,0,1,191,5202045874424,511,9,1,0,0,2,447,56252527941843,255,5852301608727]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,447,511],18,511,-23734375189741,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2889140367781,0,21331176690781,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,447,511]⟩] [⟨1,2881609485354,0,21323645808354,[(0, 7530882427)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,2881609485354,0,21323645808354,[(0, 7530882427)],[2,3,7,15,31,47,63,95,127,159,191,223,255,447,511]⟩] [⟨3,2874078602927,0,21308584043500,[(2, 15061764854),(1, 15061764854)],[3,7,15,31,47,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2874078602927,0,21308584043500,[(1, 15061764854)],[5,7,15,31,47,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2866547720500,0,21285991396219,[(5, 22592647281),(3, 22592647281)],[7,15,31,47,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,2859016838073,0,21255867866511,[(7, 30123529708)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6272873529708,0,38325151324686,[(15, -17069283458175)],[31,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,2851485955646,0,24039575880314,[(15, 37654412135)],[47,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,6265342647281,0,44522716030124,[(47, -20483140149810),(31, 45185294562)],[63,127,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,22592647281,0,823466030124,[(31, 37501685294562)],[95,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,15061764854,0,770749853135,[(95, 52716176989),(63, 43751966176989)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,6908067499157,0,49664514845132,[(31, -3811163816694)],[159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,6900536616730,0,55854548668143,[(159, 52716176989),(63, -4446357786143)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,657786616730,0,5912548668143,[(159, 43751966176989),(95, -4446357786143)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,650255734303,0,5852301608727,[(223, 60247059416),(191, 50002247059416),(127, -5081551755592)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨16,6250280882427,0,56252527941843,[(191, 5202045874424)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(447, 56252527941843),(255, 5852301608727)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(17, 33, 242435857812786),(16, 9, -367683276133785),(15, 24, -36608856139464),(14, 6, -25381709335734),(13, 9, -414501689003601),(12, 3, -133618540921020),(11, 9, -1373197891041),(10, 3, -9679993587252),(9, 6, -254363149896690),(8, 3, -70864235860008),(7, 3, -122185049470938),(6, 3, -70977199096413),(5, 3, -71067569685537),(4, 1, -23711782542460),(3, 2, -47423565084920),(2, 1, -23726844307314),(1, 1, -23726844307314),(0, 1, -23734375189741)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07936

namespace NOTTKernel.R07936
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07936

namespace NOTTKernel.R07936
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07936

namespace NOTTKernel.R07936
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07936

namespace NOTTKernel.R07936
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07936

namespace NOTTKernel.R07936
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07936

namespace NOTTKernel.R07936
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,191],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07936
