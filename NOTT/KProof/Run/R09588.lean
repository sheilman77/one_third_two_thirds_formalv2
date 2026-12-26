import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,127,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨86940000000000,869573157440268960,[1,1,1,2,1,3,2,5,1,4,9,5,14,9,23,23,23],[[28383386301367776000000,0,5,6],[18661380821918226000000,15],[257247123287754600000000,32,8,100,953,9530,5],[192397155854400000000,1,0],[192397155854400000000,1,1],[192397155854400000000,1,2],[192397155854400000000,1,3],[192397155854400000000,1,4],[192397155854400000000,1,5],[192397155854400000000,1,6],[192397155854400000000,1,7],[192397155854400000000,1,8],[1,33,5,0,559841424657546780000000000],[1,34,5,1,559841424657546780000000000],[1,33,7,0,559841424657546780000000000],[1,34,7,1,186613808219182260000000000],[1,33,15,0,559841424657546780000000000],[1,34,15,1,111968284931509356000000000],[1,33,21,0,559841424657546780000000000],[1,34,21,1,559841424657546780000000000],[1,33,23,0,1119682849315093560000000000],[1,34,23,1,279920712328773390000000000],[1,33,31,0,1679524273972640340000000000],[1,34,31,1,186613808219182260000000000],[1,33,47,0,559841424657546780000000000],[1,34,47,1,111968284931509356000000000],[1,33,63,0,2239365698630187120000000000],[1,34,63,1,159954692759299080000000000],[1,33,95,0,1679524273972640340000000000],[1,34,95,1,186613808219182260000000000],[1,33,127,0,3918889972602827460000000000],[1,34,127,1,170386520547949020000000000],[1,33,255,0,3918889972602827460000000000],[1,34,255,1,170386520547949020000000000],[1,33,511,0,3918889972602827460000000000],[1,34,511,1,170386520547949020000000000]]⟩
def wire : List Int := (([9,7,-1780192005170,17,0,0,0,297882099943,0,0,1,1,0,297660801167,0,1,0,221298776,2,1,0,297660801167,0,1,0,221298776,3,2,1,297439502391,0,2,2,442597552,1,442597552,5,2,1,297439502391,-6439399869537,1,1,442597552,7,3,1,297218203615] ++ [-2146466623179,2,5,663896328,3,663896328,11,3,1,297218203615,0,1,3,663896328,15,4,1,296996904839,-1287879973908,2,11,885195104,7,885195104,21,3,1,297218203615,-6439399869537,1,5,663896328,23,4,1,296996904839,-3219699934769,2,21,885195104,7,885195104,31,5,1,296775606063,-2146466623179,2]) ++ ([23,1106493880,15,1106493880,47,5,1,296775606063,-1287879973908,1,15,1106493880,63,6,1,296554307287,-1839828534154,2,47,1327792656,31,1327792656,95,6,1,296554307287,-2146466623179,1,31,3266037512160,127,7,1,296333008511,-1959817351599,2,95,1549091432,63,1549091432,255,8,1,296111709735,-1959817351599,1,127,1770390208] ++ [511,9,1,0,-1959817351599,1,255,2665005387615]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,255,511],17,511,-1780192005170,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,297882099943,0,2672972143551,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,255,511]⟩] (HAppend.hAppend [⟨1,297660801167,0,2672750844775,[(0, 221298776)],[1,3,5,7,11,15,21,23,31,47,63,95,127,255,511]⟩] [⟨2,297660801167,0,2672750844775,[(0, 221298776)],[2,3,7,11,15,23,31,47,63,95,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,297439502391,0,2672308247223,[(2, 442597552),(1, 442597552)],[3,7,11,15,23,31,47,63,95,127,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,297439502391,-6439399869537,2672308247223,[(1, 442597552)],[5,7,15,21,23,31,47,63,95,127,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,297218203615,-2146466623179,2671644350895,[(5, 663896328),(3, 663896328)],[7,15,23,31,47,63,95,127,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,297218203615,0,2671644350895,[(3, 663896328)],[11,15,31,47,63,95,127,255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,296996904839,-1287879973908,2670759155791,[(11, 885195104),(7, 885195104)],[15,31,47,63,95,127,255,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,297218203615,-6439399869537,2671644350895,[(5, 663896328)],[21,23,31,63,95,127,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,296996904839,-3219699934769,2670759155791,[(21, 885195104),(7, 885195104)],[23,31,63,95,127,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,296775606063,-2146466623179,2669652661911,[(23, 1106493880),(15, 1106493880)],[31,63,95,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,296775606063,-1287879973908,2669652661911,[(15, 1106493880)],[47,63,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,296554307287,-1839828534154,2668324869255,[(47, 1327792656),(31, 1327792656)],[63,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,296554307287,-2146466623179,2668324869255,[(31, 3266037512160)],[95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,296333008511,-1959817351599,2666775777823,[(95, 1549091432),(63, 1549091432)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,296111709735,-1959817351599,2665005387615,[(127, 1770390208)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨16,0,-1959817351599,0,[(255, 2665005387615)],[511]⟩])))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,255]⟩
def initial : Sparse.Cells := [(16, 23, 4840531571522),(15, 23, -56454592343623),(14, 23, -56495311318407),(13, 9, -5915714710941),(12, 14, -50615225710392),(11, 5, -15323762487190),(10, 9, -35310052320381),(9, 4, -19990715808716),(8, 1, -8218264082051),(7, 5, -15329294956590),(6, 2, -3557728425028),(5, 3, -11775992507079),(4, 1, -8218927978379),(3, 2, -3559056217684),(2, 1, -1779970706394),(1, 1, -1779970706394),(0, 1, -1780192005170)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩]
def batchB001 : List Choice := [⟨5,149,[]⟩]
def batchB002 : List Choice := [⟨7,21,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩,⟨21,26,[]⟩,⟨23,8,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R09588

namespace NOTTKernel.R09588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09588

namespace NOTTKernel.R09588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09588

namespace NOTTKernel.R09588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09588

namespace NOTTKernel.R09588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09588

namespace NOTTKernel.R09588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 12, 1319141039022293229800039458679587346355026111020958469119065279042032081297690181919216458010105078118654910301711837915725669152905593208385818363314904175410113173797200062997098096309638407336687645098343881482291035346437573934909671628194258546158407217284089216512209458438890078756373025846479447170782421104920142319934902040210797031699845517945982256338777586158949595623861600099293077520)] 8 9523759934648570464974853)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 10, 7025203704220889110725503136432272390805114135398502615435570029936318217841531399694250607681376221989811451070971408774574241095384741453171447943836720453049767894682554238991314405390056981198703671873726521757425225550111106050488272564145088765636576762475980599730348644489953434059043499087322284048)] 4 541363075095),(Sparse.frame 126 [(2251799813685248, 10, 15400354338720525960587140557944496577473114900100182513237154839129790219378006480343553371985344755574546761817907647716730067972356184582530693442412634614486794273025816698425298477670460046224419909175181753767979837118653087635977001880041838470035045409224146852607004967194491615965714022686538044000549376064033693116074559426576)] 5 1108711577794575),(Sparse.frame 127 [(1125899906842624, 12, 1319141039022293229800039458679587346355026111020958469119065279042032081297690181919216458010105078118654910301711837915725669152905593208385818363314904175410113173797200062997098096309638407336687645098343881482291035346437573934909671628194258546158407217284089216512209458438890078756373025846479447170782421104920142319934902040210797031699845517945982256338777586158949595623861600099293077520)] 6 2270641311323301903)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 149 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 53 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09588

namespace NOTTKernel.R09588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R09588

namespace NOTTKernel.R09588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09588

namespace NOTTKernel.R09588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R09588

namespace NOTTKernel.R09588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,127,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09588
