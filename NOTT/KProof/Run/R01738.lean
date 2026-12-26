import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,23,223],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020621967768,[],[[159548448369300000,4,3,4],[77636639161300000,4,5,6],[38140745623470000,7,6,7],[22568740955060000000,1,8],[1559491796593000000000,5,7,8],[22913297520000000,1,0],[22913297520000000,1,1],[22913297520000000,1,2],[22913297520000000,1,3],[22913297520000000,1,4],[22913297520000000,1,5],[22913297520000000,1,6],[22913297520000000,1,7]]⟩
def wire : List Int := (([9,5,-21295561432385,30,0,0,0,2275204733517,0,0,1,1,0,2389064674178,0,1,0,-113859940661,2,1,0,2272913403765,0,1,0,2291329752,3,2,0,2386773344426,0,2,2,-227719881322,1,4582659504,5,2,1,2386773344426,0,1,1,4582659504,7,3,1,2557152758397] ++ ([0,2,5,-511138241913,3,-511138241913,9,2,1,675137590321,0,1,1,3427854167714,11,3,1,672846260569,0,2,9,6873989256,3,5141781251571,13,3,1,672846260569,0,2,9,6873989256,5,5141781251571,15,4,1,843225674540,0,3,13,-681517655884,11,-681517655884,7,6855708335428,23,4] ++ [1,6598194144301,0,1,7,-16164165543616,31,5,1,4884267060444,0,2,23,8569635419285,15,-20205206929520,39,4,1,1721975563723,0,1,7,3340708778696,47,5,1,8048479866,0,2,39,8569635419285,15,4175885973370,55,5,1,5763016949627,0,2,39,-20205206929520,23,4175885973370,63,6,1,4049089865770])) ++ (([0,3,55,10283562503142,47,-24246248315424,31,5011063168044,87,5,1,2553686938035,0,1,23,20222536031330,95,6,1,839759854178,0,2,87,10283562503142,31,24267043237596,119,6,1,1718509743361,0,2,87,5011063168044,55,24267043237596,127,7,1,4582659504,0,3,119,11997489586999,95,5846240362718,63,28311550443862] ++ [151,5,1,7290993783710,0,1,23,-3463998197045,159,6,1,5577066699853,0,2,151,10283562503142,31,-4156797836454,183,6,1,6455816589036,0,2,151,5011063168044,55,-4156797836454,191,7,1,4741889505179,0,3,183,11997489586999,159,5846240362718,63,-4849597475863,215,6,1,3246486577444,0,2,151,24267043237596]) ++ ([87,-4156797836454,223,7,1,1532559493587,0,3,215,11997489586999,159,28311550443862,95,-4849597475863,247,7,1,2411309382770,0,3,215,5846240362718,183,28311550443862,119,-4849597475863,255,8,1,697382298913,0,4,247,13711416670856,223,6681417557392,191,32356057650128,127,-5542397115272,479,8,1,835177194674,0,1,223,5579058391304] ++ [511,9,1,0,0,2,479,7516594752066,255,6276440690217])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,479,511],30,511,-21295561432385,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2275204733517,0,11614582237178,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,479,511]⟩] (HAppend.hAppend [⟨1,2389064674178,0,11728442177839,[(0, -113859940661)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,479,511]⟩] [⟨2,2272913403765,0,13207775391118,[(0, 2291329752)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2386773344426,0,13435495272440,[(2, -227719881322),(1, 4582659504)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2386773344426,0,13435495272440,[(1, 4582659504)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2557152758397,0,15830940012181,[(5, -511138241913),(3, -511138241913)],[7,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,675137590321,0,8300588010125,[(1, 3427854167714)],[9,11,13,15,31,47,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,672846260569,0,8293714020869,[(9, 6873989256),(3, 5141781251571)],[11,15,31,47,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,672846260569,0,8293714020869,[(9, 6873989256),(5, 5141781251571)],[13,15,31,47,63,95,127,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,843225674540,0,8975231676753,[(13, -681517655884),(11, -681517655884),(7, 6855708335428)],[15,31,47,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6598194144301,0,37086382472135,[(7, -16164165543616)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4884267060444,0,30847327175259,[(23, 8569635419285),(15, -20205206929520)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1721975563723,0,13368981122668,[(7, 3340708778696)],[39,47,55,63,119,127,183,191,247,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,8048479866,0,4799345703383,[(39, 8569635419285),(15, 4175885973370)],[47,63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,5763016949627,0,36998576399540,[(39, -20205206929520),(23, 4175885973370)],[55,63,119,127,183,191,247,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,4049089865770,0,29045594018807,[(55, 10283562503142),(47, -24246248315424),(31, 5011063168044)],[63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨16,2553686938035,0,16863846440805,[(23, 20222536031330)],[87,95,119,127,215,223,247,255,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,839759854178,0,6580283937663,[(87, 10283562503142),(31, 24267043237596)],[95,127,223,255,479,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,1718509743361,0,12731533161944,[(87, 5011063168044),(55, 24267043237596)],[119,127,247,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4582659504,0,734043574945,[(119, 11997489586999),(95, 5846240362718),(63, 28311550443862)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,7290993783710,0,49222391072204,[(23, -3463998197045)],[151,159,183,191,215,223,247,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5577066699853,0,41269408691471,[(151, 10283562503142),(31, -4156797836454)],[159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,6455816589036,0,48299407804935,[(151, 5011063168044),(55, -4156797836454)],[183,191,247,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4741889505179,0,38632498340345,[(183, 11997489586999),(159, 5846240362718),(63, -4849597475863)],[191,255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,3246486577444,0,24955347834608,[(151, 24267043237596),(87, -4156797836454)],[215,223,247,255,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,1532559493587,0,12957858247609,[(215, 11997489586999),(159, 28311550443862),(95, -4849597475863)],[223,255,479,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,2411309382770,0,19987857361073,[(215, 5846240362718),(183, 28311550443862),(119, -4849597475863)],[247,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,697382298913,0,6276440690217,[(247, 13711416670856),(223, 6681417557392),(191, 32356057650128),(127, -5542397115272)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨28,835177194674,0,7516594752066,[(223, 5579058391304)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 7516594752066),(255, 6276440690217)],[511]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,479]⟩
def initial : Sparse.Cells := [(29, 194, 419785777088351),(28, 34, -191187179940284),(27, 160, -648821774976329),(26, 24, -336154476431485),(25, 34, -380875165244620),(24, 6, -118106807828971),(23, 51, -1704683831505576),(22, 9, -352942668310119),(21, 14, -523471245494652),(20, 3, -124748573358761),(19, 51, -150847186124176),(18, 9, -111340019180694),(17, 14, -139749390994977),(16, 3, -53688970673636),(15, 28, -882305959737684),(14, 6, -218286497436766),(13, 11, -130285217254267),(12, 3, -55841955800690),(11, 11, -383848583444323),(10, 3, -114356578767626),(9, 8, -133559255498392),(8, 2, -34237750678047),(7, 3, -50616959410431),(6, 1, -17981567205332),(5, 3, -65864082136778),(4, 1, -21404838713542),(3, 2, -42925828697497),(2, 1, -21293270102633),(1, 1, -21409421373046),(0, 1, -21295561432385)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,37,[]⟩,⟨7,16,[]⟩]
def batchB002 : List Choice := [⟨9,68,[]⟩,⟨11,23,[]⟩]
def batchB004 : List Choice := [⟨13,19,[]⟩,⟨15,10,[]⟩,⟨23,0,[]⟩,⟨31,6,[]⟩,⟨39,8,[]⟩,⟨47,3,[]⟩,⟨55,0,[]⟩,⟨63,2,[]⟩,⟨87,6,[]⟩,⟨95,4,[]⟩,⟨119,2,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R01738

namespace NOTTKernel.R01738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01738

namespace NOTTKernel.R01738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01738

namespace NOTTKernel.R01738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01738

namespace NOTTKernel.R01738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01738

namespace NOTTKernel.R01738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01738

namespace NOTTKernel.R01738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01738

namespace NOTTKernel.R01738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB004))
end NOTTKernel.R01738

namespace NOTTKernel.R01738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,23,223],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01738
