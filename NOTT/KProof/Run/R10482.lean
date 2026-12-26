import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033349448367,[],[[37978561437230000,7,6,7],[31598202078010000,7,7,8],[304232364847600000,6,8],[37054942630000000,1,0],[37054942630000000,1,1],[37054942630000000,1,2],[37054942630000000,1,3],[37054942630000000,1,4],[37054942630000000,1,5],[37054942630000000,1,6],[37054942630000000,1,7],[37054942630000000,1,8]]⟩
def wire : List Int := (([9,7,-29136887500803,24,0,0,0,3075673096840,0,0,1,1,0,3071967602577,0,1,0,3705494263,2,1,0,3071967602577,0,1,0,3705494263,3,2,1,3068262108314,0,2,2,7410988526,1,7410988526,5,2,1,4136571520272,0,1,1,-2129207835390,7,3,1,4132866026009] ++ [0,2,5,11116482789,3,-3193811753085,15,4,1,4129160531746,0,1,7,14821977052,23,4,1,4129160531746,0,1,7,14821977052,31,5,1,4125455037483,0,2,23,18527471315,15,18527471315,47,5,1,4125455037483,0,1,15,18527471315,63,6,1,5065706687743,0,2,47,-5641509901560]) ++ ([31,-5641509901560,127,7,1,320187905235,0,1,63,33218631477556,191,7,1,4914663816754,0,1,63,1057300096923,255,8,1,169145034246,0,2,191,37964150260064,127,1208342967912,261,3,1,3967426486026,0,1,5,507435102738,263,4,1,3963720991763,0,2,261,14821977052,7,676580136984,271,5] ++ ([1,3960015497500,0,2,263,18527471315,15,845725171230,279,5,1,3960015497500,0,2,263,18527471315,23,845725171230,287,6,1,3956310003237,0,3,279,22232965578,271,22232965578,31,1014870205476,303,6,1,3956310003237,0,2,271,22232965578,47,1014870205476,319,7,1,4896561653497,0,3,303,-6581761551820] ++ [287,-6581761551820,63,1184015239722,383,8,1,151042870989,0,2,319,37964150260064,127,1353160273968,447,8,1,4745518782508,0,2,319,1208342967912,191,1353160273968,511,9,1,0,0,3,447,42709669042572,383,1359385838901,255,1522305308214])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,261,263,271,279,287,303,319,383,447,511],24,511,-29136887500803,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3075673096840,0,27140321866936,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,261,263,271,279,287,303,319,383,447,511]⟩] [⟨1,3071967602577,0,27136616372673,[(0, 3705494263)],[1,3,5,7,15,23,31,47,63,127,191,255,261,263,271,279,287,303,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,3071967602577,0,27136616372673,[(0, 3705494263)],[2,3,7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend [⟨3,3068262108314,0,27129205384147,[(2, 7410988526),(1, 7410988526)],[3,7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4136571520272,0,30334133620021,[(1, -2129207835390)],[5,7,15,23,31,47,63,127,191,255,261,263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4132866026009,0,30323017137232,[(5, 11116482789),(3, -3193811753085)],[7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,4129160531746,0,30308195160180,[(7, 14821977052)],[15,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4129160531746,0,30308195160180,[(7, 14821977052)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,4125455037483,0,30289667688865,[(23, 18527471315),(15, 18527471315)],[31,63,127,191,255,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,4125455037483,0,30289667688865,[(15, 18527471315)],[47,63,127,191,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,5065706687743,0,35931177590425,[(47, -5641509901560),(31, -5641509901560)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨11,320187905235,0,2712546112869,[(63, 33218631477556)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,4914663816754,0,39486455568278,[(63, 1057300096923)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,169145034246,0,1522305308214,[(191, 37964150260064),(127, 1208342967912)],[255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,3967426486026,0,32797356961090,[(5, 507435102738)],[261,263,271,279,287,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3963720991763,0,32782534984038,[(261, 14821977052),(7, 676580136984)],[263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3960015497500,0,32764007512723,[(263, 18527471315),(15, 845725171230)],[271,287,303,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3960015497500,0,32764007512723,[(263, 18527471315),(23, 845725171230)],[279,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,3956310003237,0,32741774547145,[(279, 22232965578),(271, 22232965578),(31, 1014870205476)],[287,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,3956310003237,0,32741774547145,[(271, 22232965578),(47, 1014870205476)],[303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,4896561653497,0,39323536098965,[(303, -6581761551820),(287, -6581761551820),(63, 1184015239722)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨21,151042870989,0,1359385838901,[(319, 37964150260064),(127, 1353160273968)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,4745518782508,0,42709669042572,[(319, 1208342967912),(191, 1353160273968)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 42709669042572),(383, 1359385838901),(255, 1522305308214)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,191,255,261,263,271,279,287,303,319,383,447]⟩
def initial : Sparse.Cells := [(23, 114, 399303466555578),(22, 48, -1725543715889595),(21, 48, -2615249069970),(20, 39, -1456218474193428),(19, 10, -310425668004524),(18, 20, -620851336009048),(17, 7, -217835518823760),(16, 7, -217835518823760),(15, 4, -124600831252527),(14, 1, -30754954739192),(13, 18, -15253698343413),(12, 9, -328629059910447),(11, 9, -39177077484750),(10, 9, -338144760782754),(9, 3, -95790390556238),(8, 6, -191580781112476),(7, 3, -95845972970183),(6, 3, -95845972970183),(5, 3, -95890438901339),(4, 1, -31262389841930),(3, 2, -58251542036028),(2, 1, -29133182006540),(1, 1, -29133182006540),(0, 1, -29136887500803)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,3,[1]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10482

namespace NOTTKernel.R10482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10482

namespace NOTTKernel.R10482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10482

namespace NOTTKernel.R10482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10482

namespace NOTTKernel.R10482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10482

namespace NOTTKernel.R10482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10482

namespace NOTTKernel.R10482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10482
