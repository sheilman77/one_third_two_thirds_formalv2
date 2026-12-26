import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08972
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,63,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017681309936,[],[[168187034707300000,2,4,5],[32725186117080000,7,6,7],[336374069414600000,6,7],[22101637420000000,1,0],[22101637420000000,1,1],[22101637420000000,1,2],[22101637420000000,1,3],[22101637420000000,1,4],[22101637420000000,1,5],[22101637420000000,1,6],[22101637420000000,1,7]]⟩
def wire : List Int := (([8,7,-28777257105569,25,0,0,0,3381422004081,0,0,1,1,0,3379211840339,0,1,0,2210163742,2,1,0,3379211840339,0,1,0,2210163742,3,2,1,4503214062093,0,2,2,-2248004443508,1,-2248004443508,5,2,1,3377001676597,0,1,1,4420327484,7,3,1,4501003898351] ++ ([0,2,5,-3372006665262,3,6630491226,11,3,1,4501003898351,0,1,3,6630491226,15,4,1,4498793734609,0,2,11,8840654968,7,8840654968,21,3,1,11050818709,0,1,5,10097852573664,23,4,1,1135053040463,0,2,21,-4496008887016,7,13463803431552,31,5,1,1132842876721,0,2] ++ [23,11050818710,15,16829754289440,43,4,1,7862534428755,0,1,11,-13446122121616,47,5,1,7860324265013,0,2,43,11050818710,15,-16807652652020,63,6,1,4494373407125,0,2,47,20195705147328,31,-20169183182424,127,7,1,406260130735,0,1,63,28616792934730,131,3,1,4096953931358,0,1,3,1218780392205])) ++ ([135,4,1,4094743767616,0,2,131,8840654968,7,1625040522940,139,4,1,4094743767616,0,2,131,8840654968,11,1625040522940,143,5,1,4092533603874,0,3,139,11050818710,135,11050818710,15,2031300653675,151,5,1,728792909728,0,2,135,16829754289440,23,2031300653675,159,6,1,726582745986,0,3] ++ ([151,13260982452,143,20195705147328,31,2437560784410,171,5,1,7456274298020,0,2,139,-16807652652020,43,2031300653675,175,6,1,7454064134278,0,3,171,13260982452,143,-20169183182424,47,2437560784410,191,7,1,4088113276390,0,3,175,23561656005216,159,-23530713712828,63,2843820915145,255,8,1,0,0,2,191,32704906211120] ++ [127,3250081045880])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,127,131,135,139,143,151,159,171,175,191,255],25,255,-28777257105569,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3381422004081,0,16827228312293,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,127,131,135,139,143,151,159,171,175,191,255]⟩] [⟨1,3379211840339,0,16825018148551,[(0, 2210163742)],[1,3,5,7,11,15,21,23,31,43,47,63,127,131,135,139,143,151,159,171,175,191,255]⟩]) (HAppend.hAppend [⟨2,3379211840339,0,22441183613689,[(0, 2210163742)],[2,3,7,11,15,23,31,43,47,63,127,131,135,139,143,151,159,171,175,191,255]⟩] (HAppend.hAppend [⟨3,4503214062093,0,24689188057197,[(2, -2248004443508),(1, -2248004443508)],[3,7,11,15,23,31,43,47,63,127,131,135,139,143,151,159,171,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3377001676597,0,16820597821067,[(1, 4420327484)],[5,7,15,21,23,31,47,63,127,135,143,151,159,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4501003898351,0,24682557565971,[(5, -3372006665262),(3, 6630491226)],[7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,4501003898351,0,28450348227110,[(3, 6630491226)],[11,15,31,43,47,63,127,139,143,159,171,175,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4498793734609,0,28441507572142,[(11, 8840654968),(7, 8840654968)],[15,31,47,63,127,143,159,175,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,11050818709,0,6722745247403,[(5, 10097852573664)],[21,23,31,63,127,151,159,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1135053040463,0,11218754134419,[(21, -4496008887016),(7, 13463803431552)],[23,31,63,127,151,159,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,1132842876721,0,11611753282702,[(23, 11050818710),(15, 16829754289440)],[31,63,127,159,191,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,7862534428755,0,52073629946648,[(11, -13446122121616)],[43,47,63,127,171,175,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,7860324265013,0,52062579127938,[(43, 11050818710),(15, -16807652652020)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,4494373407125,0,31866873980610,[(47, 20195705147328),(31, -20169183182424)],[63,127,191,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨14,406260130735,0,3250081045880,[(63, 28616792934730)],[127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4096953931358,0,26026048425152,[(3, 1218780392205)],[131,135,139,143,151,159,171,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,4094743767616,0,26017207770184,[(131, 8840654968),(7, 1625040522940)],[135,143,151,159,175,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,4094743767616,0,29380948464330,[(131, 8840654968),(11, 1625040522940)],[139,143,159,171,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,4092533603874,0,29369897645620,[(139, 11050818710),(135, 11050818710),(15, 2031300653675)],[143,159,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,728792909728,0,9187453480744,[(135, 16829754289440),(23, 2031300653675)],[151,159,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,726582745986,0,9174192498292,[(151, 13260982452),(143, 20195705147328),(31, 2437560784410)],[159,191,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨21,7456274298020,0,56279823198788,[(139, -16807652652020),(43, 2031300653675)],[171,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,7454064134278,0,56266562216336,[(171, 13260982452),(143, -20169183182424),(47, 2437560784410)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,4088113276390,0,32704906211120,[(175, 23561656005216),(159, -23530713712828),(63, 2843820915145)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 32704906211120),(127, 3250081045880)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,127,131,135,139,143,151,159,171,175,191]⟩
def initial : Sparse.Cells := [(24, 91, 186215902043329),(23, 75, -2258339987074557),(22, 27, -1277971139692952),(21, 6, -270466716750842),(20, 32, -390869794948387),(19, 9, -133570087814289),(18, 14, -413172988538425),(17, 4, -118373621418662),(16, 5, -148891214175327),(15, 2, -59608541986260),(14, 16, -60313373450194),(13, 16, -518182060405874),(12, 7, -329105361235331),(11, 2, -88925086031450),(10, 9, -148923986560023),(9, 4, -76952847700862),(8, 1, -18672774040679),(7, 5, -156164113581201),(6, 2, -62032841788218),(5, 3, -94175475067823),(4, 1, -28770626614343),(3, 2, -62046102770670),(2, 1, -28775046941827),(1, 1, -28775046941827),(0, 1, -28777257105569)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,13,[]⟩,⟨5,32,[]⟩,⟨7,12,[]⟩,⟨11,3,[]⟩,⟨15,4,[]⟩]
def batchB005 : List Choice := [⟨21,31,[]⟩,⟨23,12,[]⟩,⟨31,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨131,6,[]⟩,⟨135,4,[]⟩,⟨139,3,[]⟩,⟨143,2,[]⟩,⟨151,4,[]⟩,⟨159,1,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R08972

namespace NOTTKernel.R08972
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08972

namespace NOTTKernel.R08972
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08972

namespace NOTTKernel.R08972
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08972

namespace NOTTKernel.R08972
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08972

namespace NOTTKernel.R08972
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08972

namespace NOTTKernel.R08972
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R08972

namespace NOTTKernel.R08972
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,63,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08972
