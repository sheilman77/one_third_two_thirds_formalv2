import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00417
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,1,17],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10056582943666,[],[[24210189700270000,7,2,3],[34030812212980000,7,3,4],[17109711012600000000,1,5],[1701540610649000000000,5,4,5],[772818587377000,13,1,3,4],[94304906110000000,1,0],[94304906110000000,1,1],[94304906110000000,1,2],[94304906110000000,1,3],[94304906110000000,1,4]]⟩
def wire : List Int := (([6,3,-9803444787576,26,0,0,0,1758123554313,0,0,1,1,1,4897813776906,0,1,0,-3139690222593,2,1,1,975874476325,0,1,0,782249077988,3,2,1,4115564698918,0,2,2,-6279380445186,1,1564498155976,5,2,1,1865620051268,0,1,1,6064387451276,7,3,1,1083370973280] ++ ([0,2,5,2346747233964,3,9096581176914,9,2,1,3833303784848,0,1,1,2129019984116,11,3,1,3051054706860,0,2,9,2346747233964,3,3193529976174,13,3,1,801110059210,0,2,9,9096581176914,5,3193529976174,15,4,1,18860981222,0,3,13,3128996311952,11,12128774902552,7,4258039968232,17,2] ++ [1,4888383286295,0,1,1,18860981222,19,3,1,4106134208307,0,2,17,2346747233964,3,28291471833,21,3,1,1856189560657,0,2,17,9096581176914,5,28291471833,23,4,1,1073940482669,0,3,21,3128996311952,19,12128774902552,7,37721962444,25,3,1,3823873294237,0,2,17,3193529976174,9,28291471833])) ++ ([27,4,1,3041624216249,0,3,25,3128996311952,19,4258039968232,11,37721962444,29,4,1,791679568599,0,3,25,12128774902552,21,4258039968232,13,37721962444,31,5,1,9430490611,0,4,29,3911245389940,27,15160968628190,23,5322549960290,15,47152453055,49,3,1,4878952795684,0,1,17,28291471833,51,4] ++ ([1,4096703717696,0,2,49,3128996311952,19,37721962444,53,4,1,1846759070046,0,2,49,12128774902552,21,37721962444,55,5,1,1064509992058,0,3,53,3911245389940,51,15160968628190,23,47152453055,57,4,1,3814442803626,0,2,49,4258039968232,25,37721962444,59,5,1,3032193725638,0,3,57,3911245389940] ++ [51,5322549960290,27,47152453055,61,5,1,782249077988,0,3,57,15160968628190,53,5322549960290,29,47152453055,63,6,1,0,0,4,61,4693494467928,59,18193162353828,55,6387059952348,31,56582943666])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,49,51,53,55,57,59,61,63],26,63,-9803444787576,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1758123554313,0,7961225174669,[],[0,1,2,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,49,51,53,55,57,59,61,63]⟩] (HAppend.hAppend [⟨1,4897813776906,0,12490649136123,[(0, -3139690222593)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,49,51,53,55,57,59,61,63]⟩] [⟨2,975874476325,0,7178976096681,[(0, 782249077988)],[2,3,7,11,15,19,23,27,31,51,55,59,63]⟩])) (HAppend.hAppend [⟨3,4115564698918,0,13458356541867,[(2, -6279380445186),(1, 1564498155976)],[3,7,11,15,19,23,27,31,51,55,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1865620051268,0,6426261684847,[(1, 6064387451276)],[5,7,13,15,21,23,29,31,53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1083370973280,0,4361775364953,[(5, 2346747233964),(3, 9096581176914)],[7,15,23,31,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3833303784848,0,12329312885587,[(1, 2129019984116)],[9,11,13,15,25,27,29,31,57,59,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3051054706860,0,12232510299273,[(9, 2346747233964),(3, 3193529976174)],[11,15,27,31,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,801110059210,0,3232731708673,[(9, 9096581176914),(5, 3193529976174)],[13,15,29,31,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,18860981222,0,103735396721,[(13, 3128996311952),(11, 12128774902552),(7, 4258039968232)],[15,31,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,4888383286295,0,17322449478752,[(1, 18860981222)],[17,19,21,23,25,27,29,31,49,51,53,55,57,59,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,4106134208307,0,17507907806508,[(17, 2346747233964),(3, 28291471833)],[19,23,27,31,51,55,59,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,1856189560657,0,8225868301838,[(17, 9096581176914),(5, 28291471833)],[21,23,29,31,53,55,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,1073940482669,0,5379132903956,[(21, 3128996311952),(19, 12128774902552),(7, 37721962444)],[23,31,55,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,3823873294237,0,16096603236158,[(17, 3193529976174),(9, 28291471833)],[25,27,29,31,57,59,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,3041624216249,0,15217551571856,[(25, 3128996311952),(19, 4258039968232),(11, 37721962444)],[27,31,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,791679568599,0,3967828333606,[(25, 12128774902552),(21, 4258039968232),(13, 37721962444)],[29,31,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,9430490611,0,56582943666,[(29, 3911245389940),(27, 15160968628190),(23, 5322549960290),(15, 47152453055)],[31,63]⟩] (List.replicate 17 (default : Site)))) (HAppend.hAppend [⟨18,4878952795684,0,22144819330770,[(17, 28291471833)],[49,51,53,55,57,59,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,4096703717696,0,21548028580538,[(49, 3128996311952),(19, 37721962444)],[51,55,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,1846759070046,0,10016044428218,[(49, 12128774902552),(21, 37721962444)],[53,55,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,1064509992058,0,6387059952348,[(53, 3911245389940),(51, 15160968628190),(23, 47152453055)],[55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,3814442803626,0,19854463096118,[(49, 4258039968232),(25, 37721962444)],[57,59,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,3032193725638,0,18193162353828,[(57, 3911245389940),(51, 5322549960290),(27, 47152453055)],[59,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨24,782249077988,0,4693494467928,[(57, 15160968628190),(53, 5322549960290),(29, 47152453055)],[61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,0,0,0,[(61, 4693494467928),(59, 18193162353828),(55, 6387059952348),(31, 56582943666)],[63]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,49,51,53,55,57,59,61]⟩
def initial : Sparse.Cells := [(25, 72, 437520785731584),(24, 12, 17536097232528),(23, 15, -109862854753734),(22, 3, -29079066270987),(21, 15, -3607933140414),(20, 3, -11369912668767),(19, 4, -46853977218114),(18, 1, -12895982557114),(17, 30, 106732719875448),(16, 6, -3748394311488),(15, 8, -67330966900053),(14, 2, -20516567606993),(13, 8, -18138873560553),(12, 2, -10678148939093),(11, 3, -37200156860284),(10, 1, -12924274028947),(9, 8, 8238113975622),(8, 2, -5402751431858),(7, 3, -28759520848708),(6, 1, -10814115026053),(5, 3, -13018050980068),(4, 1, -6878747558893),(3, 2, -26679213008967),(2, 1, -9021195709588),(1, 1, -12943135010169),(0, 1, -9803444787576)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨49,0,[]⟩,⟨51,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨57,0,[]⟩,⟨59,0,[]⟩,⟨61,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00417

namespace NOTTKernel.R00417
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00417

namespace NOTTKernel.R00417
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00417

namespace NOTTKernel.R00417
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00417

namespace NOTTKernel.R00417
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00417

namespace NOTTKernel.R00417
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00417

namespace NOTTKernel.R00417
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,1,17],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00417
