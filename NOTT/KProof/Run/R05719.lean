import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,23,191],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010508644620,[],[[53265588303800000,4,5,6],[118229536829200000,4,6,7],[2345081794464000000000,5,7,8],[3594885159742000,12,4,7],[2345081794464000000,27,9418],[11676271800000000,1,0],[11676271800000000,1,1],[11676271800000000,1,2],[11676271800000000,1,3],[11676271800000000,1,4],[11676271800000000,1,5],[11676271800000000,1,6],[11676271800000000,1,7],[11676271800000000,1,8]]⟩
def wire : List Int := (([9,6,-13378326287648,29,0,0,0,2355590439081,-14070490766784,0,1,1,0,2354422811901,-14070490766784,1,0,1167627180,2,1,1,2354422811901,0,1,0,1167627180,3,2,1,2353255184721,0,2,2,2335254360,1,2335254360,5,2,1,2353255184721,-14070490766784,1,1,2335254360,7,3,1,2390864905827] ++ ([0,2,5,-112829163318,3,-112829163318,9,2,1,2353255184721,-14070490766784,1,1,2335254360,11,3,1,2476936008638,0,2,9,-371042471751,3,-371042471751,13,3,1,2352087557541,-14070490766784,2,9,3502881540,5,3502881540,15,4,1,2514545729744,0,3,13,-649832688812,11,-150438884424,7,-494723295668,23,4] ++ [1,1225965016181,0,1,7,4659599558584,31,5,1,1349645840098,0,2,23,-618404119585,15,5824499448230,39,4,1,1818264047324,0,1,7,2290403434012,47,5,1,1941944871241,0,2,39,-618404119585,15,2863004292515,55,5,1,653364157678,0,2,39,5824499448230,23,2863004292515,63,6,1,777044981595])) ++ ([0,3,55,-742084943502,47,6989399337876,31,3435605151018,75,4,1,1701280445108,0,1,11,3102622254120,79,5,1,1738890166214,0,2,75,-188048605530,15,3878277817650,95,6,1,573990276568,0,2,79,6989399337876,31,4653933381180,111,6,1,1166289307711,0,2,79,3435605151018,47,4653933381180,127,7] ++ ([1,1389418065,0,3,111,8154299227522,95,4008206009521,63,5429588944710,151,5,1,1225743225296,0,1,23,1108954425,159,6,1,1349424049213,0,2,151,-742084943502,31,1330745310,183,6,1,653142366793,0,2,151,3435605151018,55,1330745310,191,7,1,776823190710,0,3,183,-865765767419,159,4008206009521] ++ [63,1552536195,223,7,1,573768485683,0,2,159,5429588944710,95,1552536195,255,8,1,1167627180,0,3,223,4580806868024,191,6205244508240,127,1774327080,447,8,1,775655563530,0,1,191,9341017440,511,9,1,0,0,2,447,6980900071770,255,10508644620])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,447,511],29,511,-13378326287648,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2355590439081,-14070490766784,12113064542229,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,2354422811901,-14070490766784,12111896915049,[(0, 1167627180)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,447,511]⟩] [⟨2,2354422811901,0,12111896915049,[(0, 1167627180)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,447,511]⟩])) (HAppend.hAppend [⟨3,2353255184721,0,12109561660689,[(2, 2335254360),(1, 2335254360)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2353255184721,-14070490766784,12109561660689,[(1, 2335254360)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2390864905827,0,12222390824007,[(5, -112829163318),(3, -112829163318)],[7,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2353255184721,-14070490766784,13553419495936,[(1, 2335254360)],[9,11,13,15,31,47,63,75,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2476936008638,0,13924461967687,[(9, -371042471751),(3, -371042471751)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2352087557541,-14070490766784,13849089121819,[(9, 3502881540),(5, 3502881540)],[13,15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2514545729744,0,14498921810631,[(13, -649832688812),(11, -150438884424),(7, -494723295668)],[15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1225965016181,0,7562791265423,[(7, 4659599558584)],[23,31,55,63,95,127,151,159,183,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1349645840098,0,8674422362401,[(23, -618404119585),(15, 5824499448230)],[31,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,1818264047324,0,10524286421138,[(7, 2290403434012)],[39,47,55,63,111,127,183,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1941944871241,0,12431271254286,[(39, -618404119585),(15, 2863004292515)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,653364157678,0,4699786972908,[(39, 5824499448230),(23, 2863004292515)],[55,63,127,183,191,255,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,777044981595,0,5441871916410,[(55, -742084943502),(47, 6989399337876),(31, 3435605151018)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨16,1701280445108,0,10821839713567,[(11, 3102622254120)],[75,79,95,111,127,223,255,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,1738890166214,0,11009888319097,[(75, -188048605530),(15, 3878277817650)],[79,95,111,127,223,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,573990276568,0,4020488981221,[(79, 6989399337876),(31, 4653933381180)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1166289307711,0,8166582199222,[(79, 3435605151018),(47, 4653933381180)],[111,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1389418065,0,12282971700,[(111, 8154299227522),(95, 4008206009521),(63, 5429588944710)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,1225743225296,0,8785592536459,[(23, 1108954425)],[151,159,183,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,1349424049213,0,10020904457354,[(151, -742084943502),(31, 1330745310)],[159,191,223,255,447,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,653142366793,0,5349987385441,[(151, 3435605151018),(55, 1330745310)],[183,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,776823190710,0,6215753152860,[(183, -865765767419),(159, 4008206009521),(63, 1552536195)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,573768485683,0,4591315512644,[(159, 5429588944710),(95, 1552536195)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1167627180,0,10508644620,[(223, 4580806868024),(191, 6205244508240),(127, 1774327080)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨27,775655563530,0,6980900071770,[(191, 9341017440)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 6980900071770),(255, 10508644620)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,447]⟩
def initial : Sparse.Cells := [(28, 210, 235694952564450),(27, 51, -264884598594937),(26, 159, 142882773004537),(25, 36, -124556838553663),(24, 51, -265360990484377),(23, 9, -50179427460870),(22, 14, -122114172915679),(21, 3, -26480832169251),(20, 72, 51296333323713),(19, 22, -148382352335088),(18, 22, -78491066660214),(17, 11, -113146002455498),(16, 3, -31929730871217),(15, 28, -141433853347811),(14, 6, -34013395216533),(13, 11, -124221273733768),(12, 3, -33591747406242),(11, 11, -93421724114332),(10, 3, -26484159032526),(9, 8, -111678348308891),(8, 2, -54883622582704),(7, 3, -41237597633577),(6, 1, -27445314172892),(5, 3, -40462957708278),(4, 1, -27445314172892),(3, 2, -26749646812216),(2, 1, -13377158660468),(1, 1, -27447649427252),(0, 1, -27448817054432)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,12,[]⟩,⟨7,0,[]⟩,⟨9,6,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05719

namespace NOTTKernel.R05719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05719

namespace NOTTKernel.R05719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05719

namespace NOTTKernel.R05719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05719

namespace NOTTKernel.R05719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05719

namespace NOTTKernel.R05719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05719

namespace NOTTKernel.R05719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,23,191],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05719
