import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,23,151],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013995673164,[],[[29997492599240000,7,5,6],[325788843135600000,4,6,7],[37423623087200000000,32,8,100,997,9970,5],[15550747960000000,1,0],[15550747960000000,1,1],[15550747960000000,1,2],[15550747960000000,1,3],[15550747960000000,1,4],[15550747960000000,1,5],[15550747960000000,1,6],[15550747960000000,1,7],[15550747960000000,1,8]]⟩
def wire : List Int := (([9,7,-35134005432378,28,0,0,0,3756357981882,0,0,1,1,0,3754802907086,0,1,0,1555074796,2,1,0,3754802907086,0,1,0,1555074796,3,2,1,3753247832290,0,2,2,3110149592,1,3110149592,5,2,1,3753247832290,0,1,1,3110149592,7,3,1,3751692757494] ++ ([0,2,5,4665224388,3,4665224388,11,3,1,4734454713851,0,1,3,-2943620644683,15,4,1,4732899639055,0,2,11,6220299184,7,-3924827526244,21,3,1,3751692757494,0,1,5,4665224388,23,4,1,3987311960501,0,2,21,-942476812028,7,-942476812028,31,5,1,4968518842062,0,2] ++ [23,-4906034407805,15,-1178096015035,47,5,1,986007625781,0,1,15,18734460066370,63,6,1,1221626828788,0,2,47,-1413715218042,31,22481352079644,75,4,1,4237586189821,0,1,11,1987474096120,79,5,1,4236031115025,0,2,75,7775373980,15,2484342620150,95,6,1,4471650318032,0,2,79,-1413715218042])) ++ ([31,2981211144180,111,6,1,489139101751,0,2,79,22481352079644,47,2981211144180,127,7,1,724758304758,0,3,111,-1649334421049,95,26228244092918,63,3478079668210,151,5,1,7006471039259,0,1,23,-15095795393790,159,6,1,7987677920820,0,2,151,-5887241289366,31,-18114954472548,191,7,1,4240785907546,0,2] ++ ([159,26228244092918,63,-21134113551306,223,7,1,7490809396790,0,2,159,3478079668210,95,-21134113551306,255,8,1,3743917383516,0,3,223,29975136106192,191,3974948192240,127,-24153272630064,407,6,1,3262553655743,0,1,151,22463504301096,415,7,1,4243760537304,0,2,407,-6868448170927,159,26207421684612,447,8,1,496868524030] ++ [0,2,415,29975136106192,191,29951339068128,479,8,1,3746892013274,0,2,415,3974948192240,223,29951339068128,511,9,1,0,0,3,479,33722028119466,447,4471816716270,255,33695256451644])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,407,415,447,479,511],28,511,-35134005432378,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3756357981882,0,25692823533613,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3754802907086,0,25691268458817,[(0, 1555074796)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] [⟨2,3754802907086,0,25691268458817,[(0, 1555074796)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3753247832290,0,25688158309225,[(2, 3110149592),(1, 3110149592)],[3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3753247832290,0,25688158309225,[(1, 3110149592)],[5,7,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3751692757494,0,25683493084837,[(5, 4665224388),(3, 4665224388)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4734454713851,0,29614540910265,[(3, -2943620644683)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4732899639055,0,29608320611081,[(11, 6220299184),(7, -3924827526244)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3751692757494,0,29652904349601,[(5, 4665224388)],[21,23,31,63,95,127,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3987311960501,0,30595381161629,[(21, -942476812028),(7, -942476812028)],[23,31,63,95,127,151,159,191,223,255,407,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4968518842062,0,35501415569434,[(23, -4906034407805),(15, -1178096015035)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,986007625781,0,10873860544711,[(15, 18734460066370)],[47,63,111,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1221626828788,0,13020063489790,[(47, -1413715218042),(31, 22481352079644)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨13,4237586189821,0,30381776854155,[(11, 1987474096120)],[75,79,95,111,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,4236031115025,0,30374001480175,[(75, 7775373980),(15, 2484342620150)],[79,95,111,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨15,4471650318032,0,35770227914498,[(79, -1413715218042),(31, 2981211144180)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨16,489139101751,0,7892649400531,[(79, 22481352079644),(47, 2981211144180)],[111,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,724758304758,0,9541983821580,[(111, -1649334421049),(95, 26228244092918),(63, 3478079668210)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,7006471039259,0,50042008952631,[(23, -15095795393790)],[151,159,191,223,255,407,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,7987677920820,0,60651399877316,[(151, -5887241289366),(31, -18114954472548)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,4240785907546,0,34423155784398,[(159, 26228244092918),(63, -21134113551306)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,7490809396790,0,63670392557836,[(159, 3478079668210),(95, -21134113551306)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,3743917383516,0,33695256451644,[(223, 29975136106192),(191, 3974948192240),(127, -24153272630064)],[255,511]⟩])) (HAppend.hAppend (List.replicate 151 (default : Site)) (HAppend.hAppend [⟨23,3262553655743,0,27578504651535,[(151, 22463504301096)],[407,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4243760537304,0,34446952822462,[(407, -6868448170927),(159, 26207421684612)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,496868524030,0,4471816716270,[(415, 29975136106192),(191, 29951339068128)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,3746892013274,0,33722028119466,[(415, 3974948192240),(223, 29951339068128)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 33722028119466),(447, 4471816716270),(255, 33695256451644)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,407,415,447,479]⟩
def initial : Sparse.Cells := [(27, 188, 310595133530416),(26, 46, -1266090044669453),(25, 44, -214234454793203),(24, 17, -555875640030555),(23, 4, -114797771553296),(22, 98, -3259188728279356),(21, 29, -1646377356882690),(20, 27, -976622283407368),(19, 13, -754300557693507),(18, 4, -204651788757680),(17, 42, -598354185796658),(16, 12, -180349866327170),(15, 16, -599146018055017),(14, 7, -253015698300912),(13, 2, -72170973513106),(12, 14, -267411309203511),(11, 5, -99609688304666),(10, 9, -363065213525431),(9, 4, -144268607182520),(8, 1, -35124674983602),(7, 5, -193281988636516),(6, 2, -76145921705346),(5, 3, -105374024950806),(4, 1, -35129340207990),(3, 2, -70258680415980),(2, 1, -35132450357582),(1, 1, -35132450357582),(0, 1, -35134005432378)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,19,[]⟩,⟨5,18,[]⟩,⟨7,16,[]⟩,⟨11,16,[]⟩,⟨15,14,[]⟩,⟨21,6,[]⟩]
def batchB006 : List Choice := [⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,14,[]⟩,⟨63,4,[]⟩,⟨75,7,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R09192

namespace NOTTKernel.R09192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09192

namespace NOTTKernel.R09192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09192

namespace NOTTKernel.R09192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09192

namespace NOTTKernel.R09192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09192

namespace NOTTKernel.R09192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09192

namespace NOTTKernel.R09192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R09192

namespace NOTTKernel.R09192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,23,151],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09192
