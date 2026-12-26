import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,21,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[47976789567980000,7,5,6],[4147430965050000000,1,7],[30562340480330000000,1,8],[1751545918866000000000,5,6,8],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6]]⟩
def wire : List Int := (([9,7,-34325223285532,33,0,0,0,3541684215244,0,0,1,1,0,3531583205143,0,1,0,10101010101,2,1,0,3531583205143,0,1,0,10101010101,3,2,1,3521482195042,0,2,2,20202020202,1,20202020202,5,2,1,6465491218621,0,1,1,-5867816026956,7,3,1,6455390208520] ++ ([0,2,5,30303030303,3,-8801724040434,11,3,1,3511381184941,0,1,3,30303030303,15,4,1,6445289198419,0,2,11,-11735632053912,7,40404040404,21,3,1,6455390208520,0,1,5,30303030303,23,4,1,6445289198419,0,2,21,40404040404,7,40404040404,31,5,1,6435188188318,0,2] ++ [23,50505050505,15,50505050505,47,5,1,445046126808,0,1,15,30001215358055,63,6,1,434945116707,0,2,47,60606060606,31,36001458429666,69,3,1,7749977327586,0,1,5,-3853458326895,71,4,1,7739876317485,0,2,69,40404040404,7,-5137944435860,79,5,1,7729775307384,0,2,71,50505050505])) ++ (([15,-6422430544825,85,4,1,7739876317485,0,2,69,40404040404,21,-5137944435860,87,5,1,7729775307384,0,3,85,50505050505,71,50505050505,23,-6422430544825,95,6,1,7719674297283,0,3,87,60606060606,79,60606060606,31,-7706916653790,111,6,1,1729532235773,0,2,79,36001458429666,47,-7706916653790,127,7] ++ [1,1719431225672,0,3,111,70707070707,95,42001701501277,63,-8991402762755,149,4,1,6040647112015,0,1,21,1658972386020,151,5,1,6030546101914,0,2,149,50505050505,23,2073715482525,159,6,1,6020445091813,0,2,151,60606060606,31,2488458579030,191,7,1,20202020202,0,2,159,42001701501277,63,2903201675535]) ++ ([213,5,1,7325133220980,0,2,149,-6422430544825,85,2073715482525,215,6,1,7315032210879,0,3,213,60606060606,151,-7706916653790,87,2488458579030,223,7,1,7304931200778,0,3,215,70707070707,159,-8991402762755,95,2903201675535,255,8,1,1304688129167,0,3,223,48001944572888,191,-10275888871720,127,3317944772040,351,7] ++ [1,6414986168116,0,1,95,9132816904169,383,8,1,414743096505,0,2,351,48001944572888,127,10437505033336,479,8,1,6000243071611,0,2,351,3317944772040,223,10437505033336,511,9,1,0,0,3,479,54002187644499,383,3732687868545,255,11742193162503])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,351,383,479,511],33,511,-34325223285532,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3541684215244,0,22756301391673,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,351,383,479,511]⟩] (HAppend.hAppend [⟨1,3531583205143,0,22746200381572,[(0, 10101010101)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,351,383,479,511]⟩] [⟨2,3531583205143,0,22746200381572,[(0, 10101010101)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3521482195042,0,22725998361370,[(2, 20202020202),(1, 20202020202)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6465491218621,0,34502034455686,[(1, -5867816026956)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6455390208520,0,34471731425383,[(5, 30303030303),(3, -8801724040434)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,351,383,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,3511381184941,0,22695695331067,[(3, 30303030303)],[11,15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6445289198419,0,34431327384979,[(11, -11735632053912),(7, 40404040404)],[15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,6455390208520,0,40461873486893,[(5, 30303030303)],[21,23,31,63,85,87,95,127,149,151,159,191,213,215,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6445289198419,0,40421469446489,[(21, 40404040404),(7, 40404040404)],[23,31,63,87,95,127,151,159,191,215,223,255,351,383,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,6435188188318,0,40370964395984,[(23, 50505050505),(15, 50505050505)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,445046126808,0,4430112026924,[(15, 30001215358055)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,434945116707,0,4369505966318,[(47, 60606060606),(31, 36001458429666)],[63,127,191,255,383,511]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,7749977327586,0,50333267493163,[(5, -3853458326895)],[69,71,79,85,87,95,111,127,213,215,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,7739876317485,0,50292863452759,[(69, 40404040404),(7, -5137944435860)],[71,79,87,95,111,127,215,223,255,351,383,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,7729775307384,0,50242358402254,[(71, 50505050505),(15, -6422430544825)],[79,95,111,127,223,255,351,383,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨16,7739876317485,0,56283005514269,[(69, 40404040404),(21, -5137944435860)],[85,87,95,127,213,215,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,7729775307384,0,56232500463764,[(85, 50505050505),(71, 50505050505),(23, -6422430544825)],[87,95,127,215,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,7719674297283,0,56171894403158,[(87, 60606060606),(79, 60606060606),(31, -7706916653790)],[95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1729532235773,0,14240899972588,[(79, 36001458429666),(47, -7706916653790)],[111,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1719431225672,0,14170192901881,[(111, 70707070707),(95, 42001701501277),(63, -8991402762755)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨21,6040647112015,0,43579116903171,[(21, 1658972386020)],[149,151,159,191,213,215,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,6030546101914,0,43528611852666,[(149, 50505050505),(23, 2073715482525)],[151,159,191,215,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,6020445091813,0,43468005792060,[(151, 60606060606),(31, 2488458579030)],[159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,20202020202,0,1466304290783,[(159, 42001701501277),(63, 2903201675535)],[191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨25,7325133220980,0,59875450866704,[(149, -6422430544825),(85, 2073715482525)],[213,215,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,7315032210879,0,59814844806098,[(213, 60606060606),(151, -7706916653790),(87, 2488458579030)],[215,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,7304931200778,0,59744137735391,[(215, 70707070707),(159, -8991402762755),(95, 2903201675535)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,1304688129167,0,11742193162503,[(223, 48001944572888),(191, -10275888871720),(127, 3317944772040)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨29,6414986168116,0,51734632441433,[(95, 9132816904169)],[351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,414743096505,0,3732687868545,[(351, 48001944572888),(127, 10437505033336)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨31,6000243071611,0,54002187644499,[(351, 3317944772040),(223, 10437505033336)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,0,0,0,[(479, 54002187644499),(383, 3732687868545),(255, 11742193162503)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,351,383,479]⟩
def initial : Sparse.Cells := [(32, 316, 3099928192669570),(31, 88, -3143064718667740),(30, 84, 178838452838336),(29, 28, -1099256518723756),(28, 144, -692459650575150),(27, 60, -2762960955561264),(26, 18, -806774609845668),(25, 3, -130055234762661),(24, 28, -57235629867658),(23, 14, -557893689184244),(22, 5, -196485238879337),(21, 1, -38493662886064),(20, 56, -650459758345588),(19, 14, -218631683493402),(18, 28, -1354975392040488),(17, 10, -466765956906838),(16, 2, -89286572296822),(15, 9, -435891092581847),(14, 4, -185755749759868),(13, 1, -44036396629282),(12, 14, -128010585158782),(11, 5, -68219133509599),(10, 9, -384107607819207),(9, 4, -166336942973878),(8, 1, -40152635272084),(7, 5, -218225210299874),(6, 2, -68529234449852),(5, 3, -126345923863410),(4, 1, -40182938302387),(3, 2, -68589840510458),(2, 1, -34315122275431),(1, 1, -34315122275431),(0, 1, -34325223285532)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,18,[]⟩,⟨5,12,[]⟩,⟨7,14,[]⟩,⟨11,15,[]⟩,⟨15,14,[]⟩,⟨21,0,[]⟩,⟨23,3,[]⟩,⟨31,4,[]⟩]
def batchB008 : List Choice := [⟨47,14,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,1,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R09005

namespace NOTTKernel.R09005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09005

namespace NOTTKernel.R09005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09005

namespace NOTTKernel.R09005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09005

namespace NOTTKernel.R09005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09005

namespace NOTTKernel.R09005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09005

namespace NOTTKernel.R09005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R09005

namespace NOTTKernel.R09005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,21,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09005
