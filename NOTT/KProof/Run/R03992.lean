import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,13,175],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10087009975990,[],[[50000000000000000,7,6,7],[27017750443460000000,1,8],[2307892730764000000000,5,7,8],[96677751100000000,1,0],[96677751100000000,1,1],[96677751100000000,1,2],[96677751100000000,1,3],[96677751100000000,1,4],[96677751100000000,1,5],[96677751100000000,1,6],[96677751100000000,1,7]]⟩
def wire : List Int := (([9,2,-26777864766669,31,0,0,0,2779117245226,0,0,1,1,0,2769449470116,0,1,0,9667775110,2,1,1,2769449470116,0,1,0,9667775110,3,2,1,2759781695006,0,2,2,19335550220,1,19335550220,5,2,1,2759781695006,0,1,1,19335550220,7,3,1,2750113919896] ++ ([0,2,5,29003325330,3,29003325330,9,2,1,2759781695006,0,1,1,19335550220,11,3,1,2750113919896,0,2,9,29003325330,3,29003325330,13,3,1,6300756650660,0,2,9,-10622924866962,5,-10622924866962,15,4,1,6291088875550,0,3,13,38671100440,11,-14163899822616,7,-14163899822616,23,4] ++ [1,2740446144786,0,1,7,38671100440,31,5,1,6281421100440,0,2,23,-17704874778270,15,48338875550,34,2,1,2759781695006,0,1,2,19335550220,35,3,1,2750113919896,0,2,34,29003325330,3,29003325330,39,4,1,2740446144786,0,2,35,38671100440,7,38671100440,43,4,1,2740446144786])) ++ (([0,2,35,38671100440,11,38671100440,47,5,1,6281421100440,0,3,43,-17704874778270,39,-17704874778270,15,48338875550,55,5,1,2730778369676,0,2,39,48338875550,23,48338875550,63,6,1,6271753325330,0,3,55,-21245849733924,47,58006650660,31,58006650660,95,6,1,29003325330,0,1,31,37514506650660] ++ [127,7,1,19335550220,0,2,95,67674425770,63,43766924425770,141,4,1,6675303414022,0,1,13,-1498187053448,143,5,1,6665635638912,0,2,141,48338875550,15,-1872733816810,159,6,1,6655967863802,0,2,143,58006650660,31,-2247280580172,175,6,1,6655967863802,0,2,143,58006650660,47,-2247280580172]) ++ ([191,7,1,6646300088692,0,3,175,67674425770,159,67674425770,63,-2621827343534,223,7,1,403550088692,0,2,159,43766924425770,95,-2621827343534,255,8,1,393882313582,0,3,223,77342200880,191,50019342200880,127,-2996374106896,431,7,1,6262085550220,0,1,175,2757176195074,447,8,1,6252417775110,0,2] ++ [431,77342200880,191,3151058508656,511,9,1,0,0,2,447,56271759975990,255,3544940822238])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,431,447,511],31,511,-26777864766669,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2779117245226,0,20522550764602,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend [⟨1,2769449470116,0,20512882989492,[(0, 9667775110)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,431,447,511]⟩] [⟨2,2769449470116,0,20512882989492,[(0, 9667775110)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2759781695006,0,20493547439272,[(2, 19335550220),(1, 19335550220)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2759781695006,0,20493547439272,[(1, 19335550220)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2750113919896,0,20464544113942,[(5, 29003325330),(3, 29003325330)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2759781695006,0,24044190170036,[(1, 19335550220)],[9,11,13,15,31,43,47,63,95,127,141,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2750113919896,0,24015186844706,[(9, 29003325330),(3, 29003325330)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,6300756650660,0,38217757767762,[(9, -10622924866962),(5, -10622924866962)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6291088875550,0,38179086667322,[(13, 38671100440),(11, -14163899822616),(7, -14163899822616)],[15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2740446144786,0,20425873013502,[(7, 38671100440)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,6281421100440,0,38130747791772,[(23, -17704874778270),(15, 48338875550)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2759781695006,0,23185654708508,[(2, 19335550220)],[34,35,39,43,47,55,63,127,175,191,255,431,447,511]⟩] (HAppend.hAppend [⟨13,2750113919896,0,23156651383178,[(34, 29003325330),(3, 29003325330)],[35,39,43,47,55,63,127,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,2740446144786,0,23117980282738,[(35, 38671100440),(7, 38671100440)],[39,47,55,63,127,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,2740446144786,0,26668623013502,[(35, 38671100440),(11, 38671100440)],[43,47,63,127,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,6281421100440,0,44373497791772,[(43, -17704874778270),(39, -17704874778270),(15, 48338875550)],[47,63,127,175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,2730778369676,0,23069641407188,[(39, 48338875550),(23, 48338875550)],[55,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,6271753325330,0,44315491141112,[(55, -21245849733924),(47, 58006650660),(31, 58006650660)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,29003325330,0,616241141112,[(31, 37514506650660)],[95,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,19335550220,0,548566715342,[(95, 67674425770),(63, 43766924425770)],[127,255,511]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,6675303414022,0,47495552975098,[(13, -1498187053448)],[141,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨22,6665635638912,0,47447214099548,[(141, 48338875550),(15, -1872733816810)],[143,159,175,191,223,255,431,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,6655967863802,0,47389207448888,[(143, 58006650660),(31, -2247280580172)],[159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,6655967863802,0,53631957448888,[(143, 58006650660),(47, -2247280580172)],[175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,6646300088692,0,53564283023118,[(175, 67674425770),(159, 67674425770),(63, -2621827343534)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,403550088692,0,3622283023118,[(159, 43766924425770),(95, -2621827343534)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,393882313582,0,3544940822238,[(223, 77342200880),(191, 50019342200880),(127, -2996374106896)],[255,511]⟩]) (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨28,6262085550220,0,56349102176870,[(175, 2757176195074)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,6252417775110,0,56271759975990,[(431, 77342200880),(191, 3151058508656)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,0,0,0,[(447, 56271759975990),(255, 3544940822238)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,431,447]⟩
def initial : Sparse.Cells := [(30, 295, 2759445710584839),(29, 121, -4971527689844421),(28, 30, -1226458985368110),(27, 174, 305270740265058),(26, 32, -39289556959264),(25, 91, -4034135294790407),(24, 30, -1309174271220330),(23, 21, -889474189854231),(22, 10, -412593917554350),(21, 2, -77739946723498),(20, 51, -22724419241815),(19, 11, -40080679267329),(18, 40, -1734065135688756),(17, 9, -239695633260171),(16, 20, -852214808569140),(15, 6, -160087122093414),(14, 6, -160087122093414),(13, 3, -80159574348027),(12, 1, -26748861441339),(11, 11, -452740252424589),(10, 3, -80043561046707),(9, 8, -319968778047472),(8, 2, -74743572616602),(7, 3, -80159574348027),(6, 1, -26748861441339),(5, 3, -80159574348027),(4, 1, -26748861441339),(3, 2, -53497722882678),(2, 1, -26768196991559),(1, 1, -26768196991559),(0, 1, -26777864766669)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,8,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,0,[]⟩,⟨34,4,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,5,[]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03992

namespace NOTTKernel.R03992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03992

namespace NOTTKernel.R03992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03992

namespace NOTTKernel.R03992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03992

namespace NOTTKernel.R03992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03992

namespace NOTTKernel.R03992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03992

namespace NOTTKernel.R03992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,13,175],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03992
