import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,15,159],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[4559349342290000,7,2,3],[45955785110850000,7,6,7],[2220038573364000000000,5,7,8],[176454021800000,12,5,7],[2551993959522000000,27,9418],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,6,-22689160076596,28,0,0,0,2642903050429,-15311963757132,0,1,1,0,2746124668231,-15311963757132,1,0,-103221617802,2,1,1,2632802040328,0,1,0,10101010101,3,2,1,2736023658130,0,2,2,-206443235604,1,20202020202,5,2,1,2166766095999,-15311963757132,1,1,1158717144464,7,3,1,2156665085898] ++ ([0,2,5,30303030303,3,1738075716696,9,2,1,3191958592359,-15311963757132,1,1,-891667848256,11,3,1,3181857582258,0,2,9,30303030303,3,-1337501772384,13,3,1,2612600020127,-15311963757132,2,9,1738075716696,5,-1337501772384,15,4,1,5964768622321,0,3,13,-13408674408776,11,-11131644160252,7,-15232414145692,23,4] ++ [1,2146564075797,0,1,7,40404040404,31,5,1,5954667612220,0,2,23,-19040517682115,15,50505050505,39,4,1,1970110053997,0,1,7,746220127604,47,5,1,5778213590420,0,2,39,-19040517682115,15,932775159505,55,5,1,1960009043896,0,2,39,50505050505,23,932775159505,63,6,1,5768112580319])) ++ ([0,3,55,-22848621218538,47,60606060606,31,1119330191406,95,6,1,206757052104,0,1,31,34487463360696,127,7,1,20202020203,0,2,95,1305885223307,63,40235373920812,143,5,1,6286622998377,0,1,15,-1609271880280,159,6,1,6276521988276,0,2,143,60606060606,31,-1931126256336,175,6,1,6100067966476] ++ ([0,2,143,1119330191406,47,-1931126256336,191,7,1,6089966956375,0,3,175,70707070707,159,1305885223307,63,-2252980632392,223,7,1,528611428160,0,2,159,40235373920812,95,-2252980632392,255,8,1,342056396259,0,3,223,1492440255208,191,45983284480928,127,-2574835008448,415,7,1,5934465592017,0,1,159,2394394773813] ++ [447,8,1,5747910560116,0,2,415,1492440255208,191,2736451170072,479,8,1,186555031901,0,2,415,45983284480928,223,2736451170072,511,9,1,0,0,3,479,1678995287109,447,51731195041044,255,3078507566331])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511],28,511,-22689160076596,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2642903050429,-15311963757132,18382706057140,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2746124668231,-15311963757132,18485927674942,[(0, -103221617802)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] [⟨2,2632802040328,0,18828539981267,[(0, 10101010101)],[2,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,2736023658130,0,19034983216871,[(2, -206443235604),(1, 20202020202)],[3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2166766095999,-15311963757132,17327210530478,[(1, 1158717144464)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2156665085898,0,17296907500175,[(5, 30303030303),(3, 1738075716696)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3191958592359,-15311963757132,24676927500311,[(1, -891667848256)],[9,11,13,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3181857582258,0,25215882032139,[(9, 30303030303),(3, -1337501772384)],[11,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2612600020127,-15311963757132,22938851783615,[(9, 1738075716696),(5, -1337501772384)],[13,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5964768622321,0,36347526192391,[(13, -13408674408776),(11, -11131644160252),(7, -15232414145692)],[15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2146564075797,0,17256503459771,[(7, 40404040404)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5954667612220,0,36297021141886,[(23, -19040517682115),(15, 50505050505)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1970110053997,0,17940930310662,[(7, 746220127604)],[39,47,55,63,127,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5778213590420,0,40799652539301,[(39, -19040517682115),(15, 932775159505)],[47,63,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1960009043896,0,17890425260157,[(39, 50505050505),(23, 932775159505)],[55,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,5768112580319,0,40739046478695,[(55, -22848621218538),(47, 60606060606),(31, 1119330191406)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨16,206757052104,0,1809557781190,[(31, 34487463360696)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,20202020203,0,503672557883,[(95, 1305885223307),(63, 40235373920812)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,6286622998377,0,44711426438599,[(15, -1609271880280)],[143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6276521988276,0,44650820377993,[(143, 60606060606),(31, -1931126256336)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,6100067966476,0,49132499117966,[(143, 1119330191406),(47, -1931126256336)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6089966956375,0,49061792047259,[(175, 70707070707),(159, 1305885223307),(63, -2252980632392)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,528611428160,0,4415446457181,[(159, 40235373920812),(95, -2252980632392)],[223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,342056396259,0,3078507566331,[(223, 1492440255208),(191, 45983284480928),(127, -2574835008448)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,5934465592017,0,47662279768037,[(159, 2394394773813)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,5747910560116,0,51731195041044,[(415, 1492440255208),(191, 2736451170072)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,186555031901,0,1678995287109,[(415, 45983284480928),(223, 2736451170072)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 1678995287109),(447, 51731195041044),(255, 3078507566331)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(27, 269, 2657777532518972),(26, 49, 258923907045914),(25, 85, -2997609062447332),(24, 19, -681715383217484),(23, 135, 501441818908624),(22, 30, -15136649976394),(21, 66, -2524855821303552),(20, 19, -709563481739931),(19, 19, -727208883919931),(18, 8, -299472163021848),(17, 39, 62182872120554),(16, 11, -27617083595579),(15, 28, -1051155251522980),(14, 6, -122260070991014),(13, 11, -397803571429635),(12, 3, -61546231679722),(11, 11, -406979180563235),(10, 3, -63663679941322),(9, 8, -286597987979608),(8, 2, -75541067662540),(7, 3, -71986432033414),(6, 1, -38996013299786),(5, 3, -63784892062534),(4, 1, -36945628307066),(3, 2, -45657681976295),(2, 1, -22679059066495),(1, 1, -38104345451530),(0, 1, -38001123833728)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,12,[]⟩,⟨7,4,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06126

namespace NOTTKernel.R06126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06126

namespace NOTTKernel.R06126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06126

namespace NOTTKernel.R06126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06126

namespace NOTTKernel.R06126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06126

namespace NOTTKernel.R06126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06126

namespace NOTTKernel.R06126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,15,159],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06126
