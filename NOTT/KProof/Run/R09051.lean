import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,31,71],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053541614448,[],[[36574481474600000,4,4,5],[43782081503110000,7,5,6],[8837879529050000000,1,7],[33079354411530000000,1,8],[1076221777429000000000,5,6,8],[59490682720000000,1,0],[59490682720000000,1,1],[59490682720000000,1,2],[59490682720000000,1,3],[59490682720000000,1,4],[59490682720000000,1,5],[59490682720000000,1,6]]⟩
def wire : List Int := (([9,7,-41164837257425,33,0,0,0,4233366871960,0,0,1,1,0,4227417803688,0,1,0,5949068272,2,1,0,4227417803688,0,1,0,5949068272,3,2,1,4221468735416,0,2,2,11898136544,1,11898136544,5,2,1,6412520371119,0,1,1,-4370205134862,7,3,1,6406571302847] ++ ([0,2,5,17847204816,3,-6555307702293,11,3,1,4215519667144,0,1,3,17847204816,15,4,1,6427248457089,0,2,11,-8846915159780,7,-82708616968,21,3,1,6014200265588,0,1,5,1194960316593,23,4,1,6008251197316,0,2,21,23796273088,7,1593280422124,31,5,1,6028928351558,0,2] ++ [23,-103385771210,15,1991600527655,47,5,1,1294006194979,0,1,15,25666211310550,63,6,1,895686089448,0,2,47,2389920633186,31,30799453572660,69,3,1,8632335898300,0,1,5,-6659446581543,71,4,1,8626386830028,0,2,69,23796273088,7,-8879262108724,79,5,1,8647063984270,0,2,71,-103385771210])) ++ (([15,-11099077635905,85,4,1,8234015792769,0,2,69,1593280422124,21,-8879262108724,87,5,1,8228066724497,0,3,85,29745341360,71,1991600527655,23,-11099077635905,95,6,1,8248743878739,0,3,87,-124062925452,79,2389920633186,31,-13318893163086,111,6,1,3513821722160,0,2,79,30799453572660,47,-13318893163086,127,7] ++ [1,3115501616629,0,3,111,2788240738717,95,35932695834770,63,-15538708690267,159,6,1,5145140398653,0,1,31,5302727717430,191,7,1,11898136543,0,2,159,35932695834770,63,6186515670335,223,7,1,7364955925834,0,2,159,-15538708690267,95,6186515670335,255,8,1,2231713663724,0,3,223,41065938096880,191,-17758524217448]) ++ ([127,7070303623240,327,5,1,6394673166304,0,1,71,11158568318620,335,6,1,6415350320546,0,2,327,-124062925452,79,13390281982344,343,6,1,5996353060773,0,2,327,2389920633186,87,13390281982344,351,7,1,6017030215015,0,3,343,-144740079694,335,2788240738717,95,15621995646068,367,7,1,1282108058436,0,2] ++ [335,35932695834770,111,15621995646068,383,8,1,883787952905,0,3,367,3186560844248,351,41065938096880,127,17853709309792,479,8,1,5133242262110,0,2,351,7070303623240,223,17853709309792,511,9,1,0,0,3,479,46199180358990,383,7954091576145,255,20085422973516])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,327,335,343,351,367,383,479,511],33,511,-41164837257425,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4233366871960,0,27758325619991,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,327,335,343,351,367,383,479,511]⟩] (HAppend.hAppend [⟨1,4227417803688,0,27752376551719,[(0, 5949068272)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,327,335,343,351,367,383,479,511]⟩] [⟨2,4227417803688,0,27752376551719,[(0, 5949068272)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,327,335,343,351,367,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4221468735416,0,27740478415175,[(2, 11898136544),(1, 11898136544)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,327,335,343,351,367,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6412520371119,0,36504684957987,[(1, -4370205134862)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,327,335,343,351,367,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6406571302847,0,36486837753171,[(5, 17847204816),(3, -6555307702293)],[7,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,327,335,343,351,367,383,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,4215519667144,0,27722631210359,[(3, 17847204816)],[11,15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6427248457089,0,36569546370139,[(11, -8846915159780),(7, -82708616968)],[15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,6014200265588,0,39233278500941,[(5, 1194960316593)],[21,23,31,63,85,87,95,127,159,191,223,255,343,351,383,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6008251197316,0,39209482227853,[(21, 23796273088),(7, 1593280422124)],[23,31,63,87,95,127,159,191,223,255,343,351,383,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,6028928351558,0,39312867999063,[(23, -103385771210),(15, 1991600527655)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,1294006194979,0,10903335059589,[(15, 25666211310550)],[47,63,111,127,191,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,895686089448,0,8513414426403,[(47, 2389920633186),(31, 30799453572660)],[63,127,191,255,383,511]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,8632335898300,0,57482512140999,[(5, -6659446581543)],[69,71,79,85,87,95,111,127,223,255,327,335,343,351,367,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,8626386830028,0,57458715867911,[(69, 23796273088),(7, -8879262108724)],[71,79,87,95,111,127,223,255,327,335,343,351,367,383,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,8647063984270,0,57562101639121,[(71, -103385771210),(15, -11099077635905)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨16,8234015792769,0,61646179136615,[(69, 1593280422124),(21, -8879262108724)],[85,87,95,127,223,255,343,351,383,479,511]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,8228066724497,0,61616433795255,[(85, 29745341360),(71, 1991600527655),(23, -11099077635905)],[87,95,127,223,255,343,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,8248743878739,0,61740496720707,[(87, -124062925452),(79, 2389920633186),(31, -13318893163086)],[95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,3513821722160,0,26762648066461,[(79, 30799453572660),(47, -13318893163086)],[111,127,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,3115501616629,0,25807800885937,[(111, 2788240738717),(95, 35932695834770),(63, -15538708690267)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,5145140398653,0,38259594590838,[(31, 5302727717430)],[159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,11898136543,0,2326898756068,[(159, 35932695834770),(63, 6186515670335)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,7364955925834,0,61151361070396,[(159, -15538708690267),(95, 6186515670335)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,2231713663724,0,20085422973516,[(223, 41065938096880),(191, -17758524217448),(127, 7070303623240)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 71 (default : Site)) [⟨25,6394673166304,0,46949285329711,[(71, 11158568318620)],[327,335,343,351,367,383,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,6415350320546,0,47073348255163,[(327, -124062925452),(79, 13390281982344)],[335,351,367,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,5996353060773,0,48875289593331,[(327, 2389920633186),(87, 13390281982344)],[343,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,6017030215015,0,49020029673025,[(343, -144740079694),(335, 2788240738717),(95, 15621995646068)],[351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,1282108058436,0,11140652420393,[(335, 35932695834770),(111, 15621995646068)],[367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,883787952905,0,7954091576145,[(367, 3186560844248),(351, 41065938096880),(127, 17853709309792)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨31,5133242262110,0,46199180358990,[(351, 7070303623240),(223, 17853709309792)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,0,0,0,[(479, 46199180358990),(383, 7954091576145),(255, 20085422973516)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,327,335,343,351,367,383,479]⟩
def initial : Sparse.Cells := [(32, 346, 2011590153537975),(31, 92, -3091018357106586),(30, 138, -596964668485752),(29, 27, -304906010574834),(28, 55, -2240846439378618),(27, 14, -571965376991451),(26, 13, -571811198520940),(25, 4, -175084098313165),(24, 116, -1978325116332633),(23, 37, -1899625861468472),(22, 23, -189946232345109),(21, 9, -364293411581713),(20, 56, -1395683678003748),(19, 14, -418927796950856),(18, 28, -1568706510443736),(17, 10, -540343781034470),(16, 2, -103808654599580),(15, 9, -516743386347063),(14, 4, -219718371587645),(13, 1, -52188539905558),(12, 14, -235658302661016),(11, 5, -112785026942303),(10, 9, -412017961038583),(9, 4, -180446337096965),(8, 1, -44334133007422),(7, 5, -241116083495053),(6, 2, -82258285695586),(5, 3, -140915841629003),(4, 1, -45529093324015),(3, 2, -82293980105218),(2, 1, -41158888189153),(1, 1, -41158888189153),(0, 1, -41164837257425)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,25,[]⟩,⟨5,17,[]⟩,⟨7,15,[]⟩,⟨11,17,[]⟩,⟨15,16,[]⟩]
def batchB005 : List Choice := [⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,15,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨327,0,[]⟩,⟨335,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R09051

namespace NOTTKernel.R09051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09051

namespace NOTTKernel.R09051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09051

namespace NOTTKernel.R09051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09051

namespace NOTTKernel.R09051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09051

namespace NOTTKernel.R09051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09051

namespace NOTTKernel.R09051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R09051

namespace NOTTKernel.R09051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,31,71],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09051
