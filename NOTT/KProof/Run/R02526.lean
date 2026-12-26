import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,5,79],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039415645399,[],[[106848575237400000,4,4,5],[38468496012070000,7,5,6],[23112277532610000000,1,7],[1540548803621000000000,5,6,7],[1237815045211000,13,3,5,6],[49269556750000000,1,0],[49269556750000000,1,1],[49269556750000000,1,2],[49269556750000000,1,3],[49269556750000000,1,4],[49269556750000000,1,5],[49269556750000000,1,6]]⟩
def wire : List Int := (([8,2,-18431716693054,32,0,0,0,2345716442984,0,0,1,1,0,2340789487309,0,1,0,4926955675,2,1,1,2340789487309,0,1,0,4926955675,3,2,1,2413648294407,0,2,2,-145717614196,1,-145717614196,5,2,1,4832545803635,0,1,1,-4983512632652,7,3,1,4983190373506] ++ ([0,2,5,-451933709613,3,-7708626237297,9,2,1,1098047486423,0,1,1,2485484001772,11,3,1,1170906293521,0,2,9,-218576421294,3,3728226002658,13,3,1,3589803802749,0,2,9,-7475268948978,5,3728226002658,15,4,1,3740448372620,0,3,13,-602578279484,11,-10278168316396,7,4970968003544,19,3] ++ [1,1262449823586,0,1,3,3453595412463,23,4,1,3831991902685,0,2,19,-10278168316396,7,4604793883284,27,4,1,19707822700,0,2,19,4970968003544,11,4604793883284,31,5,1,2589249901799,0,3,27,-12847710395495,23,6213710004430,15,5755992354105,39,4,1,2403794383057,0,1,7,10317583961796,47,5])) ++ (([1,1161052382171,0,2,39,6213710004430,15,12896979952245,55,5,1,1252595912236,0,2,39,5755992354105,23,12896979952245,63,6,1,9853911350,0,3,55,7456452005316,47,6907190824926,31,15476375942694,69,3,1,5593370841925,0,1,5,-2282475114870,71,4,1,5744015411796,0,2,69,-602578279484,7,-3043300153160] ++ [77,4,1,4350628841039,0,2,69,4970968003544,13,-3043300153160,79,5,1,4501273410910,0,3,77,-753222849355,71,6213710004430,15,-3804125191450,87,5,1,4592816940975,0,2,71,5755992354105,23,-3804125191450,95,6,1,3350074940089,0,3,87,7456452005316,79,6907190824926,31,-4564950229740,103,5,1,3164619421347]) ++ ([0,2,71,12896979952245,39,-3804125191450,111,6,1,1921877420461,0,3,103,7456452005316,79,15476375942694,47,-4564950229740,119,6,1,2013420950526,0,3,103,6907190824926,87,15476375942694,55,-4564950229740,127,7,1,770678949640,0,4,119,8699194006202,111,8058389295747,95,18055771933143,63,-5325775268030,207,6,1,3730594461270] ++ [0,1,79,4624073697840,223,7,1,2579395990449,0,2,207,8058389295747,95,5394752647480,239,7,1,1151198470821,0,2,207,18055771933143,111,5394752647480,255,8,1,0,0,3,239,9209587766568,223,20635167923592,127,6165431597120])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,207,223,239,255],32,255,-18431716693054,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2345716442984,0,10344950295726,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,2340789487309,0,10340023340051,[(0, 4926955675)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,207,223,239,255]⟩] [⟨2,2340789487309,0,11655624148035,[(0, 4926955675)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2413648294407,0,11801341762231,[(2, -145717614196),(1, -145717614196)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4832545803635,0,23769474829435,[(1, -4983512632652)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4983190373506,0,24278141120242,[(5, -451933709613),(3, -7708626237297)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1098047486423,0,7854539338279,[(1, 2485484001772)],[9,11,13,15,27,31,47,63,77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1170906293521,0,8073115759573,[(9, -218576421294),(3, 3728226002658)],[11,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3589803802749,0,20041248826777,[(9, -7475268948978),(5, 3728226002658)],[13,15,31,47,63,77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3740448372620,0,20643827106261,[(13, -602578279484),(11, -10278168316396),(7, 4970968003544)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,1262449823586,0,8439289879833,[(3, 3453595412463)],[19,23,27,31,55,63,87,95,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,3831991902685,0,21193088286651,[(19, -10278168316396),(7, 4604793883284)],[23,31,55,63,87,95,119,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,19707822700,0,3468321876289,[(19, 4970968003544),(11, 4604793883284)],[27,31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2589249901799,0,16316032271784,[(27, -12847710395495),(23, 6213710004430),(15, 5755992354105)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2403794383057,0,13960557158446,[(7, 10317583961796)],[39,47,55,63,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1161052382171,0,7746847154016,[(39, 6213710004430),(15, 12896979952245)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1252595912236,0,8296108334406,[(39, 5755992354105),(23, 12896979952245)],[55,63,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,9853911350,0,839656329090,[(55, 7456452005316),(47, 6907190824926),(31, 15476375942694)],[63,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,5593370841925,0,33917941989750,[(5, -2282475114870)],[69,71,77,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,5744015411796,0,34577252850428,[(69, -602578279484),(7, -3043300153160)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4350628841039,0,28946973986206,[(69, 4970968003544),(13, -3043300153160)],[77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨21,4501273410910,0,29700196835561,[(77, -753222849355),(71, 6213710004430),(15, -3804125191450)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,4592816940975,0,30341001546016,[(71, 5755992354105),(23, -3804125191450)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,3350074940089,0,24221203530263,[(87, 7456452005316),(79, 6907190824926),(31, -4564950229740)],[95,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,3164619421347,0,21680272898183,[(71, 12896979952245),(39, -3804125191450)],[103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1921877420461,0,14223820892867,[(103, 7456452005316),(79, 15476375942694),(47, -4564950229740)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,2013420950526,0,14864625603322,[(103, 6907190824926),(87, 15476375942694),(55, -4564950229740)],[119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,770678949640,0,6165431597120,[(119, 8699194006202),(111, 8058389295747),(95, 18055771933143),(63, -5325775268030)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨28,3730594461270,0,27265359699711,[(79, 4624073697840)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,2579395990449,0,20635167923592,[(207, 8058389295747),(95, 5394752647480)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,1151198470821,0,9209587766568,[(207, 18055771933143),(111, 5394752647480)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(239, 9209587766568),(223, 20635167923592),(127, 6165431597120)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,207,223,239]⟩
def initial : Sparse.Cells := [(31, 241, 911953028119605),(30, 48, -215134246627787),(29, 57, -795427982823793),(28, 15, -302731901576838),(27, 136, -534248224077143),(26, 24, -264401704005462),(25, 33, -361265761414934),(24, 7, -117145966618623),(23, 42, -840151531877320),(22, 9, -221250698140635),(21, 15, -372093007044438),(20, 3, -69907060839635),(19, 4, -111849759481253),(18, 1, -25692777484901),(17, 37, -104425465962822),(16, 8, -77123156667012),(15, 11, -106153138402355),(14, 3, -45471751372000),(13, 18, -335354652978661),(12, 5, -52329951076019),(11, 5, -113404282118552),(10, 2, -30237823878224),(9, 8, -182498356661605),(8, 2, -43098651051958),(7, 3, -45848444854735),(6, 1, -15941305735607),(5, 3, -76424503257388),(4, 1, -23410302370031),(3, 2, -37145014703150),(2, 1, -18426789737379),(1, 1, -18426789737379),(0, 1, -18431716693054)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,26,[]⟩,⟨3,20,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,13,[]⟩,⟨11,8,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨19,8,[]⟩]
def batchB009 : List Choice := [⟨23,4,[]⟩,⟨27,6,[]⟩,⟨31,2,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R02526

namespace NOTTKernel.R02526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02526

namespace NOTTKernel.R02526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02526

namespace NOTTKernel.R02526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02526

namespace NOTTKernel.R02526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02526

namespace NOTTKernel.R02526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02526

namespace NOTTKernel.R02526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R02526

namespace NOTTKernel.R02526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,5,79],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02526
