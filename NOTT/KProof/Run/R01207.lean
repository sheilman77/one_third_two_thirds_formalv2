import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01207
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003127981239,[],[[227047208914600000,0,6,7],[500219981865800000,0,7,8],[115839752786600000,4,1,2],[2125426644050000,7,6,7],[19799037205900000,4,7,8],[57919876393300000000,26,8,20,177],[3475534710000000,1,0],[3475534710000000,1,1],[3475534710000000,1,2],[3475534710000000,1,3],[3475534710000000,1,4],[3475534710000000,1,5],[3475534710000000,1,6],[3475534710000000,1,7],[3475534710000000,1,8]]⟩
def wire : List Int := (([9,4,-12100294865005,29,0,0,0,1245856849129,0,0,1,1,1,1329840635687,0,1,0,-83983786558,2,1,1,2780427764,0,1,0,1243076421365,3,2,1,86764214322,0,2,2,-167967573116,1,2486152842730,5,2,1,2403559270054,0,1,1,-2147437268734,7,3,1,1160482848689] ++ ([0,2,5,3729229264095,3,-3221155903101,9,2,1,1329493082216,0,1,1,695106942,11,3,1,86416660851,0,2,9,3729229264095,3,1042660413,13,3,1,2403211716583,0,2,9,-3221155903101,5,1042660413,15,4,1,1160135295218,0,3,13,4972305685460,11,-4294874537468,7,1390213884,23,4] ++ [1,1160135295218,0,1,7,1390213884,31,5,1,1227028920071,0,2,23,-334468124265,15,-334468124265,39,4,1,1174548994304,0,1,7,-56264582460,47,5,1,1174201440833,0,2,39,1737767355,15,-70330728075,55,5,1,1174201440833,0,2,39,1737767355,23,-70330728075,63,6,1,1241095065686])) ++ ([0,3,55,-401361749118,47,-401361749118,31,-84396873690,95,6,1,961311222958,0,1,31,1594306182678,127,7,1,975377368573,0,2,95,-98463019305,63,1860023879791,159,6,1,1226819959861,0,1,31,2271725850406,191,7,1,1240886105476,0,2,159,-98463019305,63,2271934810616,223,7,1,961102262748] ++ ([0,2,159,1860023879791,95,1462721470,255,8,1,975168408363,0,3,223,-112529164920,191,2125741576904,127,1671681680,295,5,1,199380585941,0,1,39,9878041860473,303,6,1,199033032470,0,2,295,2085320826,47,10853210268836,311,6,1,199033032470,0,2,295,2085320826,55,10853210268836,319,7] ++ [1,265926657323,0,3,311,-468255373971,303,-468255373971,63,11828378677199,383,8,1,208960210,0,2,319,2125741576904,127,12803547085562,447,8,1,265717697113,0,2,319,2272143770826,191,7801347266904,511,9,1,0,0,3,447,2391459274017,383,1880641890,255,8776515675267])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,295,303,311,319,383,447,511],29,511,-12100294865005,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1245856849129,0,6706564261424,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,295,303,311,319,383,447,511]⟩] (HAppend.hAppend [⟨1,1329840635687,0,8117608255905,[(0, -83983786558)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,295,303,311,319,383,447,511]⟩] [⟨2,2780427764,0,5463487840059,[(0, 1243076421365)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,295,303,311,319,383,447,511]⟩])) (HAppend.hAppend [⟨3,86764214322,0,5631455413175,[(2, -167967573116),(1, 2486152842730)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,295,303,311,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2403559270054,0,13655906768209,[(1, -2147437268734)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,295,303,311,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1160482848689,0,9926677504114,[(5, 3729229264095),(3, -3221155903101)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,295,303,311,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1329493082216,0,9359642016857,[(1, 695106942)],[9,11,13,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,86416660851,0,5630412752762,[(9, 3729229264095),(3, 1042660413)],[11,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2403211716583,0,14897592975690,[(9, -3221155903101),(5, 1042660413)],[13,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1160135295218,0,9925287290230,[(13, 4972305685460),(11, -4294874537468),(7, 1390213884)],[15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1160135295218,0,9925287290230,[(7, 1390213884)],[23,31,55,63,95,127,159,191,223,255,311,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1227028920071,0,10259755414495,[(23, -334468124265),(15, -334468124265)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,1174548994304,0,10238587254975,[(7, -56264582460)],[39,47,55,63,127,191,255,295,303,311,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1174201440833,0,10236849487620,[(39, 1737767355),(15, -70330728075)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,1174201440833,0,10236849487620,[(39, 1737767355),(23, -70330728075)],[55,63,127,191,255,311,319,383,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1241095065686,0,10638211236738,[(55, -401361749118),(47, -401361749118),(31, -84396873690)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,961311222958,0,8665449231817,[(31, 1594306182678)],[95,127,223,255,383,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,975377368573,0,8778187356947,[(95, -98463019305),(63, 1860023879791)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1226819959861,0,10094343521616,[(31, 2271725850406)],[159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,1240886105476,0,10192806540921,[(159, -98463019305),(63, 2271934810616)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,961102262748,0,8663986510347,[(159, 1860023879791),(95, 1462721470)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,975168408363,0,8776515675267,[(223, -112529164920),(191, 2125741576904),(127, 1671681680)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) (HAppend.hAppend [⟨22,199380585941,0,1661452165649,[(39, 9878041860473)],[295,303,311,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,199033032470,0,1659366844823,[(295, 2085320826),(47, 10853210268836)],[303,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,199033032470,0,1659366844823,[(295, 2085320826),(55, 10853210268836)],[311,319,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,265926657323,0,2127622218794,[(311, -468255373971),(303, -468255373971),(63, 11828378677199)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,208960210,0,1880641890,[(319, 2125741576904),(127, 12803547085562)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,265717697113,0,2391459274017,[(319, 2272143770826),(191, 7801347266904)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 2391459274017),(383, 1880641890),(255, 8776515675267)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,295,303,311,319,383,447]⟩
def initial : Sparse.Cells := [(28, 280, 101881168487979),(27, 90, -84736646872386),(26, 90, 83897511757146),(25, 51, -88505099797077),(24, 9, -19083883442334),(23, 14, -27020491472908),(22, 3, -8302778453954),(21, 100, -990331856355111),(20, 22, -219113363810157),(19, 39, -416363422796691),(18, 11, -116069050039510),(17, 39, -435348545204799),(16, 11, -123520666384518),(15, 28, -362825454242074),(14, 6, -75906622563874),(13, 11, -138109281938628),(12, 3, -37936904035373),(11, 11, -141058034393976),(10, 3, -37763939646341),(9, 8, -99614945380720),(8, 2, -29735412707606),(7, 3, -29175580785289),(6, 1, -12183583544621),(5, 3, -37768110287993),(4, 1, -14331715920297),(3, 2, -20723311825589),(2, 1, -10857218443640),(1, 1, -12184278651563),(0, 1, -12100294865005)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,32,[]⟩]
def batchB001 : List Choice := [⟨2,83,[]⟩]
def batchB002 : List Choice := [⟨3,52,[]⟩,⟨5,12,[]⟩,⟨7,15,[]⟩,⟨9,11,[]⟩]
def batchB006 : List Choice := [⟨11,15,[]⟩,⟨13,9,[]⟩,⟨15,10,[]⟩,⟨23,10,[]⟩,⟨31,8,[]⟩,⟨39,6,[]⟩,⟨47,3,[]⟩,⟨55,5,[]⟩,⟨63,4,[]⟩,⟨95,4,[]⟩,⟨127,2,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,2,[]⟩,⟨255,1,[]⟩]
def batchB021 : List Choice := [⟨295,3,[]⟩,⟨303,1,[]⟩,⟨311,1,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB006 batchB021)))⟩
end NOTTKernel.R01207

namespace NOTTKernel.R01207
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01207

namespace NOTTKernel.R01207
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01207

namespace NOTTKernel.R01207
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01207

namespace NOTTKernel.R01207
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01207

namespace NOTTKernel.R01207
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01207

namespace NOTTKernel.R01207
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01207

namespace NOTTKernel.R01207
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01207

namespace NOTTKernel.R01207
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB021 : batchB021.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01207

namespace NOTTKernel.R01207
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB006 passB021)))
end NOTTKernel.R01207

namespace NOTTKernel.R01207
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01207
