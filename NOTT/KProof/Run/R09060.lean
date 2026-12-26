import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,31,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨151186515480000000000,1525609383479986255771320,[1,1,1,2,1,3,2,5,1,4,9,5,14,1,4,9,2,10,28,14,56,9,23,37,116,37,153],[[7445207708461416323430000000,7,5,6],[4627109830311252440956800000000,1,8],[283336924334863674595320000000000,5,6,8],[39901421517251611590000000000,9,0,1],[15271365199984728634800000000,1,0],[15271365199984728634800000000,1,1],[15271365199984728634800000000,1,2],[15271365199984728634800000000,1,3],[15271365199984728634800000000,1,4],[15271365199984728634800000000,1,5],[15271365199984728634800000000,1,6],[15271365199984728634800000000,1,7],[1,34,0,0,3990142151725161159000000000000],[1,34,2,1,22823613107867921829480000000000]]⟩
def wire : List Int := (([9,7,-30540030877219,27,0,0,0,3141338853423,26392182788,0,1,1,0,3131237843322,0,1,0,10101010101,2,1,0,3131237843322,-150963285551,1,0,10101010101,3,2,1,3121136833221,0,2,2,20202020202,1,20202020202,5,2,1,6219214465619,0,1,1,-6175953244594,7,3,1,6209113455518] ++ ([0,2,5,30303030303,3,-9263929866891,11,3,1,3111035823120,0,1,3,30303030303,15,4,1,6199012445417,0,2,11,-12351906489188,7,40404040404,21,3,1,6209113455518,0,1,5,30303030303,23,4,1,6199012445417,0,2,21,40404040404,7,40404040404,31,5,1,6188911435316,0,2] ++ [23,50505050505,15,50505050505,47,5,1,40404040403,0,1,15,30793042025070,63,6,1,30303030302,0,2,47,60606060606,31,36951650430084,69,3,1,7385454623325,0,1,5,-3498720473118,71,4,1,7375353613224,0,2,69,40404040404,7,-4664960630824,79,5,1,7365252603123,0,2,71,50505050505])) ++ ([15,-5831200788530,85,4,1,7375353613224,0,2,69,40404040404,21,-4664960630824,87,5,1,7365252603123,0,3,85,50505050505,71,50505050505,23,-5831200788530,95,6,1,7355151593022,0,3,87,60606060606,79,60606060606,31,-6997440946236,111,6,1,1206644198109,0,2,79,36951650430084,47,-6997440946236,127,7] ++ ([1,1196543188008,0,3,111,70707070707,95,43110258835098,63,-8163681103942,159,6,1,6178810425215,0,1,31,60606060606,191,7,1,20202020201,0,2,159,43110258835098,63,70707070707,223,7,1,7345050582921,0,2,159,-8163681103942,95,70707070707,255,8,1,1186442177907,0,3,223,49268867240112,191,-9329921261648] ++ [127,80808080808,479,8,1,6158608405014,0,1,223,9491537423256,511,9,1,0,0,2,479,55427475645126,255,10677979601163])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,479,511],27,511,-30540030877219,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3141338853423,26392182788,19981113067316,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,3131237843322,0,19971012057215,[(0, 10101010101)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,479,511]⟩] [⟨2,3131237843322,-150963285551,19971012057215,[(0, 10101010101)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend [⟨3,3121136833221,0,19950810037013,[(2, 20202020202),(1, 20202020202)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6219214465619,0,32343120566605,[(1, -6175953244594)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6209113455518,0,32312817536302,[(5, 30303030303),(3, -9263929866891)],[7,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,3111035823120,0,19920507006710,[(3, 30303030303)],[11,15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6199012445417,0,32272413495898,[(11, -12351906489188),(7, 40404040404)],[15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,6209113455518,0,38461324931215,[(5, 30303030303)],[21,23,31,63,85,87,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6199012445417,0,38420920890811,[(21, 40404040404),(7, 40404040404)],[23,31,63,87,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6188911435316,0,38370415840306,[(23, 50505050505),(15, 50505050505)],[31,63,95,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,40404040403,0,1479371470828,[(15, 30793042025070)],[47,63,111,127,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,30303030302,0,1418765410222,[(47, 60606060606),(31, 36951650430084)],[63,127,191,255,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,7385454623325,0,47872054273671,[(5, -3498720473118)],[69,71,79,85,87,95,111,127,223,255,479,511]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,7375353613224,0,47831650233267,[(69, 40404040404),(7, -4664960630824)],[71,79,87,95,111,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,7365252603123,0,47781145182762,[(71, 50505050505),(15, -5831200788530)],[79,95,111,127,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,7375353613224,0,53980157628180,[(69, 40404040404),(21, -4664960630824)],[85,87,95,127,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,7365252603123,0,53929652577675,[(85, 50505050505),(71, 50505050505),(23, -5831200788530)],[87,95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,7355151593022,0,53869046517069,[(87, 60606060606),(79, 60606060606),(31, -6997440946236)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,1206644198109,0,10829494752678,[(79, 36951650430084),(47, -6997440946236)],[111,127,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1196543188008,0,10758787681971,[(111, 70707070707),(95, 43110258835098),(63, -8163681103942)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,6178810425215,0,44458317174613,[(31, 60606060606)],[159,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,20202020201,0,1348058339515,[(159, 43110258835098),(63, 70707070707)],[191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,7345050582921,0,59946846841275,[(159, -8163681103942),(95, 70707070707)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,1186442177907,0,10677979601163,[(223, 49268867240112),(191, -9329921261648),(127, 80808080808)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨25,6158608405014,0,55427475645126,[(223, 9491537423256)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(479, 55427475645126),(255, 10677979601163)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(26, 153, 1509680902595105),(25, 37, -1318425422230184),(24, 116, -461355907779281),(23, 37, -1669612306890656),(22, 23, -33496888596411),(21, 9, -353501205428230),(20, 56, -371131863683702),(19, 14, -151321793420451),(18, 28, -1244617769506744),(17, 10, -427645349482486),(16, 2, -81504740256659),(15, 9, -401100306685964),(14, 4, -170381976945921),(13, 1, -40204603584830),(12, 14, -68977911673961),(11, 5, -47799135874063),(10, 9, -354046659973684),(9, 4, -152736859428816),(8, 1, -36675580081409),(7, 5, -201764345999413),(6, 2, -60958849633226),(5, 3, -116222895509023),(4, 1, -36705883111712),(3, 2, -61019455693832),(2, 1, -30680893152669),(1, 1, -30529929867118),(0, 1, -30513638694431)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,18,[]⟩,⟨5,11,[]⟩,⟨7,11,[]⟩,⟨11,15,[]⟩,⟨15,14,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨47,16,[]⟩]
def batchB009 : List Choice := [⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R09060

namespace NOTTKernel.R09060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09060

namespace NOTTKernel.R09060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09060

namespace NOTTKernel.R09060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09060

namespace NOTTKernel.R09060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09060

namespace NOTTKernel.R09060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09060

namespace NOTTKernel.R09060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R09060

namespace NOTTKernel.R09060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,31,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09060
