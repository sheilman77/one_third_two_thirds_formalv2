import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,127,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10059333879880,[],[[52221691352130000,7,7,8],[477783086478700000,6,8],[65926533200000000,1,0],[65926533200000000,1,1],[65926533200000000,1,2],[65926533200000000,1,3],[65926533200000000,1,4],[65926533200000000,1,5],[65926533200000000,1,6],[65926533200000000,1,7],[65926533200000000,1,8]]⟩
def wire : List Int := (([9,7,-47540532860196,29,0,0,0,4837164744666,0,0,1,1,0,4830572091346,0,1,0,6592653320,2,1,0,4830572091346,0,1,0,6592653320,3,2,1,6566287847009,0,2,2,-3471431511326,1,-3471431511326,5,2,1,4823979438026,0,1,1,13185306640,7,3,1,6559695193689] ++ ([0,2,5,-5207147266989,3,19777959960,11,3,1,6559695193689,0,1,3,19777959960,15,4,1,6553102540369,0,2,11,26370613280,7,26370613280,21,3,1,4817386784706,0,1,5,19777959960,23,4,1,6553102540369,0,2,21,-6942863022652,7,26370613280,31,5,1,6546509887049,0,2] ++ [23,32963266600,15,32963266600,43,4,1,6553102540369,0,1,11,26370613280,47,5,1,6546509887049,0,2,43,32963266600,15,32963266600,63,6,1,6539917233729,0,2,47,39555919920,31,39555919920,95,6,1,6539917233729,0,1,31,39555919920,127,7,1,6533324580409,0,2,95,46148573240])) ++ ([63,46148573240,255,8,1,6592653319,0,1,127,52213855416720,259,3,1,6559695193690,0,1,3,19777959957,263,4,1,6553102540370,0,2,259,26370613280,7,26370613276,267,4,1,6553102540370,0,2,259,26370613280,11,26370613276,271,5,1,6546509887050,0,3,267,32963266600,263,32963266600] ++ ([15,32963266595,279,5,1,6546509887050,0,2,263,32963266600,23,32963266595,287,6,1,6539917233730,0,3,279,39555919920,271,39555919920,31,39555919914,299,5,1,6546509887050,0,2,267,32963266600,43,32963266595,303,6,1,6539917233730,0,3,299,39555919920,271,39555919920,47,39555919914,319,7] ++ [1,6533324580410,0,3,303,46148573240,287,46148573240,63,46148573233,351,7,1,6533324580410,0,2,287,46148573240,95,46148573233,383,8,1,6526731927090,0,3,351,52741226560,319,52741226560,127,52741226552,511,9,1,0,0,2,383,58740587343810,255,59333879871])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,255,259,263,267,271,279,287,299,303,319,351,383,511],29,511,-47540532860196,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4837164744666,0,45488549953619,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,255,259,263,267,271,279,287,299,303,319,351,383,511]⟩] (HAppend.hAppend [⟨1,4830572091346,0,45481957300299,[(0, 6592653320)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,255,259,263,267,271,279,287,299,303,319,351,383,511]⟩] [⟨2,4830572091346,0,48966574118265,[(0, 6592653320)],[2,3,7,11,15,23,31,43,47,63,95,127,255,259,263,267,271,279,287,299,303,319,351,383,511]⟩])) (HAppend.hAppend [⟨3,6566287847009,0,52438005629591,[(2, -3471431511326),(1, -3471431511326)],[3,7,11,15,23,31,43,47,63,95,127,255,259,263,267,271,279,287,299,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4823979438026,0,45468771993659,[(1, 13185306640)],[5,7,15,21,23,31,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6559695193689,0,52418227669631,[(5, -5207147266989),(3, 19777959960)],[7,15,23,31,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,6559695193689,0,52418227669631,[(3, 19777959960)],[11,15,31,43,47,63,95,127,255,267,271,287,299,303,319,351,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6553102540369,0,52391857056351,[(11, 26370613280),(7, 26370613280)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4817386784706,0,45448994033699,[(5, 19777959960)],[21,23,31,63,95,127,255,279,287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6553102540369,0,52391857056351,[(21, -6942863022652),(7, 26370613280)],[23,31,63,95,127,255,279,287,319,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6546509887049,0,52358893789751,[(23, 32963266600),(15, 32963266600)],[31,63,95,127,255,287,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,6553102540369,0,52391857056351,[(11, 26370613280)],[43,47,63,127,255,299,303,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,6546509887049,0,52358893789751,[(43, 32963266600),(15, 32963266600)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6539917233729,0,52319337869831,[(47, 39555919920),(31, 39555919920)],[63,127,255,319,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,6539917233729,0,52319337869831,[(31, 39555919920)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6533324580409,0,52273189296591,[(95, 46148573240),(63, 46148573240)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,6592653319,0,59333879871,[(127, 52213855416720)],[255,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,6559695193690,0,58938366943410,[(3, 19777959957)],[259,263,267,271,279,287,299,303,319,351,383,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,6553102540370,0,58911996330130,[(259, 26370613280),(7, 26370613276)],[263,271,279,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,6553102540370,0,58911996330130,[(259, 26370613280),(11, 26370613276)],[267,271,287,299,303,319,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,6546509887050,0,58879033063530,[(267, 32963266600),(263, 32963266600),(15, 32963266595)],[271,287,303,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,6546509887050,0,58879033063530,[(263, 32963266600),(23, 32963266595)],[279,287,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,6539917233730,0,58839477143610,[(279, 39555919920),(271, 39555919920),(31, 39555919914)],[287,319,351,383,511]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,6546509887050,0,58879033063530,[(267, 32963266600),(43, 32963266595)],[299,303,319,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨24,6539917233730,0,58839477143610,[(299, 39555919920),(271, 39555919920),(47, 39555919914)],[303,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,6533324580410,0,58793328570370,[(303, 46148573240),(287, 46148573240),(63, 46148573233)],[319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,6533324580410,0,58793328570370,[(287, 46148573240),(95, 46148573233)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,6526731927090,0,58740587343810,[(351, 52741226560),(319, 52741226560),(127, 52741226552)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨28,0,0,0,[(383, 58740587343810),(255, 59333879871)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,95,127,255,259,263,267,271,279,287,299,303,319,351,383]⟩
def initial : Sparse.Cells := [(28, 166, 1070041446443467),(27, 141, -7232516441137621),(26, 41, -2108855088519256),(25, 75, -3844403205252228),(24, 27, -1379167932105006),(23, 6, -305557559270196),(22, 32, -1645797610760123),(21, 9, -465305572541228),(20, 14, -716452255115091),(19, 4, -203836892579862),(18, 5, -256538424133811),(17, 2, -101971187516490),(16, 25, 18651725107103),(15, 25, -1286694660310897),(14, 9, -464949569261910),(13, 16, -822898805379987),(12, 7, -358226127557517),(11, 2, -101918446289924),(10, 9, -465305572541190),(9, 4, -209063817806797),(8, 1, -47500976940276),(7, 5, -256538424133793),(6, 2, -101971187516484),(5, 3, -154699089683709),(4, 1, -47520754900236),(3, 2, -102010743436404),(2, 1, -47533940206876),(1, 1, -47533940206876),(0, 1, -47540532860196)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨299,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08956

namespace NOTTKernel.R08956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08956

namespace NOTTKernel.R08956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08956

namespace NOTTKernel.R08956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08956

namespace NOTTKernel.R08956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08956

namespace NOTTKernel.R08956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08956

namespace NOTTKernel.R08956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,127,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08956
