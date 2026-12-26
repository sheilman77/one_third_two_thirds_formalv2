import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,9,255],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090910,[],[[8322631215370000,8,2,3],[45838684392320000,7,6,7],[2291934219616000000000,5,7,8],[2291934219616000000,27,9418],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,6,-20083338854356,28,0,0,0,2382843310524,-13751605317696,0,1,1,0,2372742300423,-13751605317696,1,0,10101010101,2,1,1,2372742300423,0,1,0,10101010101,3,2,1,2362641290322,0,2,2,20202020202,1,20202020202,5,2,1,1530378168785,-13751605317696,1,1,1684728263276,7,3,1,1520277158684] ++ ([0,2,5,30303030303,3,2527092394914,9,2,1,6626159132047,-13751605317696,1,1,-8506833663248,11,3,1,6616058121946,0,2,9,30303030303,3,-12760250494872,13,3,1,5783795000409,-13751605317696,2,9,2527092394914,5,-12760250494872,15,4,1,5773693990308,0,3,13,40404040404,11,3369456526552,7,-17013667326496,23,4] ++ [1,1510176148583,0,1,7,40404040404,31,5,1,5763592980207,0,2,23,-21267084158120,15,50505050505,39,4,1,1510176148583,0,1,7,40404040404,47,5,1,5763592980207,0,2,39,-21267084158120,15,50505050505,55,5,1,1500075138482,0,2,39,50505050505,23,50505050505,63,6,1,5753491970106])) ++ ([0,3,55,-25520500989744,47,60606060606,31,60606060606,95,6,1,30303030303,0,1,31,34399739699424,127,7,1,20202020202,0,2,95,70707070707,63,40133029649328,137,3,1,6616058121946,-13751605317696,1,9,30303030303,139,4,1,6605957111845,0,2,137,40404040404,11,40404040404,141,4,1,5773693990308] ++ ([-13751605317696,2,137,3369456526552,13,40404040404,143,5,1,5763592980207,0,3,141,50505050505,139,4211820658190,15,50505050505,159,6,1,5753491970106,0,2,143,60606060606,31,60606060606,175,6,1,5753491970106,0,2,143,60606060606,47,60606060606,191,7,1,5743390960005,0,3,175,70707070707,159,70707070707] ++ [63,70707070707,223,7,1,20202020202,0,2,159,40133029649328,95,70707070707,255,8,1,10101010101,0,3,223,80808080808,191,45866319599232,127,80808080808,511,9,1,0,0,1,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,137,139,141,143,159,175,191,223,255,511],28,511,-20083338854356,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2382843310524,-13751605317696,15140616127812,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,137,139,141,143,159,175,191,223,255,511]⟩] (HAppend.hAppend [⟨1,2372742300423,-13751605317696,15130515117711,[(0, 10101010101)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,137,139,141,143,159,175,191,223,255,511]⟩] [⟨2,2372742300423,0,15962778239248,[(0, 10101010101)],[2,3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255,511]⟩])) (HAppend.hAppend [⟨3,2362641290322,0,15942576219046,[(2, 20202020202),(1, 20202020202)],[3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1530378168785,-13751605317696,13445786854435,[(1, 1684728263276)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1520277158684,0,13415483824132,[(5, 30303030303),(3, 2527092394914)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,6626159132047,-13751605317696,37260165427671,[(1, -8506833663248)],[9,11,13,15,31,47,63,95,127,137,139,141,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6616058121946,0,38062125518905,[(9, 30303030303),(3, -12760250494872)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5783795000409,-13751605317696,34733073032757,[(9, 2527092394914),(5, -12760250494872)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5773693990308,0,34692668992353,[(13, 40404040404),(11, 3369456526552),(7, -17013667326496)],[15,31,47,63,95,127,143,159,175,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1510176148583,0,13375079783728,[(7, 40404040404)],[23,31,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5763592980207,0,34642163941848,[(23, -21267084158120),(15, 50505050505)],[31,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1510176148583,0,14834750881806,[(7, 40404040404)],[39,47,55,63,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5763592980207,0,40365352881651,[(39, -21267084158120),(15, 50505050505)],[47,63,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1500075138482,0,14784245831301,[(39, 50505050505),(23, 50505050505)],[55,63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,5753491970106,0,40304746821045,[(55, -25520500989744),(47, 60606060606),(31, 60606060606)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨16,30303030303,0,242424242424,[(31, 34399739699424)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,20202020202,0,171717171717,[(95, 70707070707),(63, 40133029649328)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨18,6616058121946,-13751605317696,43785314458708,[(9, 30303030303)],[137,139,141,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6605957111845,0,44577173539841,[(137, 40404040404),(11, 40404040404)],[139,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,5773693990308,-13751605317696,40415857932156,[(137, 3369456526552),(13, 40404040404)],[141,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,5763592980207,0,40365352881651,[(141, 50505050505),(139, 4211820658190),(15, 50505050505)],[143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,5753491970106,0,40304746821045,[(143, 60606060606),(31, 60606060606)],[159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,5753491970106,0,46027935760848,[(143, 60606060606),(47, 60606060606)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,5743390960005,0,45957228690141,[(175, 70707070707),(159, 70707070707),(63, 70707070707)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,20202020202,0,171717171717,[(159, 40133029649328),(95, 70707070707)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,10101010101,0,90909090909,[(223, 80808080808),(191, 45866319599232),(127, 80808080808)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨27,0,0,0,[(255, 90909090909)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,137,139,141,143,159,175,191,223,255]⟩
def initial : Sparse.Cells := [(27, 156, 1549173747395051),(26, 156, 1534991929213247),(25, 37, 266454363818598),(24, 80, -2564766482291768),(23, 26, -793853230145841),(22, 26, -793853230145841),(21, 15, -433102896332067),(20, 3, -123556059011368),(19, 4, -122564493430634),(18, 1, -42301373794896),(17, 39, 157857065606449),(16, 11, 16071045304134),(15, 28, -982716587656646),(14, 6, -106274732272454),(13, 11, -362326091389530),(12, 3, -53288881287742),(11, 11, -362326091389530),(10, 3, -53288881287742),(9, 8, -245639998031468),(8, 2, -84704949823832),(7, 3, -94176341115050),(6, 1, -42331676825199),(5, 3, -53410093408954),(4, 1, -32140114898675),(3, 2, -40106071648106),(2, 1, -20073237844255),(1, 1, -33824843161951),(0, 1, -33834944172052)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,17,[]⟩,⟨7,4,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨137,0,[]⟩,⟨139,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06084

namespace NOTTKernel.R06084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06084

namespace NOTTKernel.R06084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06084

namespace NOTTKernel.R06084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06084

namespace NOTTKernel.R06084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06084

namespace NOTTKernel.R06084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06084

namespace NOTTKernel.R06084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,9,255],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06084
