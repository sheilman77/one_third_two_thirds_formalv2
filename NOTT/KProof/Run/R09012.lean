import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09012
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,21,213],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[1332814338302000000000,5,1,3],[43335928308490000,7,5,6],[34100292630330000000,1,8],[933664577917000000000,5,6,8],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7]]⟩
def wire : List Int := (([9,7,-34357702077051,33,0,0,0,4823651682142,0,0,1,1,0,4813550672041,0,1,0,10101010101,2,1,0,2147921995437,0,1,0,2675729686705,3,2,1,2137820985336,0,2,2,20202020202,1,5351459373410,5,2,1,6814228737965,0,1,1,-4001356131848,7,3,1,4138499051260] ++ ([0,2,5,8027189060115,3,-6002034197772,11,3,1,3460534313537,0,1,3,-3968139984603,15,4,1,5461212379461,0,2,11,-8002712263696,7,-5290853312804,21,3,1,6804127727864,0,1,5,30303030303,23,4,1,4128398041159,0,2,21,10702918746820,7,40404040404,31,5,1,5451111369360,0,2] ++ [23,-6613566641005,15,50505050505,47,5,1,40404040404,0,1,15,27104041695285,63,6,1,30303030303,0,2,47,60606060606,31,32524850034342,69,3,1,9270391402879,0,1,5,-7368487994742,71,4,1,6594661716174,0,2,69,10702918746820,7,-9824650659656,79,5,1,7917375044375,0,2,71,-6613566641005])) ++ (([15,-12280813324570,85,4,1,9260290392778,0,2,69,40404040404,21,-9824650659656,87,5,1,6584560706073,0,3,85,13378648433525,71,50505050505,23,-12280813324570,95,6,1,7907274034274,0,3,87,-7936279969206,79,60606060606,31,-14736975989484,111,6,1,2496566705318,0,2,79,32524850034342,47,-14736975989484,127,7] ++ [1,2486465695217,0,3,111,70707070707,95,37945658373399,63,-17193138654398,149,4,1,6794026717763,0,1,21,40404040404,151,5,1,4118297031058,0,2,149,13378648433525,23,50505050505,159,6,1,5441010359259,0,2,151,-7936279969206,31,60606060606,191,7,1,20202020202,0,2,159,37945658373399,63,70707070707]) ++ ([213,5,1,9250189382677,0,2,149,-12280813324570,85,50505050505,215,6,1,6574459695972,0,3,213,16054378120230,151,-14736975989484,87,60606060606,223,7,1,7897173024173,0,3,215,-9258993297407,159,-17193138654398,95,70707070707,255,8,1,2476364685116,0,3,223,43366466712456,191,-19649301319312,127,80808080808,469,6] ++ [1,6773824697561,0,1,213,14858188110696,471,7,1,4098095010856,0,2,469,18730107806935,215,17334552795812,479,8,1,5420808339057,0,2,471,-10581706625608,223,19810917480928,511,9,1,0,0,2,479,48787275051513,255,22287282166044])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,469,471,479,511],33,511,-34357702077051,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4823651682142,0,20598415131938,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,469,471,479,511]⟩] (HAppend.hAppend [⟨1,4813550672041,0,23253942798441,[(0, 10101010101)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,469,471,479,511]⟩] [⟨2,2147921995437,0,17922685445233,[(0, 2675729686705)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2137820985336,0,17902483425031,[(2, 20202020202),(1, 5351459373410)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,471,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6814228737965,0,32609671420641,[(1, -4001356131848)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,469,471,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4138499051260,0,24582482360526,[(5, 8027189060115),(3, -6002034197772)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,471,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,3460534313537,0,21870623409634,[(3, -3968139984603)],[11,15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5461212379461,0,29873335673330,[(11, -8002712263696),(7, -5290853312804)],[15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,6804127727864,0,39322890057596,[(5, 30303030303)],[21,23,31,63,85,87,95,127,149,151,159,191,213,215,223,255,469,471,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4128398041159,0,28619971310776,[(21, 10702918746820),(7, 40404040404)],[23,31,63,87,95,127,151,159,191,215,223,255,471,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,5451111369360,0,35233537951781,[(23, -6613566641005),(15, 50505050505)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,40404040404,0,2769293978045,[(15, 27104041695285)],[47,63,111,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,30303030303,0,2708687917439,[(47, 60606060606),(31, 32524850034342)],[63,127,191,255,511]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,9270391402879,0,59052999457716,[(5, -7368487994742)],[69,71,79,85,87,95,111,127,213,215,223,255,469,471,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,6594661716174,0,48350080710896,[(69, 10702918746820),(7, -9824650659656)],[71,79,87,95,111,127,215,223,255,471,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,7917375044375,0,54963647351901,[(71, -6613566641005),(15, -12280813324570)],[79,95,111,127,223,255,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨16,9260290392778,0,65756117084570,[(69, 40404040404),(21, -9824650659656)],[85,87,95,127,213,215,223,255,469,471,479,511]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,6584560706073,0,52377468651045,[(85, 13378648433525),(71, 50505050505),(23, -12280813324570)],[87,95,127,215,223,255,471,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,7907274034274,0,60313748620251,[(87, -7936279969206),(79, 60606060606),(31, -14736975989484)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,2496566705318,0,22438797317559,[(79, 32524850034342),(47, -14736975989484)],[111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,2486465695217,0,22368090246852,[(111, 70707070707),(95, 37945658373399),(63, -17193138654398)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨21,6794026717763,0,46026007684450,[(21, 40404040404)],[149,151,159,191,213,215,223,255,469,471,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,4118297031058,0,32647359250925,[(149, 13378648433525),(23, 50505050505)],[151,159,191,215,223,255,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,5441010359259,0,40583639220131,[(151, -7936279969206),(31, 60606060606)],[159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,20202020202,0,2637980846732,[(159, 37945658373399),(63, 70707070707)],[191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨25,9250189382677,0,71594499341947,[(149, -12280813324570),(85, 50505050505)],[213,215,223,255,469,471,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,6574459695972,0,55540121221717,[(213, 16054378120230),(151, -14736975989484),(87, 60606060606)],[215,223,255,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,7897173024173,0,65653748878500,[(215, -9258993297407),(159, -17193138654398),(95, 70707070707)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,2476364685116,0,22287282166044,[(223, 43366466712456),(191, -19649301319312),(127, 80808080808)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 213 (default : Site)) [⟨29,6773824697561,0,56935676232840,[(213, 14858188110696)],[469,471,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨30,4098095010856,0,38205568425905,[(469, 18730107806935),(215, 17334552795812)],[471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,5420808339057,0,48787275051513,[(471, -10581706625608),(223, 19810917480928)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,0,0,0,[(479, 48787275051513),(255, 22287282166044)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,469,471,479]⟩
def initial : Sparse.Cells := [(32, 225, 2207687092214490),(31, 81, -2645802882542565),(30, 21, -469796280092427),(29, 3, -99703835000850),(28, 144, -2307647936325834),(27, 60, -3142445812168050),(26, 18, -738304718836998),(25, 3, -144278399332938),(24, 28, -157263595095032),(23, 14, -554447736997970),(22, 5, -155175853390920),(21, 1, -38278250128091),(20, 56, -1064271347394624),(19, 14, -307683431565596),(18, 28, -1444307333797980),(17, 10, -413934781132470),(16, 2, -93820345981287),(15, 9, -458786485307074),(14, 4, -167472227023599),(13, 1, -45717445193540),(12, 14, -135044974314546),(11, 5, -67935716620180),(10, 9, -360135938306474),(9, 4, -130478271898374),(8, 1, -38318654168495),(7, 5, -203455925096605),(6, 2, -68594192032890),(5, 3, -102983748597911),(4, 1, -38348957198798),(3, 2, -60657912063684),(2, 1, -31681972390346),(1, 1, -34347601066950),(0, 1, -34357702077051)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,74,[]⟩,⟨5,18,[]⟩]
def batchB002 : List Choice := [⟨7,24,[]⟩,⟨11,37,[]⟩,⟨15,16,[]⟩,⟨21,6,[]⟩,⟨23,5,[]⟩]
def batchB007 : List Choice := [⟨31,6,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,1,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨469,0,[]⟩,⟨471,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R09012

namespace NOTTKernel.R09012
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09012

namespace NOTTKernel.R09012
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09012

namespace NOTTKernel.R09012
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09012

namespace NOTTKernel.R09012
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09012

namespace NOTTKernel.R09012
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09012

namespace NOTTKernel.R09012
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09012

namespace NOTTKernel.R09012
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R09012

namespace NOTTKernel.R09012
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,21,213],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09012
