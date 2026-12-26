import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,15,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10058677752556,[],[[50000000000000000,7,6,7],[31918690413950000000,1,8],[1814650708889000000000,5,7,8],[65197502840000000,1,0],[65197502840000000,1,1],[65197502840000000,1,2],[65197502840000000,1,3],[65197502840000000,1,4],[65197502840000000,1,5],[65197502840000000,1,6],[65197502840000000,1,7]]⟩
def wire : List Int := (([9,7,-31707659172225,27,0,0,0,3244027043667,0,0,1,1,0,3237507293383,0,1,0,6519750284,2,1,0,3237507293383,0,1,0,6519750284,3,2,1,3230987543099,0,2,2,13039500568,1,13039500568,5,2,1,3230987543099,0,1,1,13039500568,7,3,1,3224467792815] ++ ([0,2,5,19559250852,3,19559250852,11,3,1,3224467792815,0,1,3,19559250852,15,4,1,6275348751420,0,2,11,-12203523834420,7,-12203523834420,21,3,1,3224467792815,0,1,5,19559250852,23,4,1,3217948042531,0,2,21,26079001136,7,26079001136,31,5,1,6268829001136,0,2] ++ [23,-15254404793025,15,32598751420,37,3,1,3224467792815,0,1,5,19559250852,39,4,1,3217948042531,0,2,37,26079001136,7,26079001136,47,5,1,6268829001136,0,2,39,-15254404793025,15,32598751420,53,4,1,3217948042531,0,2,37,26079001136,21,26079001136,55,5,1,3211428292247,0,3])) ++ ([53,32598751420,39,32598751420,23,32598751420,63,6,1,6262309250852,0,3,55,-18305285751630,47,39118501704,31,39118501704,95,6,1,19559250852,0,1,31,37495618501704,127,7,1,13039500568,0,2,95,45638251988,63,43744888251988,143,5,1,7639527583358,0,1,15,-6820894159690,159,6,1,7633007833074] ++ ([0,2,143,39118501704,31,-8185072991628,175,6,1,7633007833074,0,2,143,39118501704,47,-8185072991628,191,7,1,7626488082790,0,3,175,45638251988,159,45638251988,63,-9549251823566,223,7,1,1383738082790,0,2,159,43744888251988,95,-9549251823566,255,8,1,1377218332506,0,3,223,52158002272,191,49994158002272] ++ [127,-10913430655504,447,8,1,6249269750284,0,1,191,11017746660048,511,9,1,0,0,2,447,56243427752556,255,12394964992554])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,447,511],27,511,-31707659172225,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3244027043667,0,23833583800557,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,3237507293383,0,23827064050273,[(0, 6519750284)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,447,511]⟩] [⟨2,3237507293383,0,23827064050273,[(0, 6519750284)],[2,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩])) (HAppend.hAppend [⟨3,3230987543099,0,23814024549705,[(2, 13039500568),(1, 13039500568)],[3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3230987543099,0,23814024549705,[(1, 13039500568)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3224467792815,0,23794465298853,[(5, 19559250852),(3, 19559250852)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,3224467792815,0,26851866007742,[(3, 19559250852)],[11,15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6275348751420,0,39055389842162,[(11, -12203523834420),(7, -12203523834420)],[15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,3224467792815,0,23794465298853,[(5, 19559250852)],[21,23,31,53,55,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3217948042531,0,23768386297717,[(21, 26079001136),(7, 26079001136)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6268829001136,0,39022791090742,[(23, -15254404793025),(15, 32598751420)],[31,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,3224467792815,0,26979814589964,[(5, 19559250852)],[37,39,47,53,55,63,127,175,191,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3217948042531,0,26953735588828,[(37, 26079001136),(7, 26079001136)],[39,47,55,63,127,175,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,6268829001136,0,45265541090742,[(39, -15254404793025),(15, 32598751420)],[47,63,127,175,191,255,447,511]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3217948042531,0,26953735588828,[(37, 26079001136),(21, 26079001136)],[53,55,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3211428292247,0,26921136837408,[(53, 32598751420),(39, 32598751420),(23, 32598751420)],[55,63,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,6262309250852,0,45226422589038,[(55, -18305285751630),(47, 39118501704),(31, 39118501704)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,19559250852,0,1527172589038,[(31, 37495618501704)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,13039500568,0,1481534337050,[(95, 45638251988),(63, 43744888251988)],[127,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,7639527583358,0,56231129748518,[(15, -6820894159690)],[143,159,175,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,7633007833074,0,56192011246814,[(143, 39118501704),(31, -8185072991628)],[159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,7633007833074,0,62434761246814,[(143, 39118501704),(47, -8185072991628)],[175,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,7626488082790,0,62389122994826,[(175, 45638251988),(159, 45638251988),(63, -9549251823566)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1383738082790,0,12447122994826,[(159, 43744888251988),(95, -9549251823566)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,1377218332506,0,12394964992554,[(223, 52158002272),(191, 49994158002272),(127, -10913430655504)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨25,6249269750284,0,56243427752556,[(191, 11017746660048)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 56243427752556),(255, 12394964992554)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,447]⟩
def initial : Sparse.Cells := [(26, 172, 1077770131913072),(25, 56, -2428563614654328),(24, 116, -1081114146712000),(23, 23, -276558711342703),(22, 56, -3045557427617016),(21, 14, -733719652356532),(20, 14, -733719652356532),(19, 5, -253464793323155),(18, 37, -156073555678121),(17, 9, -69324228101909),(16, 28, -1312016942899768),(15, 10, -316098629179650),(14, 2, -63284923338770),(13, 9, -406784794617245),(12, 4, -126569846677540),(11, 1, -31668540670521),(10, 9, -406784794617245),(9, 4, -126569846677540),(8, 1, -31668540670521),(7, 5, -219360322524705),(6, 2, -63337081341042),(5, 3, -95005622011563),(4, 1, -31688099921373),(3, 2, -63376199842746),(2, 1, -31701139421941),(1, 1, -31701139421941),(0, 1, -31707659172225)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,11,[]⟩,⟨5,13,[]⟩,⟨7,9,[]⟩,⟨11,6,[]⟩,⟨15,5,[]⟩,⟨21,10,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨37,4,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,2,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,5,[]⟩]
def batchB015 : List Choice := [⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB015)⟩
end NOTTKernel.R08396

namespace NOTTKernel.R08396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08396

namespace NOTTKernel.R08396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08396

namespace NOTTKernel.R08396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08396

namespace NOTTKernel.R08396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08396

namespace NOTTKernel.R08396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08396

namespace NOTTKernel.R08396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB015)
end NOTTKernel.R08396

namespace NOTTKernel.R08396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,15,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08396
