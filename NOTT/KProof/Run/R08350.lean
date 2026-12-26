import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,23,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010605434057,[],[[267233011699700000,0,3,4],[366383494150200000,4,3,4],[36651606207590000000,1,7],[13256792570000000,1,0],[13256792570000000,1,1],[13256792570000000,1,2],[13256792570000000,1,3],[13256792570000000,1,4],[13256792570000000,1,5],[13256792570000000,1,6]]⟩
def wire : List Int := (([8,7,-33822534057330,22,0,0,0,3674440375556,0,0,1,1,0,3673114696299,0,1,0,1325679257,2,1,0,3673114696299,0,1,0,1325679257,3,2,1,3938516200784,0,2,2,-530803008970,1,-530803008970,5,2,1,3938516200784,0,1,1,-530803008970,7,3,1,4203917705269] ++ [0,2,5,-796204513455,3,-796204513455,11,3,1,6628396284,0,1,3,11795663413500,15,4,1,272029900769,0,2,11,-1061606017940,7,15727551218000,21,3,1,7334298279288,0,1,5,-7515016118515,23,4,1,7599699783773,0,2,21,-1061606017940,7,-10910798197019,31,5,1,3667811979273,0,2]) ++ ([23,19659439022500,15,-16978910392520,37,3,1,3937190521527,0,1,5,3977037771,39,4,1,4202592026012,0,2,37,-1061606017940,7,5302717028,47,5,1,270704221512,0,2,39,19659439022500,15,6628396285,53,4,1,7332972600031,0,2,37,-10910798197019,21,5302717028,55,5,1,7598374104516,0,3] ++ ([53,-1327007522425,39,-14306580275523,23,6628396285,63,6,1,3666486300016,0,3,55,23591326827000,47,-20374692471024,31,7954075542,87,5,1,7598374104516,0,1,23,6628396285,95,6,1,3666486300016,0,2,87,23591326827000,31,7954075542,119,6,1,7597048425259,0,2,87,7954075542,55,7954075542,127,7] ++ [1,3665160620759,0,3,119,27523214631500,95,9279754799,63,9279754799,255,8,1,0,0,1,127,29321284966072])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,255],22,255,-33822534057330,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3674440375556,0,19167080711979,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,255]⟩] [⟨1,3673114696299,0,19165755032722,[(0, 1325679257)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,255]⟩]) (HAppend.hAppend [⟨2,3673114696299,0,19165755032722,[(0, 1325679257)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,255]⟩] (HAppend.hAppend [⟨3,3938516200784,0,19696558041692,[(2, -530803008970),(1, -530803008970)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3938516200784,0,23893847350677,[(1, -530803008970)],[5,7,15,21,23,31,37,39,47,53,55,63,87,95,119,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4203917705269,0,24690051864132,[(5, -796204513455),(3, -796204513455)],[7,15,23,31,39,47,55,63,87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,6628396284,0,7900894628192,[(3, 11795663413500)],[11,15,31,47,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,272029900769,0,8962500646132,[(11, -1061606017940),(7, 15727551218000)],[15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,7334298279288,0,47936351800973,[(5, -7515016118515)],[21,23,31,53,55,63,87,95,119,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,7599699783773,0,48997957818913,[(21, -1061606017940),(7, -10910798197019)],[23,31,55,63,87,95,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,3667811979273,0,29338518796413,[(23, 19659439022500),(15, -16978910392520)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,3937190521527,0,27553705254407,[(5, 3977037771)],[37,39,47,53,55,63,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,4202592026012,0,28615311272347,[(37, -1061606017940),(7, 5302717028)],[39,47,55,63,119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,270704221512,0,8955872249847,[(39, 19659439022500),(15, 6628396285)],[47,63,127,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,7332972600031,0,51594884025446,[(37, -10910798197019),(21, 5302717028)],[53,55,63,119,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,7598374104516,0,52921891547871,[(53, -1327007522425),(39, -14306580275523),(23, 6628396285)],[55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3666486300016,0,29330564720871,[(55, 23591326827000),(47, -20374692471024),(31, 7954075542)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨17,7598374104516,0,52921891547871,[(23, 6628396285)],[87,95,119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,3666486300016,0,29330564720871,[(87, 23591326827000),(31, 7954075542)],[95,127,255]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,7597048425259,0,56844499597572,[(87, 7954075542),(55, 7954075542)],[119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,3665160620759,0,29321284966072,[(119, 27523214631500),(95, 9279754799),(63, 9279754799)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(127, 29321284966072)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127]⟩
def initial : Sparse.Cells := [(21, 55, 92155694640566),(20, 55, -1520514978493394),(19, 14, -649886240803615),(18, 13, -379502641962140),(17, 4, -181079162230909),(16, 28, -876831570515398),(15, 10, -468918435630294),(14, 2, -87120557334821),(13, 9, -167665383876657),(12, 4, -140838379917622),(11, 1, -34348034349272),(10, 9, -292860373719109),(9, 4, -181105675816049),(8, 1, -41867027505558),(7, 5, -105497902030460),(6, 2, -45112695947086),(5, 3, -105444647701494),(4, 1, -34352011387043),(3, 2, -68704022774086),(2, 1, -33821208378073),(1, 1, -33821208378073),(0, 1, -33822534057330)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,40,[]⟩,⟨5,18,[]⟩,⟨7,10,[]⟩,⟨11,20,[]⟩]
def batchB004 : List Choice := [⟨15,8,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,3,[]⟩,⟨39,2,[]⟩,⟨47,2,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R08350

namespace NOTTKernel.R08350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08350

namespace NOTTKernel.R08350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08350

namespace NOTTKernel.R08350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08350

namespace NOTTKernel.R08350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08350

namespace NOTTKernel.R08350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08350

namespace NOTTKernel.R08350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R08350

namespace NOTTKernel.R08350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,23,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08350
