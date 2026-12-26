import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020978292439,[],[[26951031692210000,7,3,4],[22298529698970000,7,6,7],[23799406916620000,7,7,8],[13475515846105000000,32,8,200,1849,9245,3],[23309213820000000,1,0],[23309213820000000,1,1],[23309213820000000,1,2],[23309213820000000,1,3],[23309213820000000,1,4],[23309213820000000,1,5],[23309213820000000,1,6],[23309213820000000,1,7],[23309213820000000,1,8]]⟩
def wire : List Int := (([9,7,-22616024370201,20,0,0,0,2716081461656,0,0,1,1,0,2713750540274,0,1,0,2330921382,2,1,0,2713750540274,0,1,0,2330921382,3,2,1,2711419618892,0,2,2,4661842764,1,4661842764,5,2,1,2711419618892,0,1,1,4661842764,7,3,1,3378956590220] ++ [0,2,5,-2002610913984,3,-2002610913984,15,4,1,11654606908,0,1,7,13469207933248,23,4,1,6663263096972,0,1,7,-13137226027008,31,5,1,3295961113660,0,2,23,16836509916560,15,-16421532533760,47,5,1,9323685526,0,1,15,11654606910,63,6,1,3847860147946,0,2,47,-23031218774520]) ++ ([31,-3311394205716,127,7,1,1061446301000,0,1,63,19504896928622,191,7,1,3103907245887,0,1,63,5207670314413,255,8,1,317493398941,0,2,191,22291310775568,127,5951623216472,279,5,1,6345769698031,0,1,23,1587466994705,287,6,1,2978467714719,0,2,279,20203811899872,31,1904960393646,319,7] ++ [1,3530366749005,0,2,287,-3863293240002,63,2222453792587,383,8,1,743952902059,0,2,319,22291310775568,127,2539947191528,447,8,1,2786413846946,0,2,319,5951623216472,191,2539947191528,511,9,1,0,0,3,447,25077724622514,383,6695576118531,255,2857440590469]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,279,287,319,383,447,511],20,511,-22616024370201,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2716081461656,0,16767986351363,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,279,287,319,383,447,511]⟩] [⟨1,2713750540274,0,16765655429981,[(0, 2330921382)],[1,3,5,7,15,23,31,47,63,127,191,255,279,287,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,2713750540274,0,16765655429981,[(0, 2330921382)],[2,3,7,15,23,31,47,63,127,191,255,279,287,319,383,447,511]⟩] [⟨3,2711419618892,0,16760993587217,[(2, 4661842764),(1, 4661842764)],[3,7,15,23,31,47,63,127,191,255,279,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2711419618892,0,16760993587217,[(1, 4661842764)],[5,7,15,23,31,47,63,127,191,255,279,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3378956590220,0,18763604501201,[(5, -2002610913984),(3, -2002610913984)],[7,15,23,31,47,63,127,191,255,279,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,11654606908,0,5294396567953,[(7, 13469207933248)],[15,31,47,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,6663263096972,0,41839076446407,[(7, -13137226027008)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,3295961113660,0,25002566529847,[(23, 16836509916560),(15, -16421532533760)],[31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,9323685526,0,5282741961043,[(15, 11654606910)],[47,63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,3847860147946,0,28313960735563,[(47, -23031218774520),(31, -3311394205716)],[63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,1061446301000,0,8809063806941,[(63, 19504896928622)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,3103907245887,0,25148751366037,[(63, 5207670314413)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,317493398941,0,2857440590469,[(191, 22291310775568),(127, 5951623216472)],[255,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨14,6345769698031,0,45327405553969,[(23, 1587466994705)],[279,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2978467714719,0,25123593654097,[(279, 20203811899872),(31, 1904960393646)],[287,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,3530366749005,0,28986886894099,[(287, -3863293240002),(63, 2222453792587)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,743952902059,0,6695576118531,[(319, 22291310775568),(127, 2539947191528)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,2786413846946,0,25077724622514,[(319, 5951623216472),(191, 2539947191528)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 25077724622514),(383, 6695576118531),(255, 2857440590469)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,191,255,279,287,319,383,447]⟩
def initial : Sparse.Cells := [(19, 72, 162438417989427),(18, 27, -555348440926644),(17, 27, -132559025335035),(16, 18, -464422877625996),(15, 9, -181871983848648),(14, 3, -108484204657026),(13, 18, -58967166385551),(12, 9, -220914305920896),(11, 9, -92239266393015),(10, 9, -267783338750613),(9, 3, -33392339939643),(8, 6, -145428977253114),(7, 3, -113246605641141),(6, 3, -33427303760373),(5, 3, -73834927560117),(4, 1, -22609031606055),(3, 2, -45218063212110),(2, 1, -22613693448819),(1, 1, -22613693448819),(0, 1, -22616024370201)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,13,[]⟩,⟨5,13,[]⟩,⟨7,8,[]⟩,⟨15,7,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨127,2,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10485

namespace NOTTKernel.R10485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10485

namespace NOTTKernel.R10485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10485

namespace NOTTKernel.R10485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10485

namespace NOTTKernel.R10485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10485

namespace NOTTKernel.R10485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10485

namespace NOTTKernel.R10485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10485
