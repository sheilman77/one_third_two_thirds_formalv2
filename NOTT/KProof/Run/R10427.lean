import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,63,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047639288529,[],[[10350457025800000,2,6,7],[47899077446250000,7,7,8],[10006166229718000000,32,8,500,4721,9442,3],[52932542810000000,1,0],[52932542810000000,1,1],[52932542810000000,1,2],[52932542810000000,1,3],[52932542810000000,1,4],[52932542810000000,1,5],[52932542810000000,1,6],[52932542810000000,1,7],[52932542810000000,1,8]]⟩
def wire : List Int := (([9,7,-42815536915609,25,0,0,0,5050722403387,0,0,1,1,0,5045429149106,0,1,0,5293254281,2,1,0,5045429149106,0,1,0,5293254281,3,2,1,5040135894825,0,2,2,10586508562,1,10586508562,5,2,1,5040135894825,0,1,1,10586508562,7,3,1,6225374210471] ++ [0,2,5,-3555714946938,3,-3555714946938,15,4,1,6220080956190,0,1,7,21173017124,23,4,1,6220080956190,0,1,7,21173017124,31,5,1,6214787701909,0,2,23,26466271405,15,26466271405,47,5,1,6214787701909,0,1,15,26466271405,63,6,1,6209494447628,0,2,47,31759525686]) ++ ([31,31759525686,111,6,1,6002485307112,0,1,47,1273814368782,127,7,1,5997192052831,0,2,111,37052779967,63,1486116763579,191,7,1,430771019312,0,1,63,40451063998212,255,8,1,218468624515,0,2,191,1698419158376,127,46229787426528,263,4,1,6006905585956,0,1,7,873874498060,271,5] ++ ([1,6001612331675,0,2,263,26466271405,15,1092343122575,279,5,1,6001612331675,0,2,263,26466271405,23,1092343122575,287,6,1,5996319077394,0,3,279,31759525686,271,31759525686,31,1310811747090,303,6,1,5996319077394,0,2,271,31759525686,47,1310811747090,319,7,1,5991025823113,0,3,303,37052779967] ++ [287,37052779967,63,1529280371605,367,7,1,5784016682597,0,2,303,1486116763579,111,1529280371605,383,8,1,5778723428316,0,3,367,42346034248,319,1698419158376,127,1747748996120,447,8,1,212302394797,0,2,319,46229787426528,191,1747748996120,511,9,1,0,0,3,447,1910721553173,383,52008510854844,255,1966217620635])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511],25,511,-42815536915609,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5050722403387,0,40649098177625,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩] [⟨1,5045429149106,0,40643804923344,[(0, 5293254281)],[1,3,5,7,15,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩]) (HAppend.hAppend [⟨2,5045429149106,0,40643804923344,[(0, 5293254281)],[2,3,7,15,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩] (HAppend.hAppend [⟨3,5040135894825,0,40633218414782,[(2, 10586508562),(1, 10586508562)],[3,7,15,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5040135894825,0,40633218414782,[(1, 10586508562)],[5,7,15,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6225374210471,0,44188933361720,[(5, -3555714946938),(3, -3555714946938)],[7,15,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,6220080956190,0,44167760344596,[(7, 21173017124)],[15,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6220080956190,0,44167760344596,[(7, 21173017124)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6214787701909,0,44141294073191,[(23, 26466271405),(15, 26466271405)],[31,63,127,191,255,287,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,6214787701909,0,44141294073191,[(15, 26466271405)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,6209494447628,0,44109534547505,[(47, 31759525686),(31, 31759525686)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨11,6002485307112,0,48233057827130,[(47, 1273814368782)],[111,127,255,367,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,5997192052831,0,48196005047163,[(111, 37052779967),(63, 1486116763579)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,430771019312,0,3658470549293,[(63, 40451063998212)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨14,218468624515,0,1966217620635,[(191, 1698419158376),(127, 46229787426528)],[255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6006905585956,0,48235787556759,[(7, 873874498060)],[263,271,279,287,303,319,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,6001612331675,0,48209321285354,[(263, 26466271405),(15, 1092343122575)],[271,287,303,319,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,6001612331675,0,48209321285354,[(263, 26466271405),(23, 1092343122575)],[279,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,5996319077394,0,48177561759668,[(279, 31759525686),(271, 31759525686),(31, 1310811747090)],[287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,5996319077394,0,48177561759668,[(271, 31759525686),(47, 1310811747090)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,5991025823113,0,48140508979701,[(303, 37052779967),(287, 37052779967),(63, 1529280371605)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨21,5784016682597,0,52050856889092,[(303, 1486116763579),(111, 1529280371605)],[367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,5778723428316,0,52008510854844,[(367, 42346034248),(319, 1698419158376),(127, 1747748996120)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,212302394797,0,1910721553173,[(319, 46229787426528),(191, 1747748996120)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 1910721553173),(383, 52008510854844),(255, 1966217620635)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447]⟩
def initial : Sparse.Cells := [(24, 126, 630591691572654),(23, 45, 5185489842135),(22, 60, -2601897221760000),(21, 12, -524029731249024),(20, 36, -1622392414892460),(19, 9, -406890867908871),(18, 18, -813781735817742),(17, 6, -272090661870732),(16, 6, -272090661870732),(15, 3, -136444492804932),(14, 21, -20480267726241),(13, 9, -52424183585493),(12, 12, -538099305684468),(11, 3, -135101755327179),(10, 9, -416483759569401),(9, 3, -138923198433525),(8, 6, -277846396867050),(7, 3, -139002597247740),(6, 3, -139002597247740),(5, 3, -139066116299112),(4, 1, -42799657152766),(3, 2, -85599314305532),(2, 1, -42810243661328),(1, 1, -42810243661328),(0, 1, -42815536915609)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[1]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10427

namespace NOTTKernel.R10427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10427

namespace NOTTKernel.R10427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10427

namespace NOTTKernel.R10427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10427

namespace NOTTKernel.R10427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10427

namespace NOTTKernel.R10427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10427

namespace NOTTKernel.R10427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,63,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10427
