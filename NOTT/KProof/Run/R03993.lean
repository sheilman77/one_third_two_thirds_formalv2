import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,13,191],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10080918582121,[],[[50000000000000000,7,6,7],[26874871770070000000,1,8],[2321503776562000000000,5,7,8],[89909535690000000,1,0],[89909535690000000,1,1],[89909535690000000,1,2],[89909535690000000,1,3],[89909535690000000,1,4],[89909535690000000,1,5],[89909535690000000,1,6],[89909535690000000,1,7]]⟩
def wire : List Int := (([9,2,-26598113067189,30,0,0,0,2759414805559,0,0,1,1,0,2750423851990,0,1,0,8990953569,2,1,1,2750423851990,0,1,0,8990953569,3,2,1,2741432898421,0,2,2,17981907138,1,17981907138,5,2,1,2741432898421,0,1,1,17981907138,7,3,1,2732441944852] ++ ([0,2,5,26972860707,3,26972860707,9,2,1,2741432898421,0,1,1,17981907138,11,3,1,2732441944852,0,2,9,26972860707,3,26972860707,13,3,1,6296695721414,0,2,9,-10665788468979,5,-10665788468979,15,4,1,6287704767845,0,3,13,35963814276,11,-14221051291972,7,-14221051291972,23,4] ++ [1,2723450991283,0,1,7,35963814276,31,5,1,6278713814276,0,2,23,-17776314114965,15,44954767845,34,2,1,2741432898421,0,1,2,17981907138,35,3,1,2732441944852,0,2,34,26972860707,3,26972860707,39,4,1,2723450991283,0,2,35,35963814276,7,35963814276,43,4,1,2723450991283])) ++ (([0,2,35,35963814276,11,35963814276,47,5,1,6278713814276,0,3,43,-17776314114965,39,-17776314114965,15,44954767845,55,5,1,2714460037714,0,2,39,44954767845,23,44954767845,63,6,1,6269722860707,0,3,55,-21331576937958,47,53945721414,31,53945721414,95,6,1,26972860707,0,1,31,37510445721414] ++ [127,7,1,17981907138,0,2,95,62936674983,63,43762186674983,141,4,1,6644697214721,0,1,13,-1392005973228,143,5,1,6635706261152,0,2,141,44954767845,15,-1740007466535,159,6,1,6626715307583,0,2,143,53945721414,31,-2088008959842,175,6,1,6626715307583,0,2,143,53945721414,47,-2088008959842]) ++ ([191,7,1,6617724354014,0,3,175,62936674983,159,62936674983,63,-2436010453149,223,7,1,374974354014,0,2,159,43762186674983,95,-2436010453149,255,8,1,365983400445,0,3,223,71927628552,191,50013927628552,127,-2784011946456,447,8,1,6251740953569,0,1,191,2927867203560,511,9,1,0,0,2] ++ [447,56265668582121,255,3293850604005])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,447,511],30,511,-26598113067189,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2759414805559,0,20396816474671,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,2750423851990,0,20387825521102,[(0, 8990953569)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,447,511]⟩] [⟨2,2750423851990,0,20387825521102,[(0, 8990953569)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩])) (HAppend.hAppend [⟨3,2741432898421,0,20369843613964,[(2, 17981907138),(1, 17981907138)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2741432898421,0,20369843613964,[(1, 17981907138)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2732441944852,0,20342870753257,[(5, 26972860707),(3, 26972860707)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2741432898421,0,23934097390526,[(1, 17981907138)],[9,11,13,15,31,43,47,63,95,127,141,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2732441944852,0,23907124529819,[(9, 26972860707),(3, 26972860707)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6296695721414,0,38164139636067,[(9, -10665788468979),(5, -10665788468979)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6287704767845,0,38128175821791,[(13, 35963814276),(11, -14221051291972),(7, -14221051291972)],[15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2723450991283,0,20306906938981,[(7, 35963814276)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6278713814276,0,38083221053946,[(23, -17776314114965),(15, 44954767845)],[31,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨12,2741432898421,0,23048339837402,[(2, 17981907138)],[34,35,39,43,47,55,63,127,175,191,255,447,511]⟩] [⟨13,2732441944852,0,23021366976695,[(34, 26972860707),(3, 26972860707)],[35,39,43,47,55,63,127,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2723450991283,0,22985403162419,[(35, 35963814276),(7, 35963814276)],[39,47,55,63,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,2723450991283,0,26549656938981,[(35, 35963814276),(11, 35963814276)],[43,47,63,127,175,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,6278713814276,0,44325971053946,[(43, -17776314114965),(39, -17776314114965),(15, 44954767845)],[47,63,127,175,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2714460037714,0,22940448394574,[(39, 44954767845),(23, 44954767845)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,6269722860707,0,44272025332532,[(55, -21331576937958),(47, 53945721414),(31, 53945721414)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,26972860707,0,572775332532,[(31, 37510445721414)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,17981907138,0,509838657549,[(95, 62936674983),(63, 43762186674983)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨21,6644697214721,0,47226865396799,[(13, -1392005973228)],[141,143,159,175,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,6635706261152,0,47181910628954,[(141, 44954767845),(15, -1740007466535)],[143,159,175,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,6626715307583,0,47127964907540,[(143, 53945721414),(31, -2088008959842)],[159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,6626715307583,0,53370714907540,[(143, 53945721414),(47, -2088008959842)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,6617724354014,0,53307778232557,[(175, 62936674983),(159, 62936674983),(63, -2436010453149)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,374974354014,0,3365778232557,[(159, 43762186674983),(95, -2436010453149)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,365983400445,0,3293850604005,[(223, 71927628552),(191, 50013927628552),(127, -2784011946456)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨28,6251740953569,0,56265668582121,[(191, 2927867203560)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 56265668582121),(255, 3293850604005)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,447]⟩
def initial : Sparse.Cells := [(29, 265, 2303770995072012),(28, 91, -3743157674559291),(27, 174, 353622823561422),(26, 32, -30659506952352),(25, 91, -4009593590083251),(24, 30, -1301349798189180),(23, 21, -883997058732426),(22, 10, -410081261042820),(21, 2, -77257869297378),(20, 51, -17708568445615),(19, 11, -38872253409930),(18, 40, -1730016085459818),(17, 9, -238169238872886),(16, 20, -850047815163660),(15, 6, -159049221188994),(14, 6, -159049221188994),(13, 3, -79632502037325),(12, 1, -26571140206482),(11, 11, -451487156345484),(10, 3, -79524610594497),(9, 8, -318993241548852),(8, 2, -74473857350922),(7, 3, -79632502037325),(6, 1, -26571140206482),(5, 3, -79632502037325),(4, 1, -26571140206482),(3, 2, -53142280412964),(2, 1, -26589122113620),(1, 1, -26589122113620),(0, 1, -26598113067189)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,8,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,0,[]⟩,⟨34,4,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,5,[]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03993

namespace NOTTKernel.R03993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03993

namespace NOTTKernel.R03993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03993

namespace NOTTKernel.R03993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03993

namespace NOTTKernel.R03993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03993

namespace NOTTKernel.R03993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03993

namespace NOTTKernel.R03993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,13,191],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03993
