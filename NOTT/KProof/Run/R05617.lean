import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,3,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10069981918353,[],[[19053694233850000,7,4,5],[40473152883080000,7,5,6],[21560926011100000000,1,7],[1899970426992000000000,5,6,7],[87477397940000000,1,0],[87477397940000000,1,1],[87477397940000000,1,2],[87477397940000000,1,3],[87477397940000000,1,4],[87477397940000000,1,5],[87477397940000000,1,6]]⟩
def wire : List Int := (([8,2,-18526105041830,28,0,0,0,2217326779666,0,0,1,1,0,2208579039872,0,1,0,8747739794,2,1,1,2208579039872,0,1,0,8747739794,3,2,1,5105761941979,0,2,2,-5794365804214,1,-5794365804214,5,2,1,2199831300078,0,1,1,17495479588,7,3,1,5570593772368] ++ ([0,2,5,-10112287416870,3,-1394495491167,9,2,1,2199831300078,0,1,1,17495479588,11,3,1,5097014202185,0,2,9,-8691548706321,3,26243219382,13,3,1,2191083560284,0,2,9,26243219382,5,26243219382,15,4,1,5561846032574,0,3,13,-13483049889160,11,-1859327321556,7,34990959176,23,4] ++ [1,3182897039007,0,1,7,9550786933444,31,5,1,3174149299213,0,2,23,43738698970,15,11938483666805,39,4,1,2413939952743,0,1,7,12626615278500,47,5,1,2405192212949,0,2,39,43738698970,15,15783269098125,55,5,1,26243219382,0,2,39,11938483666805,23,15783269098125,63,6,1,17495479588])) ++ ([0,3,55,52486438764,47,14326180400166,31,18939922917750,67,3,1,5344388636509,0,1,3,-715880083590,71,4,1,5809220466898,0,2,67,-1859327321556,7,-954506778120,75,4,1,5335640896715,0,2,67,34990959176,11,-954506778120,79,5,1,5800472727104,0,3,75,-2324159151945,71,43738698970,15,-1193133472650] ++ ([87,5,1,3421523733537,0,2,71,11938483666805,23,-1193133472650,95,6,1,3412775993743,0,3,87,52486438764,79,14326180400166,31,-1431760167180,103,5,1,2652566647273,0,2,71,15783269098125,39,-1193133472650,111,6,1,2643818907479,0,3,103,52486438764,79,18939922917750,47,-1431760167180,119,6,1,264869913912] ++ [0,3,103,14326180400166,87,18939922917750,55,-1431760167180,127,7,1,256122174118,0,4,119,61234178558,111,16713877133527,95,22096576737375,63,-1670386861710,223,7,1,3156653819625,0,1,95,1792855218826,255,8,1,0,0,2,223,25253230557000,127,2048977392944])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,223,255],28,255,-18526105041830,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2217326779666,0,14910131717815,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend [⟨1,2208579039872,0,14901383978021,[(0, 8747739794)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,223,255]⟩] [⟨2,2208579039872,0,17807314619922,[(0, 8747739794)],[2,3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,223,255]⟩])) (HAppend.hAppend [⟨3,5105761941979,0,23601680424136,[(2, -5794365804214),(1, -5794365804214)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2199831300078,0,14883888498433,[(1, 17495479588)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5570593772368,0,24996175915303,[(5, -10112287416870),(3, -1394495491167)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2199831300078,0,17031233359747,[(1, 17495479588)],[9,11,13,15,31,47,63,75,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,5097014202185,0,28628712707969,[(9, -8691548706321),(3, 26243219382)],[11,15,31,47,63,75,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2191083560284,0,17004990140365,[(9, 26243219382),(5, 26243219382)],[13,15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5561846032574,0,30488040029525,[(13, -13483049889160),(11, -1859327321556),(7, 34990959176)],[15,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,3182897039007,0,16214346068123,[(7, 9550786933444)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,3174149299213,0,19318513448984,[(23, 43738698970),(15, 11938483666805)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2413939952743,0,12369560636803,[(7, 12626615278500)],[39,47,55,63,103,111,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2405192212949,0,14704770931400,[(39, 43738698970),(15, 15783269098125)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,26243219382,0,431076969998,[(39, 11938483666805),(23, 15783269098125)],[55,63,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,17495479588,0,378590531234,[(55, 52486438764),(47, 14326180400166),(31, 18939922917750)],[63,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,5344388636509,0,30360333748237,[(3, -715880083590)],[67,71,75,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,5809220466898,0,32219661069793,[(67, -1859327321556),(7, -954506778120)],[71,79,87,95,103,111,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,5335640896715,0,35378618292276,[(67, 34990959176),(11, -954506778120)],[75,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,5800472727104,0,37702777444221,[(75, -2324159151945),(71, 43738698970),(15, -1193133472650)],[79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,3421523733537,0,21050134489252,[(71, 11938483666805),(23, -1193133472650)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,3412775993743,0,24145554130319,[(87, 52486438764),(79, 14326180400166),(31, -1431760167180)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,2652566647273,0,16436391971668,[(71, 15783269098125),(39, -1193133472650)],[103,111,119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,2643818907479,0,18762854526471,[(103, 52486438764),(79, 18939922917750),(47, -1431760167180)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,264869913912,0,2110211571502,[(103, 14326180400166),(87, 18939922917750),(55, -1431760167180)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,256122174118,0,2048977392944,[(119, 61234178558),(111, 16713877133527),(95, 22096576737375),(63, -1670386861710)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨26,3156653819625,0,25253230557000,[(95, 1792855218826)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(223, 25253230557000),(127, 2048977392944)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,223]⟩
def initial : Sparse.Cells := [(27, 161, 1097646685712493),(26, 37, -515343754292907),(25, 124, 424547712671344),(24, 22, 11795618776236),(23, 37, -430194851395461),(22, 8, -103469763317281),(21, 37, -581679397389469),(20, 8, -131921175509049),(19, 18, -511393555743821),(18, 5, -128611115098193),(17, 5, -136661967791304),(16, 2, -50055206379680),(15, 28, 34063229656268),(14, 6, -10351707937682),(13, 11, -140920674524991),(12, 3, -42144740598652),(11, 11, -180906443010719),(10, 3, -51372225633820),(9, 8, -225173302808249),(8, 2, -36947237206132),(7, 3, -75762370302505),(6, 1, -18499861822448),(5, 3, -80024586434152),(4, 1, -18499861822448),(3, 2, -48623446212500),(2, 1, -18517357302036),(1, 1, -18517357302036),(0, 1, -18526105041830)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,0,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05617

namespace NOTTKernel.R05617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05617

namespace NOTTKernel.R05617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05617

namespace NOTTKernel.R05617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05617

namespace NOTTKernel.R05617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05617

namespace NOTTKernel.R05617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05617

namespace NOTTKernel.R05617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,3,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05617
