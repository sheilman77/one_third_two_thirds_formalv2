import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,127,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10061165571832,[],[[52239946508740000,7,7,8],[477600534912600000,6,8],[67961746480000000,1,0],[67961746480000000,1,1],[67961746480000000,1,2],[67961746480000000,1,3],[67961746480000000,1,4],[67961746480000000,1,5],[67961746480000000,1,6],[67961746480000000,1,7],[67961746480000000,1,8]]⟩
def wire : List Int := (([9,7,-47530501775541,25,0,0,0,4837170920956,0,0,1,1,0,4830374746308,0,1,0,6796174648,2,1,0,4830374746308,0,1,0,6796174648,3,2,1,6566170939604,0,2,2,-3471592386592,1,-3471592386592,5,2,1,4823578571660,0,1,1,13592349296,7,3,1,6559374764956] ++ [0,2,5,-5207388579888,3,20388523944,11,3,1,6559374764956,0,1,3,20388523944,15,4,1,6552578590308,0,2,11,27184698592,7,27184698592,21,3,1,4816782397012,0,1,5,20388523944,23,4,1,6552578590308,0,2,21,-6943184773184,7,27184698592,31,5,1,6545782415660,0,2]) ++ ([23,33980873240,15,33980873240,47,5,1,6545782415660,0,1,15,33980873240,63,6,1,6538986241012,0,2,47,40777047888,31,40777047888,127,7,1,6532190066364,0,1,63,47573222536,255,8,1,2975370368,0,1,127,52233717567968,259,3,1,6563195569236,0,1,3,8926111104,263,4] ++ ([1,6556399394588,0,2,259,27184698592,7,11901481472,267,4,1,6556399394588,0,2,259,27184698592,11,11901481472,271,5,1,6549603219940,0,3,267,33980873240,263,33980873240,15,14876851840,279,5,1,6549603219940,0,2,263,33980873240,23,14876851840,287,6,1,6542807045292,0,3,279,40777047888] ++ [271,40777047888,31,17852222208,303,6,1,6542807045292,0,2,271,40777047888,47,17852222208,319,7,1,6536010870644,0,3,303,47573222536,287,47573222536,63,20827592576,383,8,1,6529214695996,0,2,319,54369397184,127,23802962944,511,9,1,0,0,2,383,58762932263964,255,26778333312])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,255,259,263,267,271,279,287,303,319,383,511],25,511,-47530501775541,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4837170920956,0,45480419319648,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,255,259,263,267,271,279,287,303,319,383,511]⟩] [⟨1,4830374746308,0,45473623145000,[(0, 6796174648)],[1,3,5,7,11,15,21,23,31,47,63,127,255,259,263,267,271,279,287,303,319,383,511]⟩]) (HAppend.hAppend [⟨2,4830374746308,0,48958807880888,[(0, 6796174648)],[2,3,7,11,15,23,31,47,63,127,255,259,263,267,271,279,287,303,319,383,511]⟩] (HAppend.hAppend [⟨3,6566170939604,0,52430400267480,[(2, -3471592386592),(1, -3471592386592)],[3,7,11,15,23,31,47,63,127,255,259,263,267,271,279,287,303,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4823578571660,0,45460030795704,[(1, 13592349296)],[5,7,15,21,23,31,47,63,127,255,263,271,279,287,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6559374764956,0,52410011743536,[(5, -5207388579888),(3, 20388523944)],[7,15,23,31,47,63,127,255,263,271,279,287,303,319,383,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,6559374764956,0,52410011743536,[(3, 20388523944)],[11,15,31,47,63,127,255,267,271,287,303,319,383,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6552578590308,0,52382827044944,[(11, 27184698592),(7, 27184698592)],[15,31,47,63,127,255,271,287,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,4816782397012,0,45439642271760,[(5, 20388523944)],[21,23,31,63,127,255,279,287,319,383,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6552578590308,0,52382827044944,[(21, -6943184773184),(7, 27184698592)],[23,31,63,127,255,279,287,319,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,6545782415660,0,52348846171704,[(23, 33980873240),(15, 33980873240)],[31,63,127,255,287,319,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6545782415660,0,52348846171704,[(15, 33980873240)],[47,63,127,255,303,319,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,6538986241012,0,52308069123816,[(47, 40777047888),(31, 40777047888)],[63,127,255,319,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6532190066364,0,52260495901280,[(63, 47573222536)],[127,255,383,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨14,2975370368,0,26778333312,[(127, 52233717567968)],[255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6563195569236,0,58966817503404,[(3, 8926111104)],[259,263,267,271,279,287,303,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,6556399394588,0,58939632804812,[(259, 27184698592),(7, 11901481472)],[263,271,279,287,303,319,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,6556399394588,0,58939632804812,[(259, 27184698592),(11, 11901481472)],[267,271,287,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,6549603219940,0,58905651931572,[(267, 33980873240),(263, 33980873240),(15, 14876851840)],[271,287,303,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,6549603219940,0,58905651931572,[(263, 33980873240),(23, 14876851840)],[279,287,319,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,6542807045292,0,58864874883684,[(279, 40777047888),(271, 40777047888),(31, 17852222208)],[287,319,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6542807045292,0,58864874883684,[(271, 40777047888),(47, 17852222208)],[303,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6536010870644,0,58817301661148,[(303, 47573222536),(287, 47573222536),(63, 20827592576)],[319,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,6529214695996,0,58762932263964,[(319, 54369397184),(127, 23802962944)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨24,0,0,0,[(383, 58762932263964),(255, 26778333312)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,255,259,263,267,271,279,287,303,319,383]⟩
def initial : Sparse.Cells := [(24, 93, 600955502057795),(23, 79, -4052694616875571),(22, 65, -3336293396636037),(21, 19, -972146557108791),(20, 32, -1645930162519432),(19, 9, -465339255059797),(18, 14, -716495385063774),(17, 4, -203844390319716),(16, 5, -256549990669729),(15, 2, -101972743752762),(14, 14, 11003573413842),(13, 14, -720268472537710),(12, 14, -720934497653214),(11, 5, -256311311826489),(10, 9, -465194064497157),(9, 4, -209018676163628),(8, 1, -47489724727653),(7, 5, -256481216192689),(6, 2, -101949818927082),(5, 3, -154667320758567),(4, 1, -47510113251597),(3, 2, -101990595974970),(2, 1, -47523705600893),(1, 1, -47523705600893),(0, 1, -47530501775541)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09676

namespace NOTTKernel.R09676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09676

namespace NOTTKernel.R09676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09676

namespace NOTTKernel.R09676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09676

namespace NOTTKernel.R09676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09676

namespace NOTTKernel.R09676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09676

namespace NOTTKernel.R09676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,127,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09676
