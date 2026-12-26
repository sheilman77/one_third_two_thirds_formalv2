import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,7,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨166320000000000,1667168102197382400,[1,1,1,2,1,3,2,5,1,4,9,2,7,16,3,8,7,24,15,55,55],[[37004721790234968000000,4,5,6],[4198422589965727200000000,1,7],[380052594808896240000000000,5,6,7],[1240128247415904000000,19],[456550093644377040000,28,4,6,5],[4960127746728000000000,1,0],[4960127746728000000000,1,1],[4960127746728000000000,1,2],[4960127746728000000000,1,3],[4960127746728000000000,1,4],[4960127746728000000000,1,5],[4960127746728000000000,1,6],[1,33,5,0,74407694844954240000000000],[1,34,5,1,74407694844954240000000000],[1,33,21,0,74407694844954240000000000],[1,34,21,1,74407694844954240000000000],[1,33,23,0,74407694844954240000000000],[1,34,23,1,18601923711238560000000000],[1,33,31,0,74407694844954240000000000],[1,34,31,1,8267521649439360000000000],[1,33,63,0,74407694844954240000000000],[1,34,63,1,4650480927809640000000000],[1,33,87,0,74407694844954240000000000],[1,34,87,1,10629670692136320000000000],[1,33,95,0,148815389689908480000000000],[1,34,95,1,6200641237079520000000000],[1,33,127,0,223223084534862720000000000],[1,34,127,1,4058601536997504000000000],[1,33,255,0,223223084534862720000000000],[1,34,255,1,4058601536997504000000000]]⟩
def wire : List Int := (([8,7,-19576633694836,21,0,0,0,2768868421365,0,0,1,1,0,2765886141575,0,1,0,2982279790,2,1,0,2542197785259,0,1,0,226670636106,3,2,1,2539215505469,0,2,2,5964559580,1,453341272212,5,2,1,2762903861785,-447376712632,1,1,5964559580,7,3,1,4983275266758] ++ [0,2,5,-6661114214919,3,-7332179283867,11,3,1,2698206755401,0,1,3,-476973749796,15,4,1,5142266516690,0,2,11,-9776239045156,7,-635964999728,21,3,1,14911398948,-447376712632,1,5,8243977388511,23,4,1,2235282803921,-111844178158,2,21,-8881485619892,7,10991969851348,31,5,1,2394274053853,-49708523626,2]) ++ ([23,-794956249660,15,13739962314185,43,4,1,308339823341,0,1,11,9559467728240,47,5,1,2752399584630,0,2,43,-12220298806445,15,11949334660300,63,6,1,4407121793,-27961044540,2,47,16487954777022,31,14339201592360,71,4,1,5218103740129,0,1,7,-939313893484,79,5,1,5377094990061,0,2,71,-794956249660] ++ ([15,-1174142366855,87,5,1,2470111277292,-63910958948,2,71,13739962314185,23,-1174142366855,95,6,1,2629102527224,-37281392720,3,87,-953947499592,79,16487954777022,31,-1408970840226,111,6,1,2987228058001,0,2,79,14339201592360,47,-1408970840226,127,7,1,239235595164,-24402366144,3,111,19235947239859,95,16729068524420,63,-1643799313597,255,8] ++ [1,0,-24402366144,1,127,1913884761312])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,255],21,255,-19576633694836,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2768868421365,0,13185769398404,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,255]⟩] [⟨1,2765886141575,0,13182787118614,[(0, 2982279790)],[1,3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,2542197785259,0,13626199956316,[(0, 226670636106)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,255]⟩] [⟨3,2539215505469,0,13620235396736,[(2, 5964559580),(1, 453341272212)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2762903861785,-447376712632,13176822559034,[(1, 5964559580)],[5,7,15,21,23,31,47,63,71,79,87,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4983275266758,0,24806300641763,[(5, -6661114214919),(3, -7332179283867)],[7,15,23,31,47,63,71,79,87,95,111,127,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2698206755401,0,14097209146532,[(3, -476973749796)],[11,15,31,43,47,63,79,95,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5142266516690,0,28349249354260,[(11, -9776239045156),(7, -635964999728)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,14911398948,-447376712632,4932845170523,[(5, 8243977388511)],[21,23,31,63,87,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2235282803921,-111844178158,13814330790415,[(21, -8881485619892),(7, 10991969851348)],[23,31,63,87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2394274053853,-49708523626,14609287040075,[(23, -794956249660),(15, 13739962314185)],[31,63,95,127,255]⟩] (List.replicate 11 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,308339823341,0,4537741418292,[(11, 9559467728240)],[43,47,63,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,2752399584630,0,16758040224737,[(43, -12220298806445),(15, 11949334660300)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4407121793,-27961044540,270085447715,[(47, 16487954777022),(31, 14339201592360)],[63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,5218103740129,0,31428968100325,[(7, -939313893484)],[71,79,87,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5377094990061,0,35130908062754,[(71, -794956249660),(15, -1174142366855)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2470111277292,-63910958948,17689005786140,[(71, 13739962314185),(23, -1174142366855)],[87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,2629102527224,-37281392720,18642953285732,[(87, -953947499592),(79, 16487954777022),(31, -1408970840226)],[95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,2987228058001,0,21149832001171,[(79, 14339201592360),(47, -1408970840226)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,239235595164,-24402366144,1913884761312,[(111, 19235947239859),(95, 16729068524420),(63, -1643799313597)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,-24402366144,0,[(127, 1913884761312)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127]⟩
def initial : Sparse.Cells := [(20, 55, 122884741758133),(19, 55, 17621079885973),(18, 15, -251045613705348),(17, 24, -372558284373389),(16, 7, -112686223010962),(15, 8, -230667088054985),(14, 3, -82175409960555),(13, 16, -22511086201703),(12, 7, -125229342507661),(11, 2, -20299320685096),(10, 9, -141750241464430),(9, 4, -67034130525538),(8, 1, -11771086179587),(7, 5, -140236097511175),(6, 2, -39418256141576),(5, 3, -79357468280103),(4, 1, -20015063568098),(3, 2, -38464308641984),(2, 1, -19349963058730),(1, 1, -19573651415046),(0, 1, -19576633694836)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨63,3,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08587

namespace NOTTKernel.R08587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08587

namespace NOTTKernel.R08587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08587

namespace NOTTKernel.R08587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08587

namespace NOTTKernel.R08587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08587

namespace NOTTKernel.R08587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08587

namespace NOTTKernel.R08587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,7,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08587
