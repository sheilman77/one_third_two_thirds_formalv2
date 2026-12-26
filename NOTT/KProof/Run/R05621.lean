import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05621
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,3,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10063203979640,[],[[38302970736240000,7,4,5],[30848514631880000,7,5,6],[17319132367790000000,1,7],[1360838723864000000000,5,6,7],[79004974550000000,1,0],[79004974550000000,1,1],[79004974550000000,1,2],[79004974550000000,1,3],[79004974550000000,1,4],[79004974550000000,1,5],[79004974550000000,1,6]]⟩
def wire : List Int := (([8,2,-14203352835788,27,0,0,0,1787216718962,0,0,1,1,0,1779316221507,0,1,0,7900497455,2,1,1,1779316221507,0,1,0,7900497455,3,2,1,3898994279092,0,2,2,-4239356115170,1,-4239356115170,5,2,1,1771415724052,0,1,1,15800994910,7,3,1,4843114119287] ++ ([0,2,5,-9215095185705,3,-2832359520585,9,2,1,1771415724052,0,1,1,15800994910,11,3,1,3891093781637,0,2,9,-6359034172755,3,23701492365,13,3,1,1763515226597,0,2,9,23701492365,5,23701492365,15,4,1,4835213621832,0,3,13,-12286793580940,11,-3776479360780,7,31601989820,23,4] ++ [1,52896210559,0,1,7,19160871634912,31,5,1,44995713104,0,2,23,39502487275,15,23951089543640,39,4,1,4813919401093,0,1,7,116778872776,47,5,1,4806018903638,0,2,39,39502487275,15,145973590970,55,5,1,23701492365,0,2,39,23951089543640,23,145973590970,63,6,1,15800994910])) ++ ([0,3,55,47402984730,47,28741307452368,31,175168309164,67,3,1,4254267797097,0,1,3,-1065820554015,71,4,1,5198387637292,0,2,67,-3776479360780,7,-1421094072020,75,4,1,4246367299642,0,2,67,31601989820,11,-1421094072020,79,5,1,5190487139837,0,3,75,-4720599200975,71,39502487275,15,-1776367590025] ++ ([87,5,1,408169728564,0,2,71,23951089543640,23,-1776367590025,95,6,1,400269231109,0,3,87,47402984730,79,28741307452368,31,-2131641108030,103,5,1,5169192919098,0,2,71,145973590970,39,-1776367590025,111,6,1,5161292421643,0,3,103,47402984730,79,175168309164,47,-2131641108030,119,6,1,378975010370] ++ [0,3,103,28741307452368,87,175168309164,55,-2131641108030,127,7,1,371074512915,0,4,119,55303482185,111,33531525361096,95,204363027358,63,-2486914626035,255,8,1,0,0,1,127,2968596103320])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,255],27,255,-14203352835788,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1787216718962,0,10644535994557,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend [⟨1,1779316221507,0,10636635497102,[(0, 7900497455)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,255]⟩] [⟨2,1779316221507,0,12764214052142,[(0, 7900497455)],[2,3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend [⟨3,3898994279092,0,17003570167312,[(2, -4239356115170),(1, -4239356115170)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1771415724052,0,10620834502192,[(1, 15800994910)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4843114119287,0,19835929687897,[(5, -9215095185705),(3, -2832359520585)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1771415724052,0,12344847241514,[(1, 15800994910)],[9,11,13,15,31,47,63,75,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3891093781637,0,20831459969309,[(9, -6359034172755),(3, 23701492365)],[11,15,31,47,63,75,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1763515226597,0,12321145749149,[(9, 23701492365),(5, 23701492365)],[13,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4835213621832,0,24607939330089,[(13, -12286793580940),(11, -3776479360780),(7, 31601989820)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,52896210559,0,675058052985,[(7, 19160871634912)],[23,31,55,63,87,95,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,44995713104,0,656849786449,[(23, 39502487275),(15, 23951089543640)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4813919401093,0,24480174005655,[(7, 116778872776)],[39,47,55,63,103,111,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4806018903638,0,29222988929653,[(39, 39502487275),(15, 145973590970)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,23701492365,0,529084462015,[(39, 23951089543640),(23, 145973590970)],[55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,15800994910,0,481681477285,[(55, 47402984730),(47, 28741307452368),(31, 175168309164)],[63,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,4254267797097,0,23373678077529,[(3, -1065820554015)],[67,71,75,79,87,95,103,111,119,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,5198387637292,0,27150157438309,[(67, -3776479360780),(7, -1421094072020)],[71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,4246367299642,0,27193667382071,[(67, 31601989820),(11, -1421094072020)],[75,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,5190487139837,0,31914266583046,[(75, -4720599200975),(71, 39502487275),(15, -1776367590025)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,408169728564,0,3199067894669,[(71, 23951089543640),(23, -1776367590025)],[87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,400269231109,0,3172959130678,[(87, 47402984730),(79, 28741307452368),(31, -2131641108030)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,5169192919098,0,31765207037873,[(71, 145973590970),(39, -1776367590025)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,5161292421643,0,36500121464416,[(103, 47402984730),(79, 175168309164),(47, -2131641108030)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,378975010370,0,3023899585505,[(103, 28741307452368),(87, 175168309164),(55, -2131641108030)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,371074512915,0,2968596103320,[(119, 55303482185),(111, 33531525361096),(95, 204363027358),(63, -2486914626035)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨26,0,0,0,[(127, 2968596103320)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127]⟩
def initial : Sparse.Cells := [(26, 124, 763998316671944),(25, 124, 395892399860264),(24, 22, 19116669257798),(23, 37, -900878253712928),(22, 8, -186924562104161),(21, 37, 37043314822270),(20, 8, -10766704054403),(19, 18, -442335342301204),(18, 5, -100562235689910),(17, 5, -116746581429960),(16, 2, -39001258015036),(15, 28, 60799732041236),(14, 6, -1734024027714),(13, 11, -251702550562025),(12, 3, -65578745858976),(11, 11, -4129344654257),(10, 3, -8446467572568),(9, 8, -187410100892634),(8, 2, -28311899702116),(7, 3, -57360899438454),(6, 1, -14179651343423),(5, 3, -65929082477304),(4, 1, -14179651343423),(3, 2, -36869616907006),(2, 1, -14195452338333),(1, 1, -14195452338333),(0, 1, -14203352835788)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,19,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05621

namespace NOTTKernel.R05621
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05621

namespace NOTTKernel.R05621
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05621

namespace NOTTKernel.R05621
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05621

namespace NOTTKernel.R05621
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05621

namespace NOTTKernel.R05621
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05621

namespace NOTTKernel.R05621
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,3,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05621
