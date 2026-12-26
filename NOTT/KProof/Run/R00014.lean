import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00014
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,0,1,1,5],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002941186601,[],[[337539911485400000,0,0,1],[589005661427500000,0,1,2],[15479322837400000,0,2,3],[11399800183500000,0,3,4],[16555052917800000,0,4,5],[54909268210000000,1,4],[2956919801960000000,1,5],[4901977670000000,1,0],[4901977670000000,1,1],[4901977670000000,1,2],[4901977670000000,1,3]]⟩
def wire : List Int := (([6,3,-5455606354268,28,0,0,0,303143698085,0,0,1,1,1,302653500318,0,1,0,490197767,2,1,1,302653500318,0,1,0,3375889312621,3,2,1,302163302551,0,2,2,980395534,1,980395534,4,1,1,302653500318,0,1,0,5890546812042,5,2,1,302163302551] ++ ([0,2,4,980395534,1,5891037009809,6,2,1,302163302551,0,2,4,3376379510388,2,980395534,7,3,1,301673104784,0,3,6,1470593301,5,1470593301,3,1470593301,9,2,1,302163302551,0,1,1,155773623908,11,3,1,301673104784,0,2,9,1470593301,3,156263821675,13,3] ++ [1,301673104784,0,2,9,5891527207576,5,1470593301,15,4,1,301182907017,0,3,13,1960791068,11,1960791068,7,1960791068,17,2,1,297162573497,0,1,1,124979855477,19,3,1,296672375730,0,2,17,1470593301,3,130470782298,21,3,1,296672375730,0,2,17,5891527207576,5,130470782298])) ++ (([23,4,1,296182177963,0,3,21,1960791068,19,1960791068,7,135961709119,25,3,1,296672375730,0,2,17,156263821675,9,16472780463,27,4,1,296182177963,0,3,25,1960791068,19,156754019442,11,21963707284,29,4,1,296182177963,0,3,25,5892017405343,21,1960791068,13,21963707284,31,5] ++ [1,295691980196,0,4,29,2450988835,27,2450988835,23,2450988835,15,27454634105,37,3,1,6471322355,0,1,5,1052626469766,39,4,1,5981124588,0,2,37,1960791068,7,1348318449962,45,4,1,5981124588,0,2,37,1960791068,13,1348318449962,47,5,1,5490926821,0,3,45,2450988835]) ++ ([39,2450988835,15,1644010430158,53,4,1,980395534,0,2,37,135961709119,21,1182767920784,55,5,1,490197767,0,3,53,2450988835,39,141452635940,23,1478459900980,61,5,1,490197767,0,3,53,2450988835,45,27454634105,29,1478459900980,63,6,1,0,0,4,61,2941186602,55,2941186602] ++ [47,32945560926,31,1774151881176])))
def view : Image := ⟨[0,1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,37,39,45,47,53,55,61,63],28,63,-5455606354268,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,303143698085,0,1386656186325,[],[0,1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,37,39,45,47,53,55,61,63]⟩] (HAppend.hAppend [⟨1,302653500318,0,1386165988558,[(0, 490197767)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,37,39,45,47,53,55,61,63]⟩] [⟨2,302653500318,0,1386165988558,[(0, 3375889312621)],[2,3,6,7,11,15,19,23,27,31,39,47,55,63]⟩])) (HAppend.hAppend [⟨3,302163302551,0,1385185593024,[(2, 980395534),(1, 980395534)],[3,7,11,15,19,23,27,31,39,47,55,63]⟩] (HAppend.hAppend [⟨4,302653500318,0,1085963477075,[(0, 5890546812042)],[4,5,6,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63]⟩] [⟨5,302163302551,0,1084983081541,[(4, 980395534),(1, 5891037009809)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨6,302163302551,0,1385185593024,[(4, 3376379510388),(2, 980395534)],[6,7,15,23,31,39,47,55,63]⟩] (HAppend.hAppend [⟨7,301673104784,0,1383714999723,[(6, 1470593301),(5, 1470593301),(3, 1470593301)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨8,302163302551,0,1680387375453,[(1, 155773623908)],[9,11,13,15,25,27,29,31,45,47,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,301673104784,0,1678916782152,[(9, 1470593301),(3, 156263821675)],[11,15,27,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨10,301673104784,0,1378714270669,[(9, 5891527207576),(5, 1470593301)],[13,15,29,31,45,47,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,301182907017,0,1676955991084,[(13, 1960791068),(11, 1960791068),(7, 1960791068)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,297162573497,0,1484832471951,[(1, 124979855477)],[17,19,21,23,25,27,29,31,53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,296672375730,0,1483361878650,[(17, 1470593301),(3, 130470782298)],[19,23,27,31,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨14,296672375730,0,1188160096221,[(17, 5891527207576),(5, 130470782298)],[21,23,29,31,53,55,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,296182177963,0,1481401087582,[(21, 1960791068),(19, 1960791068),(7, 135961709119)],[23,31,55,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,296672375730,0,1778563661079,[(17, 156263821675),(9, 16472780463)],[25,27,29,31,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,296182177963,0,1776602870011,[(25, 1960791068),(19, 156754019442),(11, 21963707284)],[27,31,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,296182177963,0,1481401087582,[(25, 5892017405343),(21, 1960791068),(13, 21963707284)],[29,31,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,295691980196,0,1774151881176,[(29, 2450988835),(27, 2450988835),(23, 2450988835),(15, 27454634105)],[31,63]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨20,6471322355,0,32356611775,[(5, 1052626469766)],[37,39,45,47,53,55,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,5981124588,0,35396549761,[(37, 1960791068),(7, 1348318449962)],[39,47,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨22,5981124588,0,30395820707,[(37, 1960791068),(13, 1348318449962)],[45,47,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨23,5490926821,0,32945560926,[(45, 2450988835),(39, 2450988835),(15, 1644010430158)],[47,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨24,980395534,0,5392175437,[(37, 135961709119),(21, 1182767920784)],[53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨25,490197767,0,2941186602,[(53, 2450988835),(39, 141452635940),(23, 1478459900980)],[55,63]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨26,490197767,0,2941186602,[(53, 2450988835),(45, 27454634105),(29, 1478459900980)],[61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,0,0,0,[(61, 2941186602),(55, 2941186602),(47, 32945560926),(31, 1774151881176)],[63]⟩]))))))).toArray,[1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,37,39,45,47,53,55,61]⟩
def initial : Sparse.Cells := [(27, 108, 81401560911076),(26, 18, 33521850293641),(25, 25, 18529682767474),(24, 5, 8491496004502),(23, 25, 18456886811955),(22, 5, 8492939146371),(21, 8, 6151303109447),(20, 2, 2977094646148),(19, 40, -61023044256070),(18, 8, 4560207820228),(17, 8, -35035480722394),(16, 2, -10456742231479),(15, 12, -14998511189930),(14, 3, 1694174177764),(13, 3, -12600596550207),(12, 1, -5330136301024),(11, 12, -15947343460614),(10, 3, 1466967568201),(9, 3, -12518216703022),(8, 1, -5299342532593),(7, 6, -4919623818609),(6, 2, 1732583322049),(5, 2, 871841706616),(4, 1, 434940457774),(3, 2, -7532872407080),(2, 1, -2079717041647),(1, 1, -5455116156501),(0, 1, -5455606354268)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,82,[34,35,51,61,72,73,81]⟩]
def batchB001 : List Choice := [⟨2,20,[]⟩,⟨3,36,[1,10,24,25,33]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨9,16,[6,15]⟩,⟨11,10,[1,8]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB011 : List Choice := [⟨17,16,[6,7,15]⟩,⟨19,15,[1,2,3,13]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,5,[4]⟩,⟨27,3,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB011))⟩
end NOTTKernel.R00014

namespace NOTTKernel.R00014
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00014

namespace NOTTKernel.R00014
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00014

namespace NOTTKernel.R00014
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00014

namespace NOTTKernel.R00014
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00014

namespace NOTTKernel.R00014
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00014

namespace NOTTKernel.R00014
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00014

namespace NOTTKernel.R00014
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB011))
end NOTTKernel.R00014

namespace NOTTKernel.R00014
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,0,1,1,5],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00014
