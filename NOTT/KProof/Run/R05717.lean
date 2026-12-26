import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,23,159],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012885134471,[],[[125987042844600000,4,5,6],[192614443308300000,4,6,7],[1504972798567000000000,5,7,8],[2514802467831000,12,4,7],[2794209872072000000,27,9418],[14316816080000000,1,0],[14316816080000000,1,1],[14316816080000000,1,2],[14316816080000000,1,3],[14316816080000000,1,4],[14316816080000000,1,5],[14316816080000000,1,6],[14316816080000000,1,7],[14316816080000000,1,8]]⟩
def wire : List Int := (([9,6,-19487142855082,31,0,0,0,2807095006541,-16765259232432,0,1,1,0,2805663324933,-16765259232432,1,0,1431681608,2,1,1,2805663324933,0,1,0,1431681608,3,2,1,2804231643325,0,2,2,2863363216,1,2863363216,5,2,1,2804231643325,-16765259232432,1,1,2863363216,7,3,1,2894518528908] ++ ([0,2,5,-270860656749,3,-270860656749,9,2,1,2804231643325,-16765259232432,1,1,2863363216,11,3,1,3034741843637,0,2,9,-691530600936,3,-691530600936,13,3,1,2802799961717,-16765259232432,2,9,4295044824,5,4295044824,15,4,1,3125028729220,0,3,13,-1288915070012,11,-361147542332,7,-922040801248,23,4] ++ [1,2023480492765,0,1,7,3484152144572,31,5,1,2253990693077,0,2,23,-1152551001560,15,4355190180715,39,4,1,1541497851664,0,1,7,5412082708976,47,5,1,1772008051976,0,2,39,-1152551001560,15,6765103386220,55,5,1,670459815521,0,2,39,4355190180715,23,6765103386220,63,6,1,900970015833])) ++ (([0,3,55,-1383061201872,47,5226228216858,31,8118124063464,75,4,1,2135094275473,0,1,11,3598590272656,79,5,1,2225381161056,0,2,75,-451434427915,15,4498237840820,95,6,1,1354343124913,0,2,79,5226228216858,31,5397885408984,111,6,1,872360483812,0,2,79,8118124063464,47,5397885408984,127,7] ++ [1,1322447669,0,3,111,6097266253001,95,9471144740708,63,6297532977148,151,5,1,3312826800209,0,1,23,-6446731537220,159,6,1,3543337000521,0,2,151,-1383061201872,31,-7736077844664,183,6,1,1959806122965,0,2,151,8118124063464,55,-7736077844664,191,7,1,2190316323277,0,3,183,-1613571402184,159,9471144740708]) ++ ([63,-9025424152108,223,7,1,2643689432357,0,2,159,6297532977148,95,-9025424152108,255,8,1,1290668755113,0,3,223,10824165417952,191,7197180545312,127,-10314770459552,415,7,1,2252668245408,0,1,159,9034681285791,447,8,1,899647568164,0,2,415,10824165417952,191,10325350040904,479,8,1,1353020677244,0,2] ++ [415,7197180545312,223,10325350040904,511,9,1,0,0,3,479,12177186095196,447,8096828113476,255,11616018796017])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,415,447,479,511],31,511,-19487142855082,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2807095006541,-16765259232432,15716427389507,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2805663324933,-16765259232432,15714995707899,[(0, 1431681608)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,415,447,479,511]⟩] [⟨2,2805663324933,0,15714995707899,[(0, 1431681608)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2804231643325,0,15712132344683,[(2, 2863363216),(1, 2863363216)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2804231643325,-16765259232432,15712132344683,[(1, 2863363216)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2894518528908,0,15982993001432,[(5, -270860656749),(3, -270860656749)],[7,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2804231643325,-16765259232432,17972263896735,[(1, 2863363216)],[9,11,13,15,31,47,63,75,79,95,111,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3034741843637,0,18663794497671,[(9, -691530600936),(3, -691530600936)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2802799961717,-16765259232432,18272588314658,[(9, 4295044824),(5, 4295044824)],[13,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3125028729220,0,19561503384670,[(13, -1288915070012),(11, -361147542332),(7, -922040801248)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2023480492765,0,12980823497961,[(7, 3484152144572)],[23,31,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,2253990693077,0,15716905377077,[(23, -1152551001560),(15, 4355190180715)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,1541497851664,0,10570910292456,[(7, 5412082708976)],[39,47,55,63,111,127,183,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,1772008051976,0,12796399998450,[(39, -1152551001560),(15, 6765103386220)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,670459815521,0,6215720111741,[(39, 4355190180715),(23, 6765103386220)],[55,63,127,183,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,900970015833,0,7598781313613,[(55, -1383061201872),(47, 5226228216858),(31, 8118124063464)],[63,127,191,255,447,511]⟩] (List.replicate 11 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,2135094275473,0,15065204225015,[(11, 3598590272656)],[75,79,95,111,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,2225381161056,0,15516638652930,[(75, -451434427915),(15, 4498237840820)],[79,95,111,127,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,1354343124913,0,10772393077173,[(79, 5226228216858),(31, 5397885408984)],[95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,872360483812,0,7398514589466,[(79, 8118124063464),(47, 5397885408984)],[111,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1322447669,0,1301248336465,[(111, 6097266253001),(95, 9471144740708),(63, 6297532977148)],[127,255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,3312826800209,0,24926730815660,[(23, -6446731537220)],[151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,3543337000521,0,27893322895088,[(151, -1383061201872),(31, -7736077844664)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,1959806122965,0,16808606752196,[(151, 8118124063464),(55, -7736077844664)],[183,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,2190316323277,0,18422178154380,[(183, -1613571402184),(159, 9471144740708),(63, -9025424152108)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,2643689432357,0,22440184213969,[(159, 6297532977148),(95, -9025424152108)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1290668755113,0,11616018796017,[(223, 10824165417952),(191, 7197180545312),(127, -10314770459552)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨27,2252668245408,0,18920993531428,[(159, 9034681285791)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,899647568164,0,8096828113476,[(415, 10824165417952),(191, 10325350040904)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,1353020677244,0,12177186095196,[(415, 7197180545312),(223, 10325350040904)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,0,0,0,[(479, 12177186095196),(447, 8096828113476),(255, 11616018796017)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(30, 274, 383793430698100),(29, 50, -437404971522360),(28, 65, -418789025300213),(27, 14, -213502927337311),(26, 159, -1742112693181770),(25, 36, -696375173291961),(24, 51, -883417265900334),(23, 9, -148683623997150),(22, 14, -339988465338385),(21, 3, -68148863578965),(20, 72, -176382943758915),(19, 22, -189118886637354),(18, 22, -245992838287272),(17, 11, -180264526309034),(16, 3, -49727364415614),(15, 28, -260107184056031),(14, 6, -58472665540593),(13, 11, -157530464525248),(12, 3, -43024877274093),(11, 11, -182593561862500),(10, 3, -48808668967305),(9, 8, -165168761336235),(8, 2, -72487623995732),(7, 3, -60523135233582),(6, 1, -36248107042690),(5, 3, -59261125401021),(4, 1, -36248107042690),(3, 2, -38965695620516),(2, 1, -19485711173474),(1, 1, -36250970405906),(0, 1, -36252402087514)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,49,[]⟩,⟨7,4,[]⟩,⟨9,17,[]⟩,⟨11,0,[]⟩]
def batchB006 : List Choice := [⟨13,9,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨39,11,[]⟩,⟨47,4,[]⟩,⟨55,8,[]⟩,⟨63,2,[]⟩,⟨75,5,[]⟩,⟨79,4,[]⟩,⟨95,2,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R05717

namespace NOTTKernel.R05717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05717

namespace NOTTKernel.R05717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05717

namespace NOTTKernel.R05717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05717

namespace NOTTKernel.R05717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05717

namespace NOTTKernel.R05717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05717

namespace NOTTKernel.R05717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R05717

namespace NOTTKernel.R05717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,23,159],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05717
