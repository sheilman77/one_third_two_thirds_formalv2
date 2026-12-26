import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01793
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,223],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013001964380,[],[[88101029349900000,3,5,6,5],[45594948532500000,7,6,7],[28121679202930000000,1,8],[1748771595666000000000,5,7,8],[14446627090000000,1,0],[14446627090000000,1,1],[14446627090000000,1,2],[14446627090000000,1,3],[14446627090000000,1,4],[14446627090000000,1,5],[14446627090000000,1,6],[14446627090000000,1,7]]⟩
def wire : List Int := (([9,5,-27293735596078,26,0,0,0,2823725221963,0,0,1,1,0,2822280559254,0,1,0,1444662709,2,1,0,2822280559254,0,1,0,1444662709,3,2,0,2820835896545,0,2,2,2889325418,1,2889325418,5,2,1,2820835896545,0,1,1,2889325418,7,3,1,2901325191132] ++ ([0,2,5,-241467883761,3,-241467883761,9,2,1,2820835896545,0,1,1,2889325418,11,3,1,2819391233836,0,2,9,4333988127,3,4333988127,13,3,1,2819391233836,0,2,9,4333988127,5,4333988127,15,4,1,2899880528423,0,3,13,-321957178348,11,-321957178348,7,5778650836,23,4] ++ [1,5781914569865,0,1,7,-11522357514932,31,5,1,5780469907156,0,2,23,7223313545,15,-14402946893665,39,4,1,1936936277629,0,1,7,3857555654012,47,5,1,1935491614920,0,2,39,7223313545,15,4821944567515,55,5,1,4817525656362,0,2,39,-14402946893665,23,4821944567515,63,6,1,4816080993653])) ++ ([0,3,55,8667976254,47,-17283536272398,31,5786333481018,95,6,1,967278238921,0,1,31,28879150009410,127,7,1,2889325418,0,2,95,6750722394521,63,33692341677645,151,5,1,6842421569074,0,1,23,-5302534996045,159,6,1,6840976906365,0,2,151,8667976254,31,-6363041995254,183,6,1,5878032655571] ++ ([0,2,151,5786333481018,55,-6363041995254,191,7,1,5876587992862,0,3,183,10112638963,159,6750722394521,63,-7423548994463,223,7,1,2027785238130,0,2,159,33692341677645,95,-7423548994463,255,8,1,1063396324627,0,3,223,7715111308024,191,38505533345880,127,-8484055993672,479,8,1,964388913503,0,1,223,8507170597016] ++ [511,9,1,0,0,2,479,8679500221527,255,9570566921643])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511],26,511,-27293735596078,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2823725221963,0,21122961405141,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,2822280559254,0,21121516742432,[(0, 1444662709)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩] [⟨2,2822280559254,0,21121516742432,[(0, 1444662709)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩])) (HAppend.hAppend [⟨3,2820835896545,0,21118627417014,[(2, 2889325418),(1, 2889325418)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2820835896545,0,21118627417014,[(1, 2889325418)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2901325191132,0,21360095300775,[(5, -241467883761),(3, -241467883761)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2820835896545,0,21995813248016,[(1, 2889325418)],[9,11,13,15,31,47,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2819391233836,0,21991479259889,[(9, 4333988127),(3, 4333988127)],[11,15,31,47,63,95,127,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2819391233836,0,21991479259889,[(9, 4333988127),(5, 4333988127)],[13,15,31,47,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2899880528423,0,22313436438237,[(13, -321957178348),(11, -321957178348),(7, 5778650836)],[15,31,47,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5781914569865,0,36723606645447,[(7, -11522357514932)],[23,31,55,63,95,127,151,159,183,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,5780469907156,0,36716383331902,[(23, 7223313545),(15, -14402946893665)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,1936936277629,0,17502539646763,[(7, 3857555654012)],[39,47,55,63,127,183,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1935491614920,0,17495316333218,[(39, 7223313545),(15, 4821944567515)],[47,63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,4817525656362,0,34787520581870,[(39, -14402946893665),(23, 4821944567515)],[55,63,127,183,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,4816080993653,0,34778852605616,[(55, 8667976254),(47, -17283536272398),(31, 5786333481018)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,967278238921,0,7837233322492,[(31, 28879150009410)],[95,127,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,2889325418,0,1086510927971,[(95, 6750722394521),(63, 33692341677645)],[127,255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨18,6842421569074,0,50887680472442,[(23, -5302534996045)],[151,159,183,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,6840976906365,0,50879012496188,[(151, 8667976254),(31, -6363041995254)],[159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,5878032655571,0,48086212906486,[(151, 5786333481018),(55, -6363041995254)],[183,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,5876587992862,0,48076100267523,[(183, 10112638963),(159, 6750722394521),(63, -7423548994463)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2027785238130,0,17186670818543,[(159, 33692341677645),(95, -7423548994463)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,1063396324627,0,9570566921643,[(223, 7715111308024),(191, 38505533345880),(127, -8484055993672)],[255,511]⟩] (List.replicate 223 (default : Site)))) (HAppend.hAppend [⟨24,964388913503,0,8679500221527,[(223, 8507170597016)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(479, 8679500221527),(255, 9570566921643)],[511]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479]⟩
def initial : Sparse.Cells := [(25, 140, 197093285312886),(24, 25, -188595049934462),(23, 115, -931914366279772),(22, 25, -401274314859862),(21, 51, -2189419085035302),(20, 9, -370809167048019),(19, 14, -656006726769204),(18, 3, -133067286008067),(17, 39, -167002765971880),(16, 11, -135301332638595),(15, 28, -1049344946647076),(14, 6, -216922629511482),(13, 11, -253033111545833),(12, 3, -71019941513100),(11, 11, -452971982742105),(10, 3, -117159681019932),(9, 8, -220610396513488),(8, 2, -54570135239648),(7, 3, -81855202859472),(6, 1, -27289401607951),(5, 3, -82592608475136),(4, 1, -27289401607951),(3, 2, -54578803215902),(2, 1, -27292290933369),(1, 1, -27292290933369),(0, 1, -27293735596078)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,14,[]⟩,⟨7,10,[]⟩,⟨9,11,[]⟩,⟨11,9,[]⟩,⟨13,9,[]⟩,⟨15,8,[]⟩,⟨23,3,[]⟩,⟨31,6,[]⟩,⟨39,5,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩]
def batchB012 : List Choice := [⟨95,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R01793

namespace NOTTKernel.R01793
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01793

namespace NOTTKernel.R01793
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01793

namespace NOTTKernel.R01793
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01793

namespace NOTTKernel.R01793
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01793

namespace NOTTKernel.R01793
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01793

namespace NOTTKernel.R01793
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R01793

namespace NOTTKernel.R01793
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,223],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01793
