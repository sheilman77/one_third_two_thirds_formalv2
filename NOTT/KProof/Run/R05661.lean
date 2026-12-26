import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,7,79],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10074601588392,[],[[33728801159770000,7,4,5],[33135599420110000,7,5,6],[1656779971006000000000,5,6,7],[1656779971006000000,27,8688],[93251985490000000,1,0],[93251985490000000,1,1],[93251985490000000,1,2],[93251985490000000,1,3],[93251985490000000,1,4],[93251985490000000,1,5],[93251985490000000,1,6],[93251985490000000,1,7]]⟩
def wire : List Int := (([8,6,-12603682200834,28,0,0,0,1731381559396,-9940679826036,0,1,1,0,1722056360847,-9940679826036,1,0,9325198549,2,1,1,1722056360847,0,1,0,9325198549,3,2,1,1712731162298,0,2,2,18650397098,1,18650397098,5,2,1,1712731162298,-9940679826036,1,1,18650397098,7,3,1,5022100611169] ++ ([0,2,5,-9928108346613,3,-9928108346613,9,2,1,1712731162298,-9940679826036,1,1,18650397098,11,3,1,1703405963749,0,2,9,27975595647,3,27975595647,13,3,1,1703405963749,-9940679826036,2,9,27975595647,5,27975595647,15,4,1,5012775412620,0,3,13,-13237477795484,11,-13237477795484,7,37300794196,23,4] ++ [1,801565943817,0,1,7,16882138669408,31,5,1,792240745268,0,2,23,46625992745,15,21102673336760,39,4,1,4248510263000,0,1,7,3094361392676,47,5,1,4239185064451,0,2,39,46625992745,15,3867951740845,55,5,1,27975595648,0,2,39,21102673336760,23,3867951740845,63,6,1,18650397099])) ++ ([0,3,55,55951191294,47,25323208004112,31,4641542089014,71,4,1,5012775412619,0,1,7,37300794200,79,5,1,5003450214070,0,2,71,46625992745,15,46625992750,87,5,1,792240745267,0,2,71,21102673336760,23,46625992750,95,6,1,782915546718,0,3,87,55951191294,79,25323208004112,31,55951191300] ++ ([103,5,1,4239185064450,0,2,71,3867951740845,39,46625992750,111,6,1,4229859865901,0,3,103,55951191294,79,4641542089014,47,55951191300,119,6,1,18650397098,0,3,103,25323208004112,87,4641542089014,55,55951191300,127,7,1,9325198549,0,4,119,65276389843,111,29543742671464,95,5415132437183,63,65276389850] ++ [207,6,1,4994125015521,0,1,79,55951191294,223,7,1,773590348169,0,2,207,29543742671464,95,65276389843,239,7,1,4220534667352,0,2,207,5415132437183,111,65276389843,255,8,1,0,0,3,239,33764277338816,223,6188722785352,127,74601588392])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255],28,255,-12603682200834,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1731381559396,-9940679826036,11045786828822,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,1722056360847,-9940679826036,11036461630273,[(0, 9325198549)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] [⟨2,1722056360847,0,11036461630273,[(0, 9325198549)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,1712731162298,0,11017811233175,[(2, 18650397098),(1, 18650397098)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1712731162298,-9940679826036,11017811233175,[(1, 18650397098)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5022100611169,0,20945919579788,[(5, -9928108346613),(3, -9928108346613)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1712731162298,-9940679826036,12674591204179,[(1, 18650397098)],[9,11,13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1703405963749,0,12646615608532,[(9, 27975595647),(3, 27975595647)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1703405963749,-9940679826036,12646615608532,[(9, 27975595647),(5, 27975595647)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5012775412620,0,25884093404016,[(13, -13237477795484),(11, -13237477795484),(7, 37300794196)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,801565943817,0,4063780910380,[(7, 16882138669408)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,792240745268,0,4781420067256,[(23, 46625992745),(15, 21102673336760)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,4248510263000,0,21298502506295,[(7, 3094361392676)],[39,47,55,63,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4239185064451,0,25463085982354,[(39, 46625992745),(15, 3867951740845)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,27975595648,0,195829169535,[(39, 21102673336760),(23, 3867951740845)],[55,63,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,18650397099,0,139877978242,[(55, 55951191294),(47, 25323208004112),(31, 4641542089014)],[63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,5012775412619,0,25884093404009,[(7, 37300794200)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,5003450214070,0,30812942029687,[(71, 46625992745),(15, 46625992750)],[79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,792240745267,0,4781420067249,[(71, 21102673336760),(23, 46625992750)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,782915546718,0,5489734025575,[(87, 55951191294),(79, 25323208004112),(31, 55951191300)],[95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,4239185064450,0,25463085982347,[(71, 3867951740845),(39, 46625992750)],[103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,4229859865901,0,29618344259856,[(103, 55951191294),(79, 4641542089014),(47, 55951191300)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,18650397098,0,139877978235,[(103, 25323208004112),(87, 4641542089014),(55, 55951191300)],[119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,9325198549,0,74601588392,[(119, 65276389843),(111, 29543742671464),(95, 5415132437183),(63, 65276389850)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4994125015521,0,35732465456816,[(79, 55951191294)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,773590348169,0,6188722785352,[(207, 29543742671464),(95, 65276389843)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,4220534667352,0,33764277338816,[(207, 5415132437183),(111, 65276389843)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 33764277338816),(223, 6188722785352),(127, 74601588392)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239]⟩
def initial : Sparse.Cells := [(27, 180, 1323324528445900),(26, 39, -749761319260621),(25, 39, 15460319598005),(24, 11, -262596779946263),(23, 102, 491849161249980),(22, 18, 45241850133990),(21, 28, -548558735038975),(20, 6, -113884169949387),(19, 28, -48751808757440),(18, 6, -20816673331446),(17, 11, -263212243050497),(16, 3, -67399542472800),(15, 28, 62066637937315),(14, 6, -181514291733),(13, 11, -223470455270309),(12, 3, -58228360677372),(11, 11, -44229350672793),(10, 3, -16865028847176),(9, 8, -196325586497932),(8, 2, -44976821671152),(7, 3, -37643193028620),(6, 1, -22516386431223),(5, 3, -67511444855400),(4, 1, -22516386431223),(3, 2, -25151413210374),(2, 1, -12594357002285),(1, 1, -22535036828321),(0, 1, -22544362026870)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨9,5,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05661

namespace NOTTKernel.R05661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05661

namespace NOTTKernel.R05661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05661

namespace NOTTKernel.R05661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05661

namespace NOTTKernel.R05661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05661

namespace NOTTKernel.R05661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05661

namespace NOTTKernel.R05661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,7,79],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05661
