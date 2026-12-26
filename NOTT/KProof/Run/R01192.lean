import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,183],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090908,[],[[104708497588800000,4,6,7],[39913953969750000,7,6,7],[2031943280197000000000,5,7,8],[146478817346950000000,26,8,20,177],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,4,-24767987775058,27,0,0,0,3020485437846,0,0,1,1,1,3010384427745,0,1,0,10101010101,2,1,1,3010384427745,0,1,0,10101010101,3,2,1,3000283417644,0,2,2,20202020202,1,20202020202,5,2,1,3000283417644,0,1,1,20202020202,7,3,1,2990182407543] ++ ([0,2,5,30303030303,3,30303030303,9,2,1,3000283417644,0,1,1,20202020202,11,3,1,2990182407543,0,2,9,30303030303,3,30303030303,13,3,1,2990182407543,0,2,9,30303030303,5,30303030303,15,4,1,2980081397442,0,3,13,40404040404,11,40404040404,7,40404040404,23,4] ++ [1,6080313789802,0,1,7,-12360525529036,31,5,1,6146440565946,0,2,23,-330633880720,15,-15831795842520,39,4,1,2980081397442,0,1,7,40404040404,47,5,1,2969980387341,0,2,39,50505050505,15,50505050505,55,5,1,6070212779701,0,2,39,-15450656911295,23,50505050505,63,6,1,6136339555845])) ++ ([0,3,55,-396760656864,47,-18998155011024,31,60606060606,95,6,1,29570070820,0,1,31,36701222970756,127,7,1,19469060719,0,2,95,70707070707,63,42818093465882,151,5,1,6968578805926,0,1,23,-4441325080620,159,6,1,7034705582070,0,2,151,-396760656864,31,-5329590096744,183,6,1,6958477795825] ++ ([0,2,151,60606060606,55,-5329590096744,191,7,1,7024604571969,0,3,183,-462887433008,159,70707070707,63,-6217855112868,223,7,1,917835086944,0,2,159,42818093465882,95,-6217855112868,255,8,1,907734076843,0,3,223,80808080808,191,48934963961008,127,-7106120128992,439,7,1,6050743718982,0,1,183,6354138537901] ++ [447,8,1,6116870495126,0,2,439,-529014209152,191,7261872614744,511,9,1,0,0,2,447,55051834456134,255,8169606691587])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511],27,511,-24767987775058,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3020485437846,0,22104630862548,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] (HAppend.hAppend [⟨1,3010384427745,0,22094529852447,[(0, 10101010101)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] [⟨2,3010384427745,0,22094529852447,[(0, 10101010101)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩])) (HAppend.hAppend [⟨3,3000283417644,0,22074327832245,[(2, 20202020202),(1, 20202020202)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3000283417644,0,22074327832245,[(1, 20202020202)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2990182407543,0,22044024801942,[(5, 30303030303),(3, 30303030303)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3000283417644,0,22074327832245,[(1, 20202020202)],[9,11,13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2990182407543,0,22044024801942,[(9, 30303030303),(3, 30303030303)],[11,15,31,47,63,95,127,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2990182407543,0,22044024801942,[(9, 30303030303),(5, 30303030303)],[13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2980081397442,0,22003620761538,[(13, 40404040404),(11, 40404040404),(7, 40404040404)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6080313789802,0,37504782723338,[(7, -12360525529036)],[23,31,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6146440565946,0,37835416604058,[(23, -330633880720),(15, -15831795842520)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2980081397442,0,24933930067958,[(7, 40404040404)],[39,47,55,63,127,183,191,255,439,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,2969980387341,0,24883425017453,[(39, 50505050505),(15, 50505050505)],[47,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6070212779701,0,43484819371613,[(39, -15450656911295),(23, 50505050505)],[55,63,127,183,191,255,439,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6136339555845,0,43881580028477,[(55, -396760656864),(47, -18998155011024),(31, 60606060606)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,29570070820,0,1134193633302,[(31, 36701222970756)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,19469060719,0,1063486562595,[(95, 70707070707),(63, 42818093465882)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,6968578805926,0,50671747581413,[(23, -4441325080620)],[151,159,183,191,223,255,439,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,7034705582070,0,51068508238277,[(151, -396760656864),(31, -5329590096744)],[159,191,223,255,447,511]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6958477795825,0,56641683219587,[(151, 60606060606),(55, -5329590096744)],[183,191,255,439,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,7024604571969,0,57104570652595,[(183, -462887433008),(159, 70707070707),(63, -6217855112868)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,917835086944,0,8250414772395,[(159, 42818093465882),(95, -6217855112868)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,907734076843,0,8169606691587,[(223, 80808080808),(191, 48934963961008),(127, -7106120128992)],[255,511]⟩] (HAppend.hAppend (List.replicate 183 (default : Site)) [⟨24,6050743718982,0,54522820246982,[(183, 6354138537901)],[439,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,6116870495126,0,55051834456134,[(439, -529014209152),(191, 7261872614744)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 55051834456134),(255, 8169606691587)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447]⟩
def initial : Sparse.Cells := [(26, 175, 1725235052587412),(25, 60, -2299546472775858),(24, 9, -330541282864839),(23, 115, -217833311537275),(22, 25, -121944738058320),(21, 51, -2334599565380595),(20, 9, -387728529705948),(19, 14, -620529281512268),(18, 3, -124527696972324),(17, 39, 18146312900720),(16, 11, -32472358826852),(15, 28, -1149065723094901),(14, 6, -231405110334978),(13, 11, -270781198858973),(12, 3, -74000933022144),(11, 11, -436185811505168),(10, 3, -111203721730464),(9, 8, -197335821392384),(8, 2, -49414763428904),(7, 3, -74122145143356),(6, 1, -24737684744755),(5, 3, -74122145143356),(4, 1, -24737684744755),(3, 2, -49475369489510),(2, 1, -24757886764957),(1, 1, -24757886764957),(0, 1, -24767987775058)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01192

namespace NOTTKernel.R01192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01192

namespace NOTTKernel.R01192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01192

namespace NOTTKernel.R01192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01192

namespace NOTTKernel.R01192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01192

namespace NOTTKernel.R01192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01192

namespace NOTTKernel.R01192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,183],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01192
