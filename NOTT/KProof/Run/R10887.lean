import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,3,11,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219201139088126368598554,[],[[21568579229528567717458300000,4,2,3],[18265295575906313519249100000,4,4,5],[4081865105578255938164630000,7,5,6],[336035692513900000,24,6,1214711769170000,8602688867880647],[6413385597323383712220000000,1,0],[6413385597323383712220000000,1,1],[6413385597323383712220000000,1,2],[6413385597323383712220000000,1,3],[6413385597323383712220000000,1,4],[6413385597323383712220000000,1,5],[6413385597323383712220000000,1,6]]⟩
def wire : List Int := (([7,0,-20901641643394,27,0,0,1,3397315239296,0,0,1,1,1,3521300101398,0,1,0,-123984862102,3,2,1,4589969087677,0,1,1,-2137337972558,5,2,1,1611142791466,0,1,1,3820314619864,7,3,1,2679811777745,0,2,5,-3206006958837,3,5730471929796,11,3,1,6340505047176] ++ ([0,1,3,-5251607878497,15,4,1,4430347737244,0,2,11,7640629239728,7,-7002143837996,19,3,1,2971548697856,0,1,3,4855261169463,23,4,1,1061391387924,0,2,19,7640629239728,7,6473681559284,27,4,1,4722084657355,0,2,19,-7002143837996,11,6473681559284,31,5,1,2811927347423,0,3] ++ [27,9550786549660,23,-8752679797495,15,8092101949105,43,4,1,3533857458919,0,1,11,11226590353028,47,5,1,1623700148987,0,2,43,9550786549660,15,14033237941285,59,5,1,1915437069098,0,2,43,8092101949105,27,14033237941285,63,6,1,5279759166,0,3,59,11460943859592,47,9710522338926,31,16839885529542,67,3])) ++ ([1,4584689328511,0,1,3,15839277498,71,4,1,2674532018579,0,2,67,7640629239728,7,21119036664,75,4,1,6335225288010,0,2,67,-7002143837996,11,21119036664,79,5,1,4425067978078,0,3,75,9550786549660,71,-8752679797495,15,26398795830,83,4,1,2966268938690,0,2,67,6473681559284,19,21119036664] ++ ([87,5,1,1056111628758,0,3,83,9550786549660,71,8092101949105,23,26398795830,91,5,1,4716804898189,0,3,83,-8752679797495,75,8092101949105,27,26398795830,95,6,1,2806647588257,0,4,91,11460943859592,87,-10503215756994,79,9710522338926,31,31678554996,107,5,1,3528577699753,0,2,75,14033237941285,43,26398795830] ++ [111,6,1,1618420389821,0,3,107,11460943859592,79,16839885529542,47,31678554996,123,6,1,1910157309932,0,3,107,9710522338926,91,16839885529542,59,31678554996,127,7,1,0,0,4,123,13371101169524,111,11328942728747,95,19646533117799,63,36958314162])))
def view : Image := ⟨[0,1,3,5,7,11,15,19,23,27,31,43,47,59,63,67,71,75,79,83,87,91,95,107,111,123,127],27,127,-20901641643394,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3397315239296,0,15088168404418,[],[0,1,3,5,7,11,15,19,23,27,31,43,47,59,63,67,71,75,79,83,87,91,95,107,111,123,127]⟩] (HAppend.hAppend [⟨1,3521300101398,0,15212153266520,[(0, -123984862102)],[1,3,5,7,11,15,19,23,27,31,43,47,59,63,67,71,75,79,83,87,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨2,4589969087677,0,20328317535289,[(1, -2137337972558)],[3,7,11,15,19,23,27,31,43,47,59,63,67,71,75,79,83,87,91,95,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨3,1611142791466,0,11391838646656,[(1, 3820314619864)],[5,7,15,23,31,47,63,71,79,87,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨4,2679811777745,0,14597845605493,[(5, -3206006958837),(3, 5730471929796)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨5,6340505047176,0,30524857555776,[(3, -5251607878497)],[11,15,27,31,43,47,59,63,75,79,91,95,107,111,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,4430347737244,0,23780718594373,[(11, 7640629239728),(7, -7002143837996)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2971548697856,0,15764793285937,[(3, 4855261169463)],[19,23,27,31,59,63,83,87,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,1061391387924,0,8124164046209,[(19, 7640629239728),(7, 6473681559284)],[23,31,63,87,95,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,4722084657355,0,25531140115039,[(19, -7002143837996),(11, 6473681559284)],[27,31,59,63,91,95,123,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,2811927347423,0,16876843843704,[(27, 9550786549660),(23, -8752679797495),(15, 8092101949105)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,3533857458919,0,19298267202748,[(11, 11226590353028)],[43,47,59,63,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1623700148987,0,9747480653088,[(43, 9550786549660),(15, 14033237941285)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨13,1915437069098,0,11497902173754,[(43, 8092101949105),(27, 14033237941285)],[59,63,123,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,5279759166,0,36958314162,[(59, 11460943859592),(47, 9710522338926),(31, 16839885529542)],[63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,4584689328511,0,24876048549638,[(3, 15839277498)],[67,71,75,79,83,87,91,95,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,2674532018579,0,17235419309910,[(67, 7640629239728),(7, 21119036664)],[71,79,87,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,6335225288010,0,36823124529624,[(67, -7002143837996),(11, 21119036664)],[75,79,91,95,107,111,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,4425067978078,0,28168828258289,[(75, 9550786549660),(71, -8752679797495),(15, 26398795830)],[79,95,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,2966268938690,0,18694103910465,[(67, 6473681559284),(19, 21119036664)],[83,87,91,95,123,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1056111628758,0,9143317360805,[(83, 9550786549660),(71, 8092101949105),(23, 26398795830)],[87,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,4716804898189,0,30210986699066,[(83, -8752679797495),(75, 8092101949105),(27, 26398795830)],[91,95,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,2806647588257,0,19646533117799,[(91, 11460943859592),(87, -10503215756994),(79, 9710522338926),(31, 31678554996)],[95,127]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,3528577699753,0,22789886588339,[(75, 14033237941285),(43, 26398795830)],[107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,1618420389821,0,11328942728747,[(107, 11460943859592),(79, 16839885529542),(47, 31678554996)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨25,1910157309932,0,13371101169524,[(107, 9710522338926),(91, 16839885529542),(59, 31678554996)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,0,0,0,[(123, 13371101169524),(111, 11328942728747),(95, 19646533117799),(63, 36958314162)],[127]⟩]))))))).toArray,[0,1,3,5,7,11,15,19,23,27,31,43,47,59,63,67,71,75,79,83,87,91,95,107,111,123]⟩
def initial : Sparse.Cells := [(26, 72, 238147457160322),(25, 12, -87673902260858),(24, 15, -108118827193899),(23, 3, -47637829683562),(22, 30, -489585412918110),(21, 6, -142021846320612),(20, 8, -80374544202323),(19, 2, -34960027913199),(18, 8, -191550103729883),(17, 2, -58542722358439),(16, 3, -53308069280227),(15, 1, -23147125200556),(14, 15, 3187876321296),(13, 3, -28280142115702),(12, 4, -38159523815550),(11, 1, -17187982003523),(10, 8, -138316462918268),(9, 2, -47250737943854),(8, 3, -35563522343022),(7, 1, -18307703308591),(6, 3, -72622042185542),(5, 1, -28414572356551),(4, 2, -37843811392727),(3, 1, -17205311885632),(2, 1, -23162964478054),(1, 1, -21025626505496),(0, 1, -20901641643394)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,7,[]⟩,⟨1,6,[]⟩,⟨3,4,[]⟩,⟨5,5,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,2,[]⟩,⟨23,2,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10887

namespace NOTTKernel.R10887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10887

namespace NOTTKernel.R10887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10887

namespace NOTTKernel.R10887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10887

namespace NOTTKernel.R10887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10887

namespace NOTTKernel.R10887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10887

namespace NOTTKernel.R10887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,3,11,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10887
