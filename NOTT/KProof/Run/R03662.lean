import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,7,119],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057288127951,[],[[19615292444200000,4,3,4],[49019235377790000,7,4,5],[27373094826270000000,1,7],[2171775071145000000000,5,5,7],[71610159940000000,1,0],[71610159940000000,1,1],[71610159940000000,1,2],[71610159940000000,1,3],[71610159940000000,1,4],[71610159940000000,1,5],[71610159940000000,1,6]]⟩
def wire : List Int := (([8,2,-24180538388615,29,0,0,0,2787436594583,0,0,1,1,0,2794555511489,0,1,0,-7118916906,2,1,1,6170423745049,0,1,0,-3382987150466,3,2,1,6177542661955,0,2,2,-14237833812,1,-6765974300932,5,2,1,2787394495495,0,1,1,14322031988,7,3,1,6184661578861] ++ ([0,2,5,-10191801250098,3,-21356750718,9,2,1,2576961638154,0,1,1,435187746670,11,3,1,5959948788620,0,2,9,-10148961451398,3,652781620005,13,3,1,2569800622160,0,2,9,21483047982,5,652781620005,15,4,1,5967067705526,0,3,13,-13589068333464,11,-28475667624,7,870375493340,23,4] ++ [1,239076921316,0,1,7,23782338630180,31,5,1,21483047981,0,2,23,1087969366675,15,29727923287725,34,2,1,6721636124544,0,1,2,-1102424758990,35,3,1,6728755041450,0,2,34,-21356750718,3,-1653637138485,39,4,1,6735873958356,0,2,35,-28475667624,7,-2204849517980,43,4,1,6511161168115])) ++ (([0,2,35,870375493340,11,-2204849517980,47,5,1,6518280085021,0,3,43,-35594584530,39,1087969366675,15,-2756061897475,55,5,1,790289300811,0,2,39,29727923287725,23,-2756061897475,63,6,1,572695427476,0,3,55,1305563240010,47,35673507945270,31,-3307274276970,71,4,1,6177500562867,0,1,7,28644063976] ++ [79,5,1,5959906689532,0,2,71,1087969366675,15,35805079970,87,5,1,231915905322,0,2,71,29727923287725,23,35805079970,95,6,1,14322031987,0,3,87,1305563240010,79,35673507945270,31,42966095964,103,5,1,6728712942362,0,2,71,-2756061897475,39,35805079970,111,6,1,6511119069027,0,3]) ++ ([103,1305563240010,79,-3307274276970,47,42966095964,119,6,1,783128284817,0,3,103,35673507945270,87,-3307274276970,55,42966095964,127,7,1,565534411482,0,4,119,1523157113345,111,41619092602815,95,-3858486656465,63,50127111958,247,7,1,217593873335,0,1,119,3958740880374,255,8,1,0,0,2,247,1740750986680] ++ [127,4524275291856])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,247,255],29,255,-24180538388615,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2787436594583,0,15394464593194,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend [⟨1,2794555511489,0,15401583510100,[(0, -7118916906)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] [⟨2,6170423745049,0,25543468143680,[(0, -3382987150466)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩])) (HAppend.hAppend [⟨3,6177542661955,0,25557705977492,[(2, -14237833812),(1, -6765974300932)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2787394495495,0,15387261478112,[(1, 14322031988)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6184661578861,0,25579062728210,[(5, -10191801250098),(3, -21356750718)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2576961638154,0,16869092733598,[(1, 435187746670)],[9,11,13,15,31,43,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,5959948788620,0,30408202351456,[(9, -10148961451398),(3, 652781620005)],[11,15,31,43,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2569800622160,0,16847609685616,[(9, 21483047982),(5, 652781620005)],[13,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5967067705526,0,30436678019080,[(13, -13589068333464),(11, -28475667624),(7, 870375493340)],[15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,239076921316,0,1796724098030,[(7, 23782338630180)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,21483047981,0,708754731355,[(23, 1087969366675),(15, 29727923287725)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,6721636124544,0,35420548832401,[(2, -1102424758990)],[34,35,39,43,47,55,63,103,111,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,6728755041450,0,35441905583119,[(34, -21356750718),(3, -1653637138485)],[35,39,43,47,55,63,103,111,119,127,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,6735873958356,0,35470381250743,[(35, -28475667624),(7, -2204849517980)],[39,47,55,63,103,111,119,127,247,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6511161168115,0,40212315764554,[(35, 870375493340),(11, -2204849517980)],[43,47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,6518280085021,0,40247910349084,[(43, -35594584530),(39, 1087969366675),(15, -2756061897475)],[47,63,111,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,790289300811,0,5742457963018,[(39, 29727923287725),(23, -2756061897475)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,572695427476,0,4574402403814,[(55, 1305563240010),(47, 35673507945270),(31, -3307274276970)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,6177500562867,0,31699275163126,[(7, 28644063976)],[71,79,87,95,103,111,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,5959906689532,0,36339296580661,[(71, 1087969366675),(15, 35805079970)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,231915905322,0,1971351875401,[(71, 29727923287725),(23, 35805079970)],[87,95,119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,14322031987,0,665788635391,[(87, 1305563240010),(79, 35673507945270),(31, 42966095964)],[95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,6728712942362,0,41372999812324,[(71, -2756061897475),(39, 35805079970)],[103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,6511119069027,0,46143367894671,[(103, 1305563240010),(79, -3307274276970),(47, 42966095964)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,783128284817,0,5699491867054,[(103, 35673507945270),(87, -3307274276970),(55, 42966095964)],[119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,565534411482,0,4524275291856,[(119, 1523157113345),(111, 41619092602815),(95, -3858486656465),(63, 50127111958)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 119 (default : Site)) [⟨27,217593873335,0,1740750986680,[(119, 3958740880374)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,0,0,0,[(247, 1740750986680),(127, 4524275291856)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,247]⟩
def initial : Sparse.Cells := [(28, 156, 866068698462995),(27, 24, 38730108177291),(26, 132, 188356228080392),(25, 24, -56279672951685),(24, 40, -1307642529629640),(23, 9, -291071864891420),(22, 28, -6188631930737),(21, 6, -25154356823273),(20, 11, -345273449180875),(19, 3, -92853312812485),(18, 40, -36819870337726),(17, 9, -41658071946278),(16, 20, -647526589590045),(15, 6, -185656661128610),(14, 6, -190165196866330),(13, 3, -90525976305105),(12, 1, -28665950298071),(11, 11, -36475419820223),(10, 3, -21592229113873),(9, 8, -255970485108175),(8, 2, -47251540164397),(7, 3, -91127262749585),(6, 1, -23752469558851),(5, 3, -92939245004413),(4, 1, -24173335273533),(3, 2, -58531394979346),(2, 1, -27563525539081),(1, 1, -24187657305521),(0, 1, -24180538388615)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,6,[]⟩,⟨3,7,[]⟩,⟨5,20,[]⟩,⟨7,13,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,5,[]⟩,⟨15,0,[]⟩,⟨23,22,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB017 : List Choice := [⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,3,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB017)⟩
end NOTTKernel.R03662

namespace NOTTKernel.R03662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03662

namespace NOTTKernel.R03662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03662

namespace NOTTKernel.R03662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03662

namespace NOTTKernel.R03662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03662

namespace NOTTKernel.R03662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03662

namespace NOTTKernel.R03662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB017)
end NOTTKernel.R03662

namespace NOTTKernel.R03662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,7,119],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03662
