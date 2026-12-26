import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017821840480,[],[[50889189509240000,8,6,7],[491108104907600000,6,7],[22277300600000000,1,0],[22277300600000000,1,1],[22277300600000000,1,2],[22277300600000000,1,3],[22277300600000000,1,4],[22277300600000000,1,5],[22277300600000000,1,6],[22277300600000000,1,7]]⟩
def wire : List Int := (([8,7,-37823964014076,20,0,0,0,4928902889555,0,0,1,1,0,4926675159495,0,1,0,2227730060,2,1,0,4926675159495,0,1,0,2227730060,3,2,1,4924447429435,0,2,2,4455460120,1,4455460120,5,2,1,5381177967000,0,1,1,-909005615010,7,3,1,5378950236940] ++ [0,2,5,6683190180,3,-1363508422515,15,4,1,5376722506880,0,1,7,8910920240,23,4,1,5376722506880,0,1,7,8910920240,31,5,1,5374494776820,0,2,23,11138650300,15,11138650300,47,5,1,5374494776820,0,1,15,11138650300,63,6,1,5372267046760,0,2,47,13366380360]) ++ ([31,13366380360,127,7,1,281120365776,0,1,63,35638026766888,133,3,1,5100057601224,0,1,5,843361097328,135,4,1,5097829871164,0,2,133,8910920240,7,1124481463104,143,5,1,5095602141104,0,2,135,11138650300,15,1405601828880,151,5,1,5095602141104,0,2,135,11138650300,23,1405601828880] ++ [159,6,1,5093374411044,0,3,151,13366380360,143,13366380360,31,1686722194656,175,6,1,5093374411044,0,2,143,13366380360,47,1686722194656,191,7,1,5091146680984,0,3,175,15594110420,159,15594110420,63,1967842560432,255,8,1,0,0,2,191,40729173447872,127,2248962926208]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,133,135,143,151,159,175,191,255],20,255,-37823964014076,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4928902889555,0,36563580411661,[],[0,1,2,3,5,7,15,23,31,47,63,127,133,135,143,151,159,175,191,255]⟩] [⟨1,4926675159495,0,36561352681601,[(0, 2227730060)],[1,3,5,7,15,23,31,47,63,127,133,135,143,151,159,175,191,255]⟩]) (HAppend.hAppend [⟨2,4926675159495,0,36561352681601,[(0, 2227730060)],[2,3,7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩] [⟨3,4924447429435,0,36556897221481,[(2, 4455460120),(1, 4455460120)],[3,7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5381177967000,0,37927088834176,[(1, -909005615010)],[5,7,15,23,31,47,63,127,133,135,143,151,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5378950236940,0,37920405643996,[(5, 6683190180),(3, -1363508422515)],[7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5376722506880,0,37911494723756,[(7, 8910920240)],[15,31,47,63,127,143,159,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,5376722506880,0,37911494723756,[(7, 8910920240)],[23,31,63,127,151,159,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,5374494776820,0,37900356073456,[(23, 11138650300),(15, 11138650300)],[31,63,127,159,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,5374494776820,0,37900356073456,[(15, 11138650300)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5372267046760,0,37886989693096,[(47, 13366380360),(31, 13366380360)],[63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,281120365776,0,2248962926208,[(63, 35638026766888)],[127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,5100057601224,0,40778183509192,[(5, 843361097328)],[133,135,143,151,159,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,5097829871164,0,40769272588952,[(133, 8910920240),(7, 1124481463104)],[135,143,151,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,5095602141104,0,40758133938652,[(135, 11138650300),(15, 1405601828880)],[143,159,175,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5095602141104,0,40758133938652,[(135, 11138650300),(23, 1405601828880)],[151,159,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,5093374411044,0,40744767558292,[(151, 13366380360),(143, 13366380360),(31, 1686722194656)],[159,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5093374411044,0,40744767558292,[(143, 13366380360),(47, 1686722194656)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,5091146680984,0,40729173447872,[(175, 15594110420),(159, 15594110420),(63, 1967842560432)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(191, 40729173447872),(127, 2248962926208)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,133,135,143,151,159,175,191]⟩
def initial : Sparse.Cells := [(19, 48, 116906849096106),(18, 39, -1461557654561862),(17, 10, -376259964290482),(16, 20, -752519928580964),(15, 7, -264388207046922),(14, 7, -264388207046922),(13, 4, -151590662693814),(12, 1, -37887380801698),(11, 9, -30213927144912),(10, 9, -350956168046904),(9, 3, -117025488490048),(8, 6, -234050976980096),(7, 3, -117058904440948),(6, 3, -117058904440948),(5, 3, -117085637201668),(4, 1, -38730741899026),(3, 2, -75634561647792),(2, 1, -37821736284016),(1, 1, -37821736284016),(0, 1, -37823964014076)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,3,[1,2]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10440

namespace NOTTKernel.R10440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10440

namespace NOTTKernel.R10440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10440

namespace NOTTKernel.R10440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10440

namespace NOTTKernel.R10440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10440

namespace NOTTKernel.R10440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10440

namespace NOTTKernel.R10440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10440
