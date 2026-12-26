import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,7,119],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052025758215,[],[[34771232316870000,7,4,5],[27819211390410000,7,5,6],[1630719192078000000000,5,6,7],[479517245115000,12,3,6],[1630719192078000000,27,8688],[65032197770000000,1,0],[65032197770000000,1,1],[65032197770000000,1,2],[65032197770000000,1,3],[65032197770000000,1,4],[65032197770000000,1,5],[65032197770000000,1,6],[65032197770000000,1,7]]⟩
def wire : List Int := (([8,6,-11305903418956,26,0,0,0,1682744950292,-9784315152468,0,1,1,0,1676241730515,-9784315152468,1,0,6503219777,2,1,1,1676241730515,0,1,0,6503219777,3,2,1,1669738510738,0,2,2,13006439554,1,13006439554,5,2,1,1669738510738,-9784315152468,1,1,13006439554,7,3,1,4849639961384] ++ ([0,2,5,-9539704351938,3,-9539704351938,9,2,1,1190221265623,-9784315152468,1,1,972040929784,11,3,1,1183718045846,0,2,9,19509659331,3,1458061394676,13,3,1,1183718045846,-9784315152468,2,9,19509659331,5,1458061394676,15,4,1,4363619496492,0,3,13,-12719605802584,11,-12719605802584,7,1944081859568,23,4] ++ [1,501774530685,0,1,7,17391461722796,31,5,1,15754065793,0,2,23,2430102324460,15,21739327153495,39,4,1,4846892335145,0,1,7,10990504956,47,5,1,4360871870253,0,2,39,2430102324460,15,13738131195,55,5,1,499026904446,0,2,39,21739327153495,23,13738131195,63,6,1,13006439554])) ++ ([0,3,55,2916122789352,47,26087192584194,31,16485757434,71,4,1,4843136741607,0,1,7,26012879108,79,5,1,4357116276715,0,2,71,2430102324460,15,32516098885,87,5,1,495271310908,0,2,71,21739327153495,23,32516098885,95,6,1,9250846016,0,3,87,2916122789352,79,26087192584194,31,39019318662] ++ ([103,5,1,4840389115368,0,2,71,13738131195,39,32516098885,111,6,1,4354368650476,0,3,103,2916122789352,79,16485757434,47,39019318662,119,6,1,492523684669,0,3,103,26087192584194,87,16485757434,55,39019318662,127,7,1,6503219777,0,4,119,3402143254244,111,30435058014893,95,19233383673,63,45522538439] ++ [247,7,1,486020464892,0,1,119,45522538439,255,8,1,0,0,2,247,3888163719136,127,52025758216])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255],26,255,-11305903418956,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1682744950292,-9784315152468,10128053620354,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend [⟨1,1676241730515,-9784315152468,10121550400577,[(0, 6503219777)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] [⟨2,1676241730515,0,10405144595423,[(0, 6503219777)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩])) (HAppend.hAppend [⟨3,1669738510738,0,10392138155869,[(2, 13006439554),(1, 13006439554)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1669738510738,-9784315152468,10392138155869,[(1, 13006439554)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4849639961384,0,19931842507807,[(5, -9539704351938),(3, -9539704351938)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1190221265623,-9784315152468,9149509470793,[(1, 972040929784)],[9,11,13,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1183718045846,0,9129999811462,[(9, 19509659331),(3, 1458061394676)],[11,15,31,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1183718045846,-9784315152468,9129999811462,[(9, 19509659331),(5, 1458061394676)],[13,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4363619496492,0,21849605614046,[(13, -12719605802584),(11, -12719605802584),(7, 1944081859568)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,501774530685,0,2540380785011,[(7, 17391461722796)],[23,31,55,63,87,95,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,15754065793,0,110278460551,[(23, 2430102324460),(15, 21739327153495)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,4846892335145,0,24752998239502,[(7, 10990504956)],[39,47,55,63,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4360871870253,0,26184740880849,[(39, 2430102324460),(15, 13738131195)],[47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,499026904446,0,3013671086007,[(39, 21739327153495),(23, 13738131195)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,13006439554,0,97548296655,[(55, 2916122789352),(47, 26087192584194),(31, 16485757434)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4843136741607,0,24726709084736,[(7, 26012879108)],[71,79,87,95,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4357116276715,0,26158451726083,[(71, 2430102324460),(15, 32516098885)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,495271310908,0,2987381931241,[(71, 21739327153495),(23, 32516098885)],[87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,9250846016,0,71259141889,[(87, 2916122789352),(79, 26087192584194),(31, 39019318662)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,4840389115368,0,29541361596654,[(71, 13738131195),(39, 32516098885)],[103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,4354368650476,0,30487083773109,[(103, 2916122789352),(79, 16485757434),(47, 39019318662)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,492523684669,0,3454169012460,[(103, 26087192584194),(87, 16485757434),(55, 39019318662)],[119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,6503219777,0,52025758216,[(119, 3402143254244),(111, 30435058014893),(95, 19233383673),(63, 45522538439)],[127,255]⟩] (List.replicate 119 (default : Site)))) (HAppend.hAppend [⟨24,486020464892,0,3888163719136,[(119, 45522538439)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(247, 3888163719136),(127, 52025758216)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247]⟩
def initial : Sparse.Cells := [(25, 120, 613875342355764),(24, 18, 18090104588118),(23, 102, 520491663485166),(22, 18, 17270698896216),(21, 28, -557184002151324),(20, 6, -124706815826946),(19, 28, 72858079495376),(18, 6, -7388635106526),(17, 11, -225194594016785),(16, 3, -62400255697365),(15, 28, 72313518432366),(14, 6, -7490036132052),(13, 11, -225389884880761),(12, 3, -62445322819821),(11, 11, 556240951159),(10, 3, -10303909166301),(9, 8, -170344774083880),(8, 2, -39704812279949),(7, 3, -29964514339962),(6, 1, -20111674421863),(5, 3, -62478294334689),(4, 1, -21070708912093),(3, 2, -22572787519250),(2, 1, -11299400199179),(1, 1, -21083715351647),(0, 1, -21090218571424)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,6,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05666

namespace NOTTKernel.R05666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05666

namespace NOTTKernel.R05666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05666

namespace NOTTKernel.R05666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05666

namespace NOTTKernel.R05666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05666

namespace NOTTKernel.R05666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05666

namespace NOTTKernel.R05666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,7,119],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05666
