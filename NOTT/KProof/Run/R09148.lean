import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,7,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042908294440,[],[[36565987717480000,7,5,6],[25053635368050000000,1,7],[2500000000000000000000,5,6,7],[1343401228252000,28,4,6,5],[53635368050000000,1,0],[53635368050000000,1,1],[53635368050000000,1,2],[53635368050000000,1,3],[53635368050000000,1,4],[53635368050000000,1,5],[53635368050000000,1,6]]⟩
def wire : List Int := (([8,7,-20600041418581,21,0,0,0,2542908294439,0,0,1,1,0,2537544757634,0,1,0,5363536805,2,1,0,2537544757634,0,1,0,5363536805,3,2,1,2532181220829,0,2,2,10727073610,1,10727073610,5,2,1,2532181220829,0,1,1,10727073610,7,3,1,5935665308742] ++ [0,2,5,-10210452263739,3,-10210452263739,11,3,1,2526817684024,0,1,3,16090610415,15,4,1,5930301771937,0,2,11,-13613936351652,7,21454147220,21,3,1,1183416455772,0,1,5,4046294295171,23,4,1,4586900543685,0,2,21,-13613936351652,7,5395059060228,31,5,1,4581537006880,0,2]) ++ ([23,26817684025,15,6743823825285,47,5,1,1359491838667,0,1,15,22854049666350,63,6,1,10727073610,0,2,47,8092588590342,31,27424859599620,71,4,1,5930301771937,0,1,7,21454147220,79,5,1,5924938235132,0,2,71,26817684025,15,26817684025,87,5,1,4581537006880,0,2,71,6743823825285] ++ ([23,26817684025,95,6,1,4576173470075,0,3,87,32181220830,79,8092588590342,31,32181220830,111,6,1,1354128301862,0,2,79,27424859599620,47,32181220830,127,7,1,5363536805,0,3,111,9441353355399,95,31995669532890,63,37544757635,223,7,1,4570809933270,0,1,95,37544757635,255,8,1,0] ++ [0,2,223,36566479466160,127,42908294440])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,223,255],21,255,-20600041418581,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2542908294439,0,17445336177945,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,223,255]⟩] [⟨1,2537544757634,0,17439972641140,[(0, 5363536805)],[1,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,2537544757634,0,17439972641140,[(0, 5363536805)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩] [⟨3,2532181220829,0,17429245567530,[(2, 10727073610),(1, 10727073610)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2532181220829,0,17964488279239,[(1, 10727073610)],[5,7,15,21,23,31,47,63,71,79,87,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5935665308742,0,31048545455987,[(5, -10210452263739),(3, -10210452263739)],[7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2526817684024,0,17413154957115,[(3, 16090610415)],[11,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5930301771937,0,31027091308767,[(11, -13613936351652),(7, 21454147220)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1183416455772,0,13918193984068,[(5, 4046294295171)],[21,23,31,63,87,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4586900543685,0,27532130335720,[(21, -13613936351652),(7, 5395059060228)],[23,31,63,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4581537006880,0,27505312651695,[(23, 26817684025),(15, 6743823825285)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,1359491838667,0,8173041642417,[(15, 22854049666350)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,10727073610,0,80453052075,[(47, 8092588590342),(31, 27424859599620)],[63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,5930301771937,0,36935938933484,[(7, 21454147220)],[71,79,87,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,5924938235132,0,36909121249459,[(71, 26817684025),(15, 26817684025)],[79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,4581537006880,0,32070759048160,[(71, 6743823825285),(23, 26817684025)],[87,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4576173470075,0,32038577827330,[(87, 32181220830),(79, 8092588590342),(31, 32181220830)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,1354128301862,0,9484261649839,[(79, 27424859599620),(47, 32181220830)],[111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,5363536805,0,42908294440,[(111, 9441353355399),(95, 31995669532890),(63, 37544757635)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨19,4570809933270,0,36566479466160,[(95, 37544757635)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 36566479466160),(127, 42908294440)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,223]⟩
def initial : Sparse.Cells := [(20, 75, 501740769905421),(19, 24, -598165467107252),(18, 51, 220122406808393),(17, 13, -79639153814717),(16, 24, -599066541290492),(15, 7, -178329729461778),(14, 8, -252786745174716),(13, 3, -92318846774055),(12, 14, 7668812897165),(11, 5, -46412191541111),(10, 9, -233205674910014),(9, 4, -106349624899678),(8, 1, -16537656512995),(7, 5, -160682439872861),(6, 2, -41135720395502),(5, 3, -92383209215715),(4, 1, -20583950808166),(3, 2, -41167901616332),(2, 1, -20594677881776),(1, 1, -20594677881776),(0, 1, -20600041418581)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09148

namespace NOTTKernel.R09148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09148

namespace NOTTKernel.R09148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09148

namespace NOTTKernel.R09148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09148

namespace NOTTKernel.R09148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09148

namespace NOTTKernel.R09148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09148

namespace NOTTKernel.R09148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,7,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09148
