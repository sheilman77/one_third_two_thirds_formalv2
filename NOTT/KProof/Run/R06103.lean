import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06103
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,13,143],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[119699228961600000,4,1,2],[11665303283840000,7,2,3],[33905983809510000,7,6,7],[1909119345500000000000,5,7,8],[427640310049000,12,5,7],[1909119345500000000,27,9418],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,6,-15990992126152,31,0,0,0,2087169475090,-11454716073000,0,1,1,0,2454150616794,-11454716073000,1,0,-366981141704,2,1,1,792935136689,0,1,0,1294234338401,3,2,1,1159916278393,0,2,2,-733962283408,1,2588468676802,5,2,1,2097429416122,-11454716073000,1,1,713442401344,7,3,1,803195077721] ++ ([0,2,5,3882703015203,3,1070163602016,9,2,1,3610579935077,-11454716073000,1,1,-2312858636566,11,3,1,2316345596676,0,2,9,3882703015203,3,-3469287954849,13,3,1,6005711307491,-11454716073000,2,9,-7185394117242,5,-11724845674107,15,4,1,4711476969090,0,3,13,5176937353604,11,-9580525489656,7,-15633127565476,23,4] ++ [1,793094067620,0,1,7,40404040404,31,5,1,4701375958989,0,2,23,-19541409456845,15,50505050505,39,4,1,365453757571,0,1,7,1750965280600,47,5,1,4273735648940,0,2,39,-19541409456845,15,2188706600750,55,5,1,355352747470,0,2,39,50505050505,23,2188706600750,63,6,1,4263634638839])) ++ (([0,3,55,-23449691348214,47,60606060606,31,2626447920900,95,6,1,457943340352,0,1,31,25460595711822,127,7,1,20202020202,0,2,95,3064189241050,63,29704028330459,141,4,1,5995610297390,-11454716073000,1,13,40404040404,143,5,1,4701375958989,0,2,141,6471171692005,15,50505050505,159,6,1,4691274948888] ++ [0,2,143,60606060606,31,60606060606,175,6,1,4263634638839,0,2,143,2626447920900,47,60606060606,191,7,1,4253533628738,0,3,175,70707070707,159,3064189241050,63,70707070707,223,7,1,447842330251,0,2,159,29704028330459,95,70707070707,255,8,1,10101010101,0,3,223,3501930561200,191,33947460949096]) ++ ([127,80808080808,399,6,1,4691274948888,0,1,143,60606060606,415,7,1,4681173938787,0,2,399,70707070707,159,70707070707,431,7,1,4253533628738,0,2,399,3064189241050,175,70707070707,447,8,1,4243432618637,0,3,431,80808080808,415,3501930561200,191,80808080808,479,8,1,437741320150,0,2] ++ [415,33947460949096,223,80808080808,511,9,1,0,0,3,479,3939671881350,447,38190893567733,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,399,415,431,447,479,511],31,511,-15990992126152,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2087169475090,-11454716073000,9857960142076,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend [⟨1,2454150616794,-11454716073000,11886156763885,[(0, -366981141704)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,399,415,431,447,479,511]⟩] [⟨2,792935136689,0,8563725803675,[(0, 1294234338401)],[2,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1159916278393,0,9297688087083,[(2, -733962283408),(1, 2588468676802)],[3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2097429416122,-11454716073000,12110227500270,[(1, 713442401344)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,803195077721,0,8227524485067,[(5, 3882703015203),(3, 1070163602016)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3610579935077,-11454716073000,23049184700641,[(1, -2312858636566)],[9,11,13,15,31,47,63,95,127,141,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2316345596676,0,19166481685438,[(9, 3882703015203),(3, -3469287954849)],[11,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,6005711307491,-11454716073000,33923944528698,[(9, -7185394117242),(5, -11724845674107)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,399,415,431,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4711476969090,0,28747007175094,[(13, 5176937353604),(11, -9580525489656),(7, -15633127565476)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,793094067620,0,8614760754712,[(7, 40404040404)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4701375958989,0,28696502124589,[(23, -19541409456845),(15, 50505050505)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,365453757571,0,6476559204467,[(7, 1750965280600)],[39,47,55,63,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4273735648940,0,29936351562782,[(39, -19541409456845),(15, 2188706600750)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,355352747470,0,6426054153962,[(39, 50505050505),(23, 2188706600750)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4263634638839,0,29875745502176,[(55, -23449691348214),(47, 60606060606),(31, 2626447920900)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,457943340352,0,3235906412767,[(31, 25460595711822)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,20202020202,0,171717171717,[(95, 3064189241050),(63, 29704028330459)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨18,5995610297390,-11454716073000,39828645735179,[(13, 40404040404)],[141,143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,4701375958989,0,33357474043174,[(141, 6471171692005),(15, 50505050505)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,4691274948888,0,33296867982568,[(143, 60606060606),(31, 60606060606)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,4263634638839,0,34109077110712,[(143, 2626447920900),(47, 60606060606)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,4253533628738,0,34038370040005,[(175, 70707070707),(159, 3064189241050),(63, 70707070707)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,447842330251,0,3592839652109,[(159, 29704028330459),(95, 70707070707)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,10101010101,0,90909090909,[(223, 3501930561200),(191, 33947460949096),(127, 80808080808)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 143 (default : Site)) [⟨25,4691274948888,0,37957839901153,[(143, 60606060606)],[399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,4681173938787,0,37887132830446,[(399, 70707070707),(159, 70707070707)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,4253533628738,0,38271701648541,[(399, 3064189241050),(175, 70707070707)],[431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,4243432618637,0,38190893567733,[(431, 80808080808),(415, 3501930561200),(191, 80808080808)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,437741320150,0,3939671881350,[(415, 33947460949096),(223, 80808080808)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,0,0,0,[(479, 3939671881350),(447, 38190893567733),(255, 90909090909)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(30, 336, 3315909902551489),(29, 63, 305204121607579),(28, 132, -3152958534527888),(27, 31, -719400304415275),(26, 31, -797230840844193),(25, 10, -247453691878456),(24, 141, 861448854187823),(23, 32, 47477814443940),(22, 70, -1753048852827228),(21, 21, -504073353432166),(20, 21, -551969068157654),(19, 10, -248059752484516),(18, 2, -76054226627475),(17, 39, 75484333024479),(16, 11, -25115490115822),(15, 28, -764819051764101),(14, 6, -65551707702203),(13, 11, -282944746823316),(12, 3, -33568829467690),(11, 11, -305182042945864),(10, 3, -38700513188278),(9, 8, -208261341791091),(8, 2, -76135034708283),(7, 3, -50926929461130),(6, 1, -30125547977422),(5, 3, -38821725309490),(4, 1, -27099246939512),(3, 2, -29200224662213),(2, 1, -14696757787751),(1, 1, -27812689340856),(0, 1, -27445708199152)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,61,[]⟩,⟨3,31,[]⟩]
def batchB002 : List Choice := [⟨5,45,[]⟩,⟨7,12,[]⟩,⟨9,1,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R06103

namespace NOTTKernel.R06103
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06103

namespace NOTTKernel.R06103
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06103

namespace NOTTKernel.R06103
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06103

namespace NOTTKernel.R06103
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06103

namespace NOTTKernel.R06103
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06103

namespace NOTTKernel.R06103
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R06103

namespace NOTTKernel.R06103
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,13,143],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06103
