import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,15,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[35135131399920000,7,6,7],[1354184664268000000000,5,7,8],[1486486860008000,28,5,7,3],[18229076678660000000,32,8,200,1849,9245,3],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,7,-30352892948299,20,0,0,0,3736724426640,0,0,1,1,0,3726623416539,0,1,0,10101010101,2,1,0,3726623416539,0,1,0,10101010101,3,2,1,3716522406438,0,2,2,20202020202,1,20202020202,5,2,1,3716522406438,0,1,1,20202020202,7,3,1,3706421396337] ++ [0,2,5,30303030303,3,30303030303,15,4,1,5923788741450,0,1,7,-8869469380452,31,5,1,5913687731349,0,1,15,50505050505,47,5,1,4427200871341,0,1,15,7482939350545,63,6,1,4417099861240,0,2,47,60606060606,31,8979527220654,95,6,1,1516789890311,0,1,31,26381387046228]) ++ ([127,7,1,20202020202,0,2,95,10476115090763,63,30778284887266,143,5,1,8205318402813,0,1,15,-11407648306815,159,6,1,8195217392712,0,2,143,60606060606,31,-13689177968178,175,6,1,6708730532704,0,2,143,8979527220654,47,-13689177968178,191,7,1,6698629522603,0,3,175,70707070707,159,10476115090763] ++ [63,-15970707629541,223,7,1,3798319551674,0,2,159,30778284887266,95,-15970707629541,255,8,1,2301731681565,0,3,223,11972702960872,191,35175182728304,127,-18252237290904,447,8,1,4396897841038,0,1,191,18413853452520,511,9,1,0,0,2,447,39572080569342,255,20715585134085]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,447,511],20,511,-30352892948299,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3736724426640,0,30562491710831,[],[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] [⟨1,3726623416539,0,30552390700730,[(0, 10101010101)],[1,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,3726623416539,0,30552390700730,[(0, 10101010101)],[2,3,7,15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] [⟨3,3716522406438,0,30532188680528,[(2, 20202020202),(1, 20202020202)],[3,7,15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3716522406438,0,30532188680528,[(1, 20202020202)],[5,7,15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3706421396337,0,30501885650225,[(5, 30303030303),(3, 30303030303)],[7,15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5923788741450,0,39371355030677,[(7, -8869469380452)],[15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5913687731349,0,39320849980172,[(15, 50505050505)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4427200871341,0,33302238791053,[(15, 7482939350545)],[47,63,127,175,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,4417099861240,0,33241632730447,[(47, 60606060606),(31, 8979527220654)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,1516789890311,0,12939462933944,[(31, 26381387046228)],[95,127,223,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,20202020202,0,2463347843181,[(95, 10476115090763),(63, 30778284887266)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,8205318402813,0,63527179042829,[(15, -11407648306815)],[143,159,175,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,8195217392712,0,63466572982223,[(143, 60606060606),(31, -13689177968178)],[159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,6708730532704,0,55961474933096,[(143, 8979527220654),(47, -13689177968178)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6698629522603,0,55890767862389,[(175, 70707070707),(159, 10476115090763),(63, -15970707629541)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,3798319551674,0,32688288094957,[(159, 30778284887266),(95, -15970707629541)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2301731681565,0,20715585134085,[(223, 11972702960872),(191, 35175182728304),(127, -18252237290904)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨18,4396897841038,0,39572080569342,[(191, 18413853452520)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 39572080569342),(255, 20715585134085)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,447]⟩
def initial : Sparse.Cells := [(19, 54, 570255491317422),(18, 18, -457145055045774),(17, 36, -430657968712020),(16, 9, -211359689179779),(15, 18, -788594417191134),(14, 6, -260873616720252),(13, 6, -309927683100516),(12, 3, -151708213724880),(11, 9, -7341342480291),(10, 3, -38189592514236),(9, 6, -185249804561940),(8, 3, -95036450752800),(7, 3, -117333753652920),(6, 3, -117485268804435),(5, 3, -90876860663079),(4, 1, -30322589917996),(3, 2, -60645179835992),(2, 1, -30342791938198),(1, 1, -30342791938198),(0, 1, -30352892948299)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10618

namespace NOTTKernel.R10618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10618

namespace NOTTKernel.R10618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10618

namespace NOTTKernel.R10618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10618

namespace NOTTKernel.R10618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10618

namespace NOTTKernel.R10618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10618

namespace NOTTKernel.R10618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,15,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10618
