import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,7,87],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037532465808,[],[[104815761745800000,4,3,4],[30823903089160000,7,4,5],[304669196658500000,4,5,6],[14562018830390000000,1,7],[1371249782228000000000,5,6,7],[46915582260000000,1,0],[46915582260000000,1,1],[46915582260000000,1,2],[46915582260000000,1,3],[46915582260000000,1,4],[46915582260000000,1,5],[46915582260000000,1,6]]⟩
def wire : List Int := (([8,2,-11186691565273,30,0,0,0,1489042790618,0,0,1,1,0,1560657106943,0,1,0,-71614316325,2,1,1,1484351232392,0,1,0,4691558226,3,2,1,2543892835166,0,2,2,-2119083205548,1,-1966471456446,5,2,1,1555965548717,0,1,1,9383116452,7,3,1,4208556108887] ++ ([0,2,5,-7957771680510,3,-4993989821163,9,2,1,431502056709,0,1,1,2258310100468,11,3,1,1414737784932,0,2,9,-2949707184669,3,3387465150702,13,3,1,426810498483,0,2,9,14074674678,5,3387465150702,15,4,1,3079401058653,0,3,13,-10610362240680,11,-6658653094884,7,4516620200936,23,4] ++ [1,1327197873371,0,1,7,11525432942064,31,5,1,198042823137,0,2,23,5645775251170,15,14406791177580,35,3,1,2353100444104,0,1,3,572377173186,39,4,1,4017763717825,0,2,35,-6658653094884,7,763169564248,43,4,1,1223945393870,0,2,35,4516620200936,11,763169564248,47,5,1,2888608667591])) ++ (([0,3,43,-8323316368605,39,5645775251170,15,953961955310,55,5,1,1136405482309,0,2,39,14406791177580,23,953961955310,63,6,1,7250432075,0,3,55,6774930301404,47,17288149413096,31,1144754346372,71,4,1,4286257777623,0,1,7,-310806674944,79,5,1,3157102727389,0,2,71,5645775251170,15,-388508343680] ++ [87,5,1,1404899542107,0,2,71,14406791177580,23,-388508343680,95,6,1,275744491873,0,3,87,6774930301404,79,17288149413096,31,-466210012416,103,5,1,4095465386561,0,2,71,953961955310,39,-388508343680,111,6,1,2966310336327,0,3,103,6774930301404,79,1144754346372,47,-466210012416,119,6,1,1214107151045]) ++ ([0,3,103,17288149413096,87,1144754346372,55,-466210012416,127,7,1,84952100811,0,4,119,7904085351638,111,20169507648612,95,1335546737434,63,-543911681152,215,6,1,1319947441296,0,1,87,509712604866,223,7,1,190792391062,0,2,215,7904085351638,95,594664705677,247,7,1,1129155050234,0,2,215,1335546737434] ++ [119,594664705677,255,8,1,0,0,3,247,9033240401872,223,1526339128496,127,679616806488])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255],30,255,-11186691565273,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1489042790618,0,7277658867429,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,1560657106943,0,7349273183754,[(0, -71614316325)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] [⟨2,1484351232392,0,10296979499558,[(0, 4691558226)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2543892835166,0,12416062705106,[(2, -2119083205548),(1, -1966471456446)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1555965548717,0,8464353559310,[(1, 9383116452)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4208556108887,0,18451667664942,[(5, -7957771680510),(3, -4993989821163)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,431502056709,0,5090963083286,[(1, 2258310100468)],[9,11,13,15,31,43,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1414737784932,0,9028597554404,[(9, -2949707184669),(3, 3387465150702)],[11,15,31,43,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,426810498483,0,5076888408608,[(9, 14074674678),(5, 3387465150702)],[13,15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3079401058653,0,15687250649288,[(13, -10610362240680),(11, -6658653094884),(7, 4516620200936)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1327197873371,0,6926234722878,[(7, 11525432942064)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,198042823137,0,1280459471708,[(23, 5645775251170),(15, 14406791177580)],[31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2353100444104,0,13617158370763,[(3, 572377173186)],[35,39,43,47,55,63,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,4017763717825,0,21317426604320,[(35, -6658653094884),(7, 763169564248)],[39,47,55,63,103,111,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,1223945393870,0,9100538169827,[(35, 4516620200936),(11, 763169564248)],[43,47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,2888608667591,0,17423854538432,[(43, -8323316368605),(39, 5645775251170),(15, 953961955310)],[47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1136405482309,0,6910635426740,[(39, 14406791177580),(23, 953961955310)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,7250432075,0,135705125336,[(55, 6774930301404),(47, 17288149413096),(31, 1144754346372)],[63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,4286257777623,0,23196885022906,[(7, -310806674944)],[71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3157102727389,0,19303312957018,[(71, 5645775251170),(15, -388508343680)],[79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,1404899542107,0,8790093845326,[(71, 14406791177580),(23, -388508343680)],[87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,275744491873,0,2015163543922,[(87, 6774930301404),(79, 17288149413096),(31, -466210012416)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,4095465386561,0,25871851571222,[(71, 953961955310),(39, -388508343680)],[103,111,119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,2966310336327,0,20849124455100,[(103, 6774930301404),(79, 1144754346372),(47, -466210012416)],[111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1214107151045,0,8583702158126,[(103, 17288149413096),(87, 1144754346372),(55, -466210012416)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,84952100811,0,679616806488,[(119, 7904085351638),(111, 20169507648612),(95, 1335546737434),(63, -543911681152)],[127,255]⟩] (List.replicate 87 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1319947441296,0,9430424480134,[(87, 509712604866)],[215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,190792391062,0,1526339128496,[(215, 7904085351638),(95, 594664705677)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨28,1129155050234,0,9033240401872,[(215, 1335546737434),(119, 594664705677)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(247, 9033240401872),(223, 1526339128496),(127, 679616806488)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(29, 186, 677349504914974),(28, 28, -92127344340344),(27, 34, 25732614992348),(26, 6, -32684066344986),(25, 124, 354645488637178),(24, 22, -80539181944856),(23, 37, -539761962602184),(22, 8, -147863048855835),(21, 28, -5658442531450),(20, 6, -35742341974182),(19, 11, -174739065397138),(18, 3, -56652954663453),(17, 37, 43172838535460),(16, 8, -38377832398511),(15, 18, -275559808347047),(14, 5, -45758990324685),(13, 5, -92129438339912),(12, 2, -25381106204267),(11, 11, -20867950376034),(10, 3, -21144235812429),(9, 8, -131915369737755),(8, 2, -16847378720896),(7, 3, -31700633215034),(6, 1, -8999995781130),(5, 3, -55720534638621),(4, 1, -11248922765146),(3, 2, -26525860550639),(2, 1, -11182000007047),(1, 1, -11258305881598),(0, 1, -11186691565273)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,5,[]⟩,⟨11,1,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,3,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04251

namespace NOTTKernel.R04251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04251

namespace NOTTKernel.R04251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04251

namespace NOTTKernel.R04251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04251

namespace NOTTKernel.R04251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04251

namespace NOTTKernel.R04251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04251

namespace NOTTKernel.R04251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,7,87],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04251
