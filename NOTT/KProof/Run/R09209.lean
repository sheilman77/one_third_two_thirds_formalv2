import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,47,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012432872060,[],[[220328095513300000,4,4,5],[38292871433000000,7,5,6],[6907237913300000,4,7,8],[695262035559000000000,5,6,8],[32030974868740000000,32,8,100,997,9970,5],[13814302290000000,1,0],[13814302290000000,1,1],[13814302290000000,1,2],[13814302290000000,1,3],[13814302290000000,1,4],[13814302290000000,1,5],[13814302290000000,1,6],[13814302290000000,1,7],[13814302290000000,1,8]]⟩
def wire : List Int := (([9,7,-29854509796968,28,0,0,0,3215530358930,0,0,1,1,0,3214148928701,0,1,0,1381430229,2,1,0,3214148928701,0,1,0,1381430229,3,2,1,3212767498472,0,2,2,2762860458,1,2762860458,5,2,1,3373166352006,0,1,1,-318034846610,7,3,1,3371784921777] ++ ([0,2,5,4144290687,3,-477052269915,11,3,1,4858417423270,0,1,3,-4936949774394,15,4,1,5177833700109,0,2,11,-1277665107356,7,-7224195113328,21,3,1,1008105113111,0,1,5,7095183716685,23,4,1,1006723682882,0,2,21,5525720916,7,9460244955580,31,5,1,2812772461214,0,2] ++ [23,-9030243891660,15,11825306194475,47,5,1,2443306377914,0,1,15,13672636610975,63,6,1,78245139019,0,2,47,14190367433370,31,16407163933170,75,4,1,7295799065223,0,1,11,-9749526567812,79,5,1,7620243811263,0,2,75,-1622223730200,15,-12212050555770,95,6,1,5255182572368,0,2,79,14190367433370])) ++ ([31,-14654460666924,111,6,1,4885716489068,0,2,79,16407163933170,47,-14654460666924,127,7,1,2520655250173,0,3,111,16555428672265,95,19141691255365,63,-17096870778078,175,6,1,2367824099352,0,1,47,452893671372,191,7,1,2762860457,0,2,175,16555428672265,63,528375949934,239,7,1,4810234210506,0,2] ++ ([175,-17096870778078,111,528375949934,255,8,1,2445172971611,0,3,239,18920489911160,191,-19539280889232,127,603858228496,335,6,1,5175070839652,0,1,79,14671037829666,351,7,1,2810009600757,0,2,335,16555428672265,95,17116210801277,367,7,1,2440543517457,0,2,335,19141691255365,111,17116210801277,383,8,1,75482278562] ++ [0,3,367,18920489911160,351,21876218577560,127,19561383772888,495,8,1,2365061238895,0,2,367,603858228496,239,19561383772888,511,9,1,0,0,3,495,21285551150055,383,679340507058,255,22006556744499])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,175,191,239,255,335,351,367,383,495,511],28,511,-29854509796968,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3215530358930,0,17156627867931,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] (HAppend.hAppend [⟨1,3214148928701,0,17155246437702,[(0, 1381430229)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] [⟨2,3214148928701,0,19358527392834,[(0, 1381430229)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩])) (HAppend.hAppend [⟨3,3212767498472,0,19355764532376,[(2, 2762860458),(1, 2762860458)],[3,7,11,15,23,31,47,63,75,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3373166352006,0,17473281284312,[(1, -318034846610)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3371784921777,0,19832816802291,[(5, 4144290687),(3, -477052269915)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4858417423270,0,29580990742190,[(3, -4936949774394)],[11,15,31,47,63,75,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5177833700109,0,30858655849546,[(11, -1277665107356),(7, -7224195113328)],[15,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1008105113111,0,10378097567627,[(5, 7095183716685)],[21,23,31,63,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1006723682882,0,10372571846711,[(21, 5525720916),(7, 9460244955580)],[23,31,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2812772461214,0,19402815738371,[(23, -9030243891660),(15, 11825306194475)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,2443306377914,0,17186019238571,[(15, 13672636610975)],[47,63,111,127,175,191,239,255,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,78245139019,0,2995651805201,[(47, 14190367433370),(31, 16407163933170)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨13,7295799065223,0,51500981422465,[(11, -9749526567812)],[75,79,95,111,127,239,255,335,351,367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,7620243811263,0,53123205152665,[(75, -1622223730200),(15, -12212050555770)],[79,95,111,127,239,255,335,351,367,383,495,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨15,5255182572368,0,39382415535311,[(79, 14190367433370),(31, -14654460666924)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨16,4885716489068,0,36716041219495,[(79, 16407163933170),(47, -14654460666924)],[111,127,239,255,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,2520655250173,0,20240724279946,[(111, 16555428672265),(95, 19141691255365),(63, -17096870778078)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨18,2367824099352,0,19022704527532,[(47, 452893671372)],[175,191,239,255,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,2762860457,0,2467275855267,[(175, 16555428672265),(63, 528375949934)],[191,255,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨20,4810234210506,0,40846934922943,[(175, -17096870778078),(111, 528375949934)],[239,255,495,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,2445172971611,0,22006556744499,[(239, 18920489911160),(191, -19539280889232),(127, 603858228496)],[255,511]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨22,5175070839652,0,38741521673583,[(79, 14671037829666)],[335,351,367,383,495,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,2810009600757,0,22555559084618,[(335, 16555428672265),(95, 17116210801277)],[351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,2440543517457,0,19599830418218,[(335, 19141691255365),(111, 17116210801277)],[367,383,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,75482278562,0,679340507058,[(367, 18920489911160),(351, 21876218577560),(127, 19561383772888)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨26,2365061238895,0,21285551150055,[(367, 603858228496),(239, 19561383772888)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(495, 21285551150055),(383, 679340507058),(255, 22006556744499)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,175,191,239,255,335,351,367,383,495]⟩
def initial : Sparse.Cells := [(27, 198, 263993994614390),(26, 36, -570415228238768),(25, 84, 2789976403802),(24, 19, -308605309182762),(23, 23, -463248923258852),(22, 7, -235305519719662),(21, 78, -1708236623616418),(20, 17, -605826749536526),(19, 19, -168597666059236),(18, 5, -113996749179365),(17, 42, -909576245211800),(16, 12, -412686157865979),(15, 16, -617690777065477),(14, 7, -338002784527324),(13, 2, -89073683696974),(12, 14, -144775323540272),(11, 5, -116261217536225),(10, 9, -247130418569427),(9, 4, -85511573384062),(8, 1, -23075979496664),(7, 5, -184624400591100),(6, 2, -69574630561350),(5, 3, -90821854475054),(4, 1, -30171163213349),(3, 2, -59700731012562),(2, 1, -29853128366739),(1, 1, -29853128366739),(0, 1, -29854509796968)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,67,[]⟩]
def batchB001 : List Choice := [⟨5,95,[]⟩]
def batchB002 : List Choice := [⟨7,48,[]⟩,⟨11,18,[]⟩,⟨15,23,[]⟩]
def batchB005 : List Choice := [⟨21,55,[]⟩,⟨23,29,[]⟩]
def batchB007 : List Choice := [⟨31,12,[]⟩,⟨47,12,[]⟩,⟨63,7,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,2,[]⟩,⟨191,1,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB005 batchB007)))⟩
end NOTTKernel.R09209

namespace NOTTKernel.R09209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09209

namespace NOTTKernel.R09209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09209

namespace NOTTKernel.R09209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09209

namespace NOTTKernel.R09209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09209

namespace NOTTKernel.R09209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09209

namespace NOTTKernel.R09209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09209

namespace NOTTKernel.R09209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09209

namespace NOTTKernel.R09209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09209

namespace NOTTKernel.R09209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB005 passB007)))
end NOTTKernel.R09209

namespace NOTTKernel.R09209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,47,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09209
