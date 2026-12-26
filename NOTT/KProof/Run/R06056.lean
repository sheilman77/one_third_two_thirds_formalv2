import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,3,223],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090910,[],[[291264232691700000,3,5,6,5],[35436788365420000,7,6,7],[17819404283720000000,1,8],[1771839418271000000000,5,7,8],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7]]⟩
def wire : List Int := (([9,2,-15729490443948,32,0,0,0,1862748509178,0,0,1,1,0,1852647499077,0,1,0,10101010101,2,1,1,1852647499077,0,1,0,10101010101,3,2,1,4495167282070,0,2,2,-5285039565986,1,-5285039565986,5,2,1,1842546488976,0,1,1,20202020202,7,3,1,4755942008373] ++ ([0,2,5,-8740186558191,3,-782324178909,9,2,1,1842546488976,0,1,1,20202020202,11,3,1,4485066271969,0,2,9,-7927559348979,3,30303030303,13,3,1,1832445478875,0,2,9,30303030303,5,30303030303,15,4,1,4745840998272,0,3,13,-11653582077588,11,-1043098905212,7,40404040404,23,4] ++ [1,4745840998272,0,1,7,40404040404,31,5,1,4735739988171,0,2,23,50505050505,15,50505050505,39,4,1,1562322934952,0,1,7,12774476293684,47,5,1,1552221924851,0,2,39,50505050505,15,15968095367105,55,5,1,1552221924851,0,2,39,50505050505,23,15968095367105,63,6,1,1542120914750])) ++ (([0,3,55,60606060606,47,60606060606,31,19161714440526,95,6,1,3213821093623,0,1,31,9131513367288,127,7,1,20202020202,0,2,95,22355333513947,63,10653432261836,131,3,1,4485066271969,0,1,3,30303030303,135,4,1,4745840998272,0,2,131,-1043098905212,7,40404040404,139,4,1,4474965261868] ++ [0,2,131,40404040404,11,40404040404,143,5,1,4735739988171,0,3,139,-1303873631515,135,50505050505,15,50505050505,151,5,1,4735739988171,0,2,135,50505050505,23,50505050505,159,6,1,4725638978070,0,3,151,60606060606,143,60606060606,31,60606060606,167,5,1,1552221924851,0,2,135,15968095367105]) ++ ([39,50505050505,175,6,1,1542120914750,0,3,167,60606060606,143,19161714440526,47,60606060606,183,6,1,1542120914750,0,3,167,60606060606,151,19161714440526,55,60606060606,191,7,1,1532019904649,0,4,183,70707070707,175,70707070707,159,22355333513947,63,70707070707,223,7,1,3203720083522,0,2,159,10653432261836] ++ [95,70707070707,255,8,1,10101010101,0,3,223,25548952587368,191,12175351156384,127,80808080808,479,8,1,3193619073421,0,1,223,80808080808,511,9,1,0,0,2,479,28742571660789,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255,479,511],32,511,-15729490443948,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1862748509178,0,15000853310460,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,1852647499077,0,14990752300359,[(0, 10101010101)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255,479,511]⟩] [⟨2,1852647499077,0,17643373093453,[(0, 10101010101)],[2,3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4495167282070,0,22928412659439,[(2, -5285039565986),(1, -5285039565986)],[3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1842546488976,0,14970550280157,[(1, 20202020202)],[5,7,13,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4755942008373,0,23710736838348,[(5, -8740186558191),(3, -782324178909)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1842546488976,0,15230571813979,[(1, 20202020202)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4485066271969,0,25810751956052,[(9, -7927559348979),(3, 30303030303)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1832445478875,0,15200268783676,[(9, 30303030303),(5, 30303030303)],[13,15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4745840998272,0,26853850861264,[(13, -11653582077588),(11, -1043098905212),(7, 40404040404)],[15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4745840998272,0,26853850861264,[(7, 40404040404)],[23,31,55,63,95,127,151,159,183,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4735739988171,0,29986863874079,[(23, 50505050505),(15, 50505050505)],[31,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1562322934952,0,10936260544664,[(7, 12774476293684)],[39,47,55,63,127,167,175,183,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1552221924851,0,10885755494159,[(39, 50505050505),(15, 15968095367105)],[47,63,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1552221924851,0,10885755494159,[(39, 50505050505),(23, 15968095367105)],[55,63,127,183,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1542120914750,0,10825149433553,[(55, 60606060606),(47, 60606060606),(31, 19161714440526)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,3213821093623,0,22527050685664,[(31, 9131513367288)],[95,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,20202020202,0,171717171717,[(95, 22355333513947),(63, 10653432261836)],[127,255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,4485066271969,0,27322569840499,[(3, 30303030303)],[131,135,139,143,151,159,167,175,183,191,223,255,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,4745840998272,0,28365668745711,[(131, -1043098905212),(7, 40404040404)],[135,143,151,159,167,175,183,191,223,255,479,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4474965261868,0,30194808127011,[(131, 40404040404),(11, 40404040404)],[139,143,159,175,191,223,255,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨21,4735739988171,0,31498681758526,[(139, -1303873631515),(135, 50505050505),(15, 50505050505)],[143,159,175,191,223,255,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,4735739988171,0,31498681758526,[(135, 50505050505),(23, 50505050505)],[151,159,183,191,223,255,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,4725638978070,0,34621593761240,[(151, 60606060606),(143, 60606060606),(31, 60606060606)],[159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,1552221924851,0,12397573378606,[(135, 15968095367105),(39, 50505050505)],[167,175,183,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1542120914750,0,12336967318000,[(167, 60606060606),(143, 19161714440526),(47, 60606060606)],[175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1542120914750,0,12336967318000,[(167, 60606060606),(151, 19161714440526),(55, 60606060606)],[183,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1532019904649,0,12266260247293,[(183, 70707070707),(175, 70707070707),(159, 22355333513947),(63, 70707070707)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,3203720083522,0,25639861678277,[(159, 10653432261836),(95, 70707070707)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,10101010101,0,90909090909,[(223, 25548952587368),(191, 12175351156384),(127, 80808080808)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨30,3193619073421,0,28742571660789,[(223, 80808080808)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(479, 28742571660789),(255, 90909090909)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255,479]⟩
def initial : Sparse.Cells := [(31, 259, 2538651545458953),(30, 48, -611396180978873),(29, 211, 1751222468538155),(28, 48, -615274968857657),(27, 124, -569494519531632),(26, 22, -136420441211334),(25, 37, -224946319689653),(24, 8, -61623577418820),(23, 37, -852099378163693),(22, 8, -179413745761660),(21, 18, -416351047444614),(20, 5, -107321230438724),(19, 5, -111926117957592),(18, 2, -41948251939060),(17, 39, 196747174190652),(16, 11, -158130362159673),(15, 28, -189327235634500),(14, 6, -49525318403546),(13, 11, -93034069907201),(12, 3, -29689451448268),(11, 11, -258577009199841),(10, 3, -67891668208108),(9, 8, -191240896547288),(8, 2, -31337768766684),(7, 3, -65574998701684),(6, 1, -15699187413645),(5, 3, -68012880329320),(4, 1, -15699187413645),(3, 2, -42008857999666),(2, 1, -15719389433847),(1, 1, -15719389433847),(0, 1, -15729490443948)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06056

namespace NOTTKernel.R06056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06056

namespace NOTTKernel.R06056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06056

namespace NOTTKernel.R06056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06056

namespace NOTTKernel.R06056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06056

namespace NOTTKernel.R06056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06056

namespace NOTTKernel.R06056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,3,223],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06056
