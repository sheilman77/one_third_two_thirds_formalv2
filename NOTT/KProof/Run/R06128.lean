import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06128
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,15,191],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[47564934730900000,3,1,2,1],[3760571937990000,7,2,3],[45741467294460000,7,6,7],[2287073364723000000000,5,7,8],[2287073364723000000,27,9418],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,6,-20258631588433,26,0,0,0,2422217844929,-13722440188338,0,1,1,0,2505585850347,-13722440188338,1,0,-83368005418,2,1,1,1892232098220,0,1,0,529985746709,3,2,1,1975600103638,0,2,2,-166736010836,1,1059971493418,5,2,1,2501607978238,-13722440188338,1,1,7955744218,7,3,1,1971622231529] ++ ([0,2,5,1589957240127,3,11933616327,9,2,1,2871542034045,-13722440188338,1,1,-731912367396,11,3,1,2341556287336,0,2,9,1589957240127,3,-1097868551094,13,3,1,2867564161936,-13722440188338,2,9,11933616327,5,-1097868551094,15,4,1,5761555949554,0,3,13,-11575967150472,11,-13679998648872,7,-15159734872100,23,4] ++ [1,1961521221428,0,1,7,40404040404,31,5,1,5751454939453,0,2,23,-18949668590125,15,50505050505,39,4,1,1961521221428,0,1,7,40404040404,47,5,1,5751454939453,0,2,39,-18949668590125,15,50505050505,55,5,1,1951420211327,0,2,39,50505050505,23,50505050505,63,6,1,5741353929352])) ++ ([0,3,55,-22739602308150,47,60606060606,31,60606060606,95,6,1,30303030303,0,1,31,34326911454900,127,7,1,20202020202,0,2,95,70707070707,63,40048063364050,143,5,1,5751454939453,0,1,15,50505050505,159,6,1,5741353929352,0,2,143,60606060606,31,60606060606,175,6,1,5741353929352] ++ ([0,2,143,60606060606,47,60606060606,191,7,1,5731252919251,0,3,175,70707070707,159,70707070707,63,70707070707,223,7,1,20202020202,0,2,159,40048063364050,95,70707070707,255,8,1,10101010101,0,3,223,80808080808,191,45769215273200,127,80808080808,447,8,1,5721151909150,0,1,191,80808080808] ++ [511,9,1,0,0,2,447,51490367182350,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,447,511],26,511,-20258631588433,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2422217844929,-13722440188338,16035254499803,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,2505585850347,-13722440188338,16731976257348,[(0, -83368005418)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩] [⟨2,1892232098220,0,15505268753094,[(0, 529985746709)],[2,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩])) (HAppend.hAppend [⟨3,1975600103638,0,15672004763930,[(2, -166736010836),(1, 1059971493418)],[3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2501607978238,-13722440188338,17250028387730,[(1, 7955744218)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1971622231529,0,15660071147603,[(5, 1589957240127),(3, 11933616327)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2871542034045,-13722440188338,22529799339084,[(1, -731912367396)],[9,11,13,15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2341556287336,0,20939842098957,[(9, 1589957240127),(3, -1097868551094)],[11,15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2867564161936,-13722440188338,23043873597357,[(9, 11933616327),(5, -1097868551094)],[13,15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,5761555949554,0,34619840747829,[(13, -11575967150472),(11, -13679998648872),(7, -15159734872100)],[15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1961521221428,0,15619667107199,[(7, 40404040404)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,5751454939453,0,34569335697324,[(23, -18949668590125),(15, 50505050505)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,1961521221428,0,17530683278122,[(7, 40404040404)],[39,47,55,63,127,175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5751454939453,0,40280386596373,[(39, -18949668590125),(15, 50505050505)],[47,63,127,175,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,1951420211327,0,17480178227617,[(39, 50505050505),(23, 50505050505)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,5741353929352,0,40219780535767,[(55, -22739602308150),(47, 60606060606),(31, 60606060606)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,30303030303,0,242424242424,[(31, 34326911454900)],[95,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,20202020202,0,171717171717,[(95, 70707070707),(63, 40048063364050)],[127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,5751454939453,0,40280386596373,[(15, 50505050505)],[143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,5741353929352,0,40219780535767,[(143, 60606060606),(31, 60606060606)],[159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,5741353929352,0,45930831434816,[(143, 60606060606),(47, 60606060606)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,5731252919251,0,45860124364109,[(175, 70707070707),(159, 70707070707),(63, 70707070707)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,20202020202,0,171717171717,[(159, 40048063364050),(95, 70707070707)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,10101010101,0,90909090909,[(223, 80808080808),(191, 45769215273200),(127, 80808080808)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨24,5721151909150,0,51490367182350,[(191, 80808080808)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 51490367182350),(255, 90909090909)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,447]⟩
def initial : Sparse.Cells := [(25, 201, 1985936108787143),(24, 66, -2319647044112496),(23, 135, 894946191591824),(22, 30, 99640527957286),(21, 66, -2324980377445824),(20, 19, -654505340450720),(19, 19, -654505340450720),(18, 8, -270515716311613),(17, 39, 93942075473410),(16, 11, -7545113286721),(15, 28, -1020636363211046),(14, 6, -115249804114236),(13, 11, -385141139290621),(12, 3, -57776417208633),(11, 11, -385141139290621),(10, 3, -57776417208633),(9, 8, -270919756715653),(8, 2, -69938771122323),(7, 3, -60857101776301),(6, 1, -34796352149585),(5, 3, -57897629329845),(4, 1, -34056484037971),(3, 2, -39177409952993),(2, 1, -19728645841724),(1, 1, -34064439782189),(0, 1, -33981071776771)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,9,[]⟩,⟨7,2,[]⟩,⟨9,3,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,8,[1,2,3,4]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06128

namespace NOTTKernel.R06128
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06128

namespace NOTTKernel.R06128
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06128

namespace NOTTKernel.R06128
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06128

namespace NOTTKernel.R06128
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06128

namespace NOTTKernel.R06128
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06128

namespace NOTTKernel.R06128
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,15,191],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06128
