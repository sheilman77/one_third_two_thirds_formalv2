import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,15,175],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[10300516915180000,7,2,3],[44486244158160000,7,6,7],[1824375615876000000000,5,7,8],[36349738425000,12,5,7],[2660598538365000000,27,9418],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,6,-23760875064381,27,0,0,0,2751507629272,-15963591230190,0,1,1,0,2997425967098,-15963591230190,1,0,-245918337826,2,1,1,2741406619171,0,1,0,10101010101,3,2,1,2987324956997,0,2,2,-491836675652,1,20202020202,5,2,1,1701253917553,-15963591230190,1,1,2592344099090,7,3,1,1691152907452] ++ ([0,2,5,30303030303,3,3888516148635,9,2,1,4017376648515,-15963591230190,1,1,-2039901362834,11,3,1,4007275638414,0,2,9,30303030303,3,-3059852044251,13,3,1,2721204598970,-15963591230190,2,9,3888516148635,5,-3059852044251,15,4,1,5641184803297,0,3,13,-11679920817308,11,-6535636659532,7,-15800127583380,23,4] ++ [1,1681051897351,0,1,7,40404040404,31,5,1,5631083793196,0,2,23,-19750159479225,15,50505050505,39,4,1,1644702158926,0,1,7,185802994104,47,5,1,5594734054771,0,2,39,-19750159479225,15,232253742630,55,5,1,1634601148825,0,2,39,50505050505,23,232253742630,63,6,1,5584633044670])) ++ ([0,3,55,-23700191375070,47,60606060606,31,278704491156,95,6,1,66652768728,0,1,31,33386586146808,127,7,1,20202020202,0,2,95,325155239682,63,38951017171276,143,5,1,6467306715685,0,1,15,-4130609561940,159,6,1,6457205705584,0,2,143,60606060606,31,-4956731474328,175,6,1,6420855967159] ++ ([0,2,143,278704491156,47,-4956731474328,191,7,1,6410754957058,0,3,175,70707070707,159,325155239682,63,-5782853386716,223,7,1,892774681116,0,2,159,38951017171276,95,-5782853386716,255,8,1,846323932590,0,3,223,371605988208,191,44515448195744,127,-6608975299104,431,7,1,5574532034569,0,1,175,5924267528130] ++ [447,8,1,5564431024468,0,2,431,80808080808,191,6770591460720,511,9,1,0,0,2,447,50079879220212,255,7616915393310])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,431,447,511],27,511,-23760875064381,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2751507629272,-15963591230190,17386654833442,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend [⟨1,2997425967098,-15963591230190,17632573171268,[(0, -245918337826)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] [⟨2,2741406619171,0,18406605514858,[(0, 10101010101)],[2,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend [⟨3,2987324956997,0,18898442190510,[(2, -491836675652),(1, 20202020202)],[3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1701253917553,-15963591230190,15040229072178,[(1, 2592344099090)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1691152907452,0,15009926041875,[(5, 30303030303),(3, 3888516148635)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4017376648515,-15963591230190,26978781862528,[(1, -2039901362834)],[9,11,13,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4007275638414,0,28234549871669,[(9, 30303030303),(3, -3059852044251)],[11,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2721204598970,-15963591230190,23090265713893,[(9, 3888516148635),(5, -3059852044251)],[13,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,5641184803297,0,34770186531201,[(13, -11679920817308),(11, -6535636659532),(7, -15800127583380)],[15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1681051897351,0,14969522001471,[(7, 40404040404)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,5631083793196,0,34719681480696,[(23, -19750159479225),(15, 50505050505)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1644702158926,0,16309270940917,[(7, 185802994104)],[39,47,55,63,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,5594734054771,0,40019563326088,[(39, -19750159479225),(15, 232253742630)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1634601148825,0,16258765890412,[(39, 50505050505),(23, 232253742630)],[55,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5584633044670,0,39958957265482,[(55, -23700191375070),(47, 60606060606),(31, 278704491156)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,66652768728,0,1333095333888,[(31, 33386586146808)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,20202020202,0,1007940094206,[(95, 325155239682),(63, 38951017171276)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,6467306715685,0,47000144613400,[(15, -4130609561940)],[143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,6457205705584,0,46939538552794,[(143, 60606060606),(31, -4956731474328)],[159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6420855967159,0,52203070659761,[(143, 278704491156),(47, -4956731474328)],[175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6410754957058,0,52132363589054,[(175, 70707070707),(159, 325155239682),(63, -5782853386716)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,892774681116,0,7988521381518,[(159, 38951017171276),(95, -5782853386716)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,846323932590,0,7616915393310,[(223, 371605988208),(191, 44515448195744),(127, -6608975299104)],[255,511]⟩] (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨24,5574532034569,0,50160687301020,[(175, 5924267528130)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,5564431024468,0,50079879220212,[(431, 80808080808),(191, 6770591460720)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 50079879220212),(255, 7616915393310)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,431,447]⟩
def initial : Sparse.Cells := [(26, 220, 2174158989232131),(25, 85, -2942567130225918),(24, 19, -649852016050782),(23, 135, -168347192356821),(22, 30, -122100456662184),(21, 66, -2741109504118008),(20, 19, -762413099085252),(19, 19, -766048072927752),(18, 8, -312246104845304),(17, 39, 3445044523083),(16, 11, -32510322734800),(15, 28, -1058249821174347),(14, 6, -122145734692033),(13, 11, -397872583951588),(12, 3, -61278907105169),(11, 11, -399762770349688),(10, 3, -61715103966269),(9, 8, -279201228349784),(8, 2, -78559662424154),(7, 3, -80365297935177),(6, 1, -42010285995231),(5, 3, -61836316087481),(4, 1, -37378040533307),(3, 2, -48229202111937),(2, 1, -23750774054280),(1, 1, -39970384632397),(0, 1, -39724466294571)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,30,[]⟩,⟨7,4,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06127

namespace NOTTKernel.R06127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06127

namespace NOTTKernel.R06127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06127

namespace NOTTKernel.R06127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06127

namespace NOTTKernel.R06127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06127

namespace NOTTKernel.R06127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06127

namespace NOTTKernel.R06127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,15,175],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06127
