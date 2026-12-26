import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,11,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008169895097,[],[[135481712729400000,4,4,5],[148559826651000000,4,5,6],[1984683409767000000000,5,6,7],[2891588906138000,12,3,6],[114165614514600000000,25,7,20,173],[10212368870000000,1,0],[10212368870000000,1,1],[10212368870000000,1,2],[10212368870000000,1,3],[10212368870000000,1,4],[10212368870000000,1,5],[10212368870000000,1,6],[10212368870000000,1,7]]⟩
def wire : List Int := (([8,1,-12172488899634,22,0,0,0,2291482185385,0,0,1,1,1,2290460948498,0,1,0,1021236887,2,1,1,2290460948498,0,1,0,1021236887,3,2,1,2289439711611,0,2,2,2042473774,1,2042473774,5,2,1,2388070398479,0,1,1,-195218899962,7,3,1,2593831402261] ++ [0,2,5,-617283011346,3,-913175071950,11,3,1,1489664532155,0,1,3,2399325538368,15,4,1,1794056222805,0,2,11,-1217566762600,7,3199100717824,21,3,1,933601347431,0,1,5,4363407153144,23,4,1,1139362351213,0,2,21,-823044015128,7,5817876204192,31,5,1,339587171757,0,2]) ++ ([23,3998875897280,15,7272345255240,39,4,1,2255246785490,0,1,7,1354338467084,47,5,1,1455471606034,0,2,39,3998875897280,15,1692923083855,55,5,1,800777734442,0,2,39,7272345255240,23,1692923083855,63,6,1,1002554986,0,3,55,4798651076736,47,8726814306288,31,2031507700626,75,4,1,1788312094581] ++ ([0,1,11,-1194590249704,79,5,1,2092703785231,0,2,75,-1521958453250,15,-1493237812130,95,6,1,638234734183,0,2,79,8726814306288,31,-1791885374556,111,6,1,1754119168460,0,2,79,2031507700626,47,-1791885374556,127,7,1,299650117412,0,3,111,10181283357336,95,2370092317397,63,-2090532936982,223,7] ++ [1,338584616771,0,1,95,2097550821884,255,8,1,0,0,2,223,2708676934168,127,2397200939296])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,223,255],22,255,-12172488899634,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2291482185385,0,9683217075161,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] [⟨1,2290460948498,0,9682195838274,[(0, 1021236887)],[1,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,2290460948498,0,10794322207722,[(0, 1021236887)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,2289439711611,0,10792279733948,[(2, 2042473774),(1, 2042473774)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2388070398479,0,9877414738236,[(1, -195218899962)],[5,7,15,21,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2593831402261,0,12154927804412,[(5, -617283011346),(3, -913175071950)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1489664532155,0,8392954195580,[(3, 2399325538368)],[11,15,31,47,63,75,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1794056222805,0,9610520958180,[(11, -1217566762600),(7, 3199100717824)],[15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,933601347431,0,5514007585092,[(5, 4363407153144)],[21,23,31,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1139362351213,0,6337051600220,[(21, -823044015128),(7, 5817876204192)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,339587171757,0,2338175702940,[(23, 3998875897280),(15, 7272345255240)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,2255246785490,0,12377664334290,[(7, 1354338467084)],[39,47,55,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1455471606034,0,9033482308602,[(39, 3998875897280),(15, 1692923083855)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,800777734442,0,5105319079050,[(39, 7272345255240),(23, 1692923083855)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,1002554986,0,306668002314,[(55, 4798651076736),(47, 8726814306288),(31, 2031507700626)],[63,127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨15,1788312094581,0,11972149109731,[(11, -1194590249704)],[75,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,2092703785231,0,13494107562981,[(75, -1521958453250),(15, -1493237812130)],[79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,638234734183,0,4767293256693,[(79, 8726814306288),(31, -1791885374556)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,1754119168460,0,12578484296632,[(79, 2031507700626),(47, -1791885374556)],[111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,299650117412,0,2397200939296,[(111, 10181283357336),(95, 2370092317397),(63, -2090532936982)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨20,338584616771,0,2708676934168,[(95, 2097550821884)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 2708676934168),(127, 2397200939296)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(21, 71, 50410125205279),(20, 16, -35136977424988),(19, 55, -89637779977701),(18, 15, -150233327981046),(17, 16, -68697790575132),(16, 7, -83966686536607),(15, 2, -21929379800618),(14, 24, -11174598372347),(13, 7, -37019291501527),(12, 8, -66152112352373),(11, 3, -35086154694649),(10, 9, -29691835811537),(9, 4, -30521864908018),(8, 1, -8003279409565),(7, 5, -51527200768839),(6, 2, -19540199301210),(5, 3, -39149170095901),(4, 1, -12366686562709),(3, 2, -24338850377946),(2, 1, -12171467662747),(1, 1, -12171467662747),(0, 1, -12172488899634)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,3,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,2,[]⟩,⟨21,7,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06927

namespace NOTTKernel.R06927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06927

namespace NOTTKernel.R06927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06927

namespace NOTTKernel.R06927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06927

namespace NOTTKernel.R06927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06927

namespace NOTTKernel.R06927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06927

namespace NOTTKernel.R06927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,11,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06927
