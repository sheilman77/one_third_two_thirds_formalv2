import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06102
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,13,141],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[27362368967700000,3,1,2,1],[47962132828450000,7,6,7],[26791828244500000000,1,8],[2194106340813000000000,5,7,8],[66974872316000,12,5,7],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7]]⟩
def wire : List Int := (([9,6,-26419784837625,32,0,0,0,2785437908396,0,0,1,1,0,2775336898295,0,1,0,10101010101,2,1,1,2476266205479,0,1,0,309171702917,3,2,1,2466165195378,0,2,2,20202020202,1,618343405834,5,2,1,3038859577871,0,1,1,-527045359152,7,3,1,2729687874954] ++ ([0,2,5,927515108751,3,-790568038728,9,2,1,2765235888194,0,1,1,20202020202,11,3,1,2456064185277,0,2,9,927515108751,3,30303030303,13,3,1,6414963720035,0,2,9,-10949183495523,5,-10128312426492,15,4,1,6105792017118,0,3,13,1236686811668,11,-14598911327364,7,-13504416568656,23,4] ++ [1,2719586864853,0,1,7,40404040404,31,5,1,6095691007017,0,2,23,-16880520710820,15,50505050505,39,4,1,2652611992537,0,1,7,308303529668,47,5,1,6028716134701,0,2,39,-16880520710820,15,385379412085,55,5,1,2642510982436,0,2,39,50505050505,23,385379412085,63,6,1,6018615124600])) ++ (([0,3,55,-20256624852984,47,60606060606,31,462455294502,95,6,1,97277902620,0,1,31,35990478626382,127,7,1,20202020203,0,2,95,539531176919,63,41988891730779,141,4,1,6879838183469,0,1,13,-1859497853736,143,5,1,6570666480552,0,2,141,1545858514585,15,-2324372317170,159,6,1,6560565470451] ++ [0,2,143,60606060606,31,-2789246780604,175,6,1,6493590598135,0,2,143,462455294502,47,-2789246780604,191,7,1,6483489588034,0,3,175,70707070707,159,539531176919,63,-3254121244038,223,7,1,562152366054,0,2,159,41988891730779,95,-3254121244038,255,8,1,485076483637,0,3,223,616607059336,191,47987304835176]) ++ ([127,-3718995707472,397,5,1,6394761699832,0,1,141,2425382418185,399,6,1,6085589996915,0,2,397,1855030217502,143,2910458901822,415,7,1,6075488986814,0,2,399,70707070707,159,3395535385459,431,7,1,6008514114498,0,2,399,539531176919,175,3395535385459,447,8,1,5998413104397,0,3,431,80808080808] ++ [415,616607059336,191,3880611869096,479,8,1,77075882417,0,2,415,47987304835176,223,3880611869096,511,9,1,0,0,3,479,693682941753,447,53985717939573,255,4365688352733])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,397,399,415,431,447,479,511],32,511,-26419784837625,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2785437908396,0,19875391462537,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩] (HAppend.hAppend [⟨1,2775336898295,0,20164361145252,[(0, 10101010101)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩] [⟨2,2476266205479,0,19566219759620,[(0, 309171702917)],[2,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2466165195378,0,19546017739418,[(2, 20202020202),(1, 618343405834)],[3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3038859577871,0,21264100886897,[(1, -527045359152)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2729687874954,0,20336585778146,[(5, 927515108751),(3, -790568038728)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,2765235888194,0,23555811280454,[(1, 20202020202)],[9,11,13,15,31,47,63,95,127,141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2456064185277,0,22628296171703,[(9, 927515108751),(3, 30303030303)],[11,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,6414963720035,0,38463894310735,[(9, -10949183495523),(5, -10128312426492)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6105792017118,0,37227207499067,[(13, 1236686811668),(11, -14598911327364),(7, -13504416568656)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2719586864853,0,20296181737742,[(7, 40404040404)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6095691007017,0,37176702448562,[(23, -16880520710820),(15, 50505050505)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2652611992537,0,22429464573561,[(7, 308303529668)],[39,47,55,63,127,175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6028716134701,0,42696190436646,[(39, -16880520710820),(15, 385379412085)],[47,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2642510982436,0,22378959523056,[(39, 50505050505),(23, 385379412085)],[55,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6018615124600,0,42635584376040,[(55, -20256624852984),(47, 60606060606),(31, 462455294502)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,97277902620,0,1186223822180,[(31, 35990478626382)],[95,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,20202020203,0,646692645261,[(95, 539531176919),(63, 41988891730779)],[127,255,511]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,6879838183469,0,48169651116819,[(13, -1859497853736)],[141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,6570666480552,0,46623792602234,[(141, 1545858514585),(15, -2324372317170)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6560565470451,0,46563186541628,[(143, 60606060606),(31, -2789246780604)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨21,6493590598135,0,52423700258616,[(143, 462455294502),(47, -2789246780604)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,6483489588034,0,52352993187909,[(175, 70707070707),(159, 539531176919),(63, -3254121244038)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,562152366054,0,4574294810849,[(159, 41988891730779),(95, -3254121244038)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,485076483637,0,4365688352733,[(223, 616607059336),(191, 47987304835176),(127, -3718995707472)],[255,511]⟩] (HAppend.hAppend (List.replicate 141 (default : Site)) [⟨25,6394761699832,0,50606725065138,[(141, 2425382418185)],[397,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,6085589996915,0,48751694847636,[(397, 1855030217502),(143, 2910458901822)],[399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,6075488986814,0,48680987776929,[(399, 70707070707),(159, 3395535385459)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,6008514114498,0,54066526020381,[(399, 539531176919),(175, 3395535385459)],[431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,5998413104397,0,53985717939573,[(431, 80808080808),(415, 616607059336),(191, 3880611869096)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,77075882417,0,693682941753,[(415, 47987304835176),(223, 3880611869096)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(479, 693682941753),(447, 53985717939573),(255, 4365688352733)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,397,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(31, 342, 3343471355084139),(30, 65, 373557117201857),(29, 136, -5184048768078902),(28, 33, -1241078071498976),(27, 33, -1254205146472912),(26, 12, -447078783312041),(25, 2, -73271937787115),(24, 141, 151253917229958),(23, 32, -79998375697111),(22, 70, -2983423080568486),(21, 21, -871779905404602),(20, 21, -879281091103994),(19, 10, -406621494978150),(18, 2, -78122702623485),(17, 39, -19126558274109),(16, 11, -46688677255058),(15, 28, -1154061692426972),(14, 6, -156590427285168),(13, 11, -439101248784828),(12, 3, -78547191102573),(11, 11, -442583942145260),(10, 3, -79350889570365),(9, 8, -312995530846475),(8, 2, -74403706916013),(7, 3, -77283112174161),(6, 1, -26389481807322),(5, 3, -79472101691577),(4, 1, -26936729186676),(3, 2, -51881751536196),(2, 1, -26110613134708),(1, 1, -26409683827524),(0, 1, -26419784837625)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,10,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,2,[]⟩,⟨11,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,5,[]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨397,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06102

namespace NOTTKernel.R06102
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06102

namespace NOTTKernel.R06102
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06102

namespace NOTTKernel.R06102
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06102

namespace NOTTKernel.R06102
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06102

namespace NOTTKernel.R06102
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06102

namespace NOTTKernel.R06102
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,13,141],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06102
