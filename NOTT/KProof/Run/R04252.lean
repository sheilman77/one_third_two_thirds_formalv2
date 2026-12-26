import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,7,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040553337496,[],[[34750505347990000,7,4,5],[338694495987600000,4,5,6],[16608857669870000000,1,7],[1482187905525000000000,5,6,7],[50691671870000000,1,0],[50691671870000000,1,1],[50691671870000000,1,2],[50691671870000000,1,3],[50691671870000000,1,4],[50691671870000000,1,5],[50691671870000000,1,6]]⟩
def wire : List Int := (([8,2,-13261189961332,28,0,0,0,1696369937293,0,0,1,1,0,1691300770106,0,1,0,5069167187,2,1,1,1691300770106,0,1,0,5069167187,3,2,1,2796525006423,0,2,2,-2210448472634,1,-2210448472634,5,2,1,1686231602919,0,1,1,10138334374,7,3,1,4520213337840] ++ ([0,2,5,-8501945204763,3,-5171064994251,9,2,1,1686231602919,0,1,1,10138334374,11,3,1,2791455839236,0,2,9,-3315672708951,3,15207501561,13,3,1,1681162435732,0,2,9,15207501561,5,15207501561,15,4,1,4515144170653,0,3,13,-11335926939684,11,-6894753325668,7,20276668748,23,4] ++ [1,176369825430,0,1,7,17375374049640,31,5,1,171300658243,0,2,23,25345835935,15,21719217562050,35,3,1,2632991821081,0,1,3,490599556026,39,4,1,4356680152498,0,2,35,-6894753325668,7,654132741368,43,4,1,2627922653894,0,2,35,20276668748,11,654132741368,47,5,1,4351610985311])) ++ ([0,3,43,-8618441657085,39,25345835935,15,817665926710,55,5,1,12836640088,0,2,39,21719217562050,23,817665926710,63,6,1,7767472901,0,3,55,30415003122,47,26063061074460,31,981199112052,71,4,1,4691143726401,0,1,7,-683721554244,79,5,1,4686074559214,0,2,71,25345835935,15,-854651942805] ++ ([87,5,1,347300213991,0,2,71,21719217562050,23,-854651942805,95,6,1,342231046804,0,3,87,30415003122,79,26063061074460,31,-1025582331366,103,5,1,4527610541059,0,2,71,817665926710,39,-854651942805,111,6,1,4522541373872,0,3,103,30415003122,79,981199112052,47,-1025582331366,119,6,1,183767028649] ++ [0,3,103,26063061074460,87,981199112052,55,-1025582331366,127,7,1,178697861462,0,4,119,35484170309,111,30406904586870,95,1144732297394,63,-1196512719927,223,7,1,163533185342,0,1,95,1250885030234,255,8,1,0,0,2,223,1308265482736,127,1429582891696])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,223,255],28,255,-13261189961332,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1696369937293,0,9969787448039,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend [⟨1,1691300770106,0,9964718280852,[(0, 5069167187)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] [⟨2,1691300770106,0,11075011684356,[(0, 5069167187)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩])) (HAppend.hAppend [⟨3,2796525006423,0,13285460156990,[(2, -2210448472634),(1, -2210448472634)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1686231602919,0,9954579946478,[(1, 10138334374)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4520213337840,0,18456525151241,[(5, -8501945204763),(3, -5171064994251)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1686231602919,0,11612767407748,[(1, 10138334374)],[9,11,13,15,31,43,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2791455839236,0,16038733520203,[(9, -3315672708951),(3, 15207501561)],[11,15,31,43,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1681162435732,0,11597559906187,[(9, 15207501561),(5, 15207501561)],[13,15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4515144170653,0,22933486845871,[(13, -11335926939684),(11, -6894753325668),(7, 20276668748)],[15,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,176369825430,0,1081151101601,[(7, 17375374049640)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,171300658243,0,1214269283821,[(23, 25345835935),(15, 21719217562050)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2632991821081,0,15087949411273,[(3, 490599556026)],[35,39,43,47,55,63,103,111,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,4356680152498,0,21982702736941,[(35, -6894753325668),(7, 654132741368)],[39,47,55,63,103,111,119,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2627922653894,0,17677689589144,[(35, 20276668748),(11, 654132741368)],[43,47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,4351610985311,0,26296131246229,[(43, -8618441657085),(39, 25345835935),(15, 817665926710)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,12836640088,0,263485174891,[(39, 21719217562050),(23, 817665926710)],[55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,7767472901,0,233070171769,[(55, 30415003122),(47, 26063061074460),(31, 981199112052)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,4691143726401,0,24165483736107,[(7, -683721554244)],[71,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4686074559214,0,28622211587430,[(71, 25345835935),(15, -854651942805)],[79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,347300213991,0,2446266174057,[(71, 21719217562050),(23, -854651942805)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,342231046804,0,2559150512970,[(87, 30415003122),(79, 26063061074460),(31, -1025582331366)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,4527610541059,0,27528128136465,[(71, 817665926710),(39, -854651942805)],[103,111,119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4522541373872,0,31836487478566,[(103, 30415003122),(79, 981199112052),(47, -1025582331366)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,183767028649,0,1465067062005,[(103, 26063061074460),(87, 981199112052),(55, -1025582331366)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,178697861462,0,1429582891696,[(119, 35484170309),(111, 30406904586870),(95, 1144732297394),(63, -1196512719927)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨26,163533185342,0,1308265482736,[(95, 1250885030234)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(223, 1308265482736),(127, 1429582891696)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,223]⟩
def initial : Sparse.Cells := [(27, 152, 597895611743794),(26, 28, 27850146788023),(25, 124, 356145752868859),(24, 22, 16462187286620),(23, 37, -828084957000620),(22, 8, -171696866818553),(21, 28, -7174634058529),(20, 6, -13377738029265),(19, 11, -252079947536261),(18, 3, -65074360849326),(17, 37, 61325501490667),(16, 8, -4650232482626),(15, 18, -396884170938766),(14, 5, -75413366559064),(13, 5, -104802244035332),(12, 2, -29951939421506),(11, 11, -17311704685769),(10, 3, -10897074037674),(9, 8, -180244408652300),(8, 2, -26461549916420),(7, 3, -47464378699158),(6, 1, -13245982459771),(5, 3, -63023196186594),(4, 1, -13245982459771),(3, 2, -30933138533558),(2, 1, -13256120794145),(1, 1, -13256120794145),(0, 1, -13261189961332)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,0,[]⟩,⟨5,7,[]⟩,⟨7,2,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,26,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04252

namespace NOTTKernel.R04252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04252

namespace NOTTKernel.R04252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04252

namespace NOTTKernel.R04252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04252

namespace NOTTKernel.R04252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04252

namespace NOTTKernel.R04252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04252

namespace NOTTKernel.R04252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,7,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04252
