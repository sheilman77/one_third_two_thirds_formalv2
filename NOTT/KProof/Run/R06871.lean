import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,39],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028392058840,[],[[236388633741000000,4,3,4],[38180568312950000,7,4,5],[1096984388157000000000,5,5,7],[136053622156900000000,25,7,20,173],[35490073550000000,1,0],[35490073550000000,1,1],[35490073550000000,1,2],[35490073550000000,1,3],[35490073550000000,1,4],[35490073550000000,1,5],[35490073550000000,1,6],[35490073550000000,1,7]]⟩
def wire : List Int := (([8,1,-21512353078010,27,0,0,0,2749464501975,0,0,1,1,1,2745915494620,0,1,0,3549007355,2,1,1,2745915494620,0,1,0,3549007355,3,2,1,2914457412629,0,2,2,-337083836018,1,-337083836018,5,2,1,4960419826205,0,1,1,-4429008663170,7,3,1,5128961744214] ++ ([0,2,5,-505625754027,3,-6643512994755,11,3,1,374931142501,0,1,3,7618578810384,15,4,1,2589435474086,0,2,11,-8858017326340,7,10158105080512,21,3,1,2381631374184,0,1,5,7736365356063,23,4,1,2550173292193,0,2,21,-674167672036,7,10315153808084,31,5,1,10647022065,0,2] ++ [23,12697631350640,15,12893942260105,37,3,1,6580958873831,0,1,5,-4861617142878,39,4,1,6749500791840,0,2,37,-674167672036,7,-6482156190504,47,5,1,4209974521712,0,2,39,12697631350640,15,-8102695238130,53,4,1,4002170421810,0,2,37,10315153808084,21,-6482156190504,55,5,1,4170712339819,0,3])) ++ ([53,-842709590045,39,12893942260105,23,-8102695238130,63,6,1,1631186069691,0,3,55,15237157620768,47,15472730712126,31,-9723234285756,79,5,1,2585886466731,0,1,15,17745036775,95,6,1,7098014710,0,2,79,15472730712126,31,21294044130,111,6,1,4206425514357,0,2,79,-9723234285756,47,21294044130,127,7] ++ ([1,1627637062336,0,3,111,18051519164147,95,-11343773333382,63,24843051485,167,5,1,5121863729504,0,1,39,8138185311680,175,6,1,2582337459376,0,2,167,15237157620768,47,9765822374016,183,6,1,2543075277483,0,2,167,15472730712126,55,9765822374016,191,7,1,3549007355,0,3,183,17776683890896,175,18051519164147] ++ [63,11393459436352,239,7,1,2578788452021,0,2,175,24843051485,111,11393459436352,255,8,1,0,0,3,239,20630307616168,191,28392058840,127,13021096498688])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,167,175,183,191,239,255],27,255,-21512353078010,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2749464501975,0,13019586124922,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,2745915494620,0,13016037117567,[(0, 3549007355)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,167,175,183,191,239,255]⟩] [⟨2,2745915494620,0,13016037117567,[(0, 3549007355)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend [⟨3,2914457412629,0,13353120953585,[(2, -337083836018),(1, -337083836018)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4960419826205,0,21458446244103,[(1, -4429008663170)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5128961744214,0,24711402368160,[(5, -505625754027),(3, -6643512994755)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,374931142501,0,5734542143201,[(3, 7618578810384)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2589435474086,0,14592559469541,[(11, -8858017326340),(7, 10158105080512)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2381631374184,0,13722080888040,[(5, 7736365356063)],[21,23,31,53,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2550173292193,0,14396248560076,[(21, -674167672036),(7, 10315153808084)],[23,31,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,10647022065,0,1698617209436,[(23, 12697631350640),(15, 12893942260105)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,6580958873831,0,36131453333999,[(5, -4861617142878)],[37,39,47,53,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6749500791840,0,39552951376065,[(37, -674167672036),(7, -6482156190504)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4209974521712,0,26894582207318,[(39, 12697631350640),(15, -8102695238130)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4002170421810,0,25816299525915,[(37, 10315153808084),(21, -6482156190504)],[53,55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,4170712339819,0,26659009115960,[(53, -842709590045),(39, 12893942260105),(23, -8102695238130)],[55,63,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1631186069691,0,11421851495192,[(55, 15237157620768),(47, 15472730712126),(31, -9723234285756)],[63,127,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,2585886466731,0,17150053877432,[(15, 17745036775)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,7098014710,0,1677323165306,[(79, 15472730712126),(31, 21294044130)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,4206425514357,0,31072615662835,[(79, -9723234285756),(47, 21294044130)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1627637062336,0,13021096498688,[(111, 18051519164147),(95, -11343773333382),(63, 24843051485)],[127,255]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨21,5121863729504,0,33277806661862,[(39, 8138185311680)],[167,175,183,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,2582337459376,0,18079911222987,[(167, 15237157620768),(47, 9765822374016)],[175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,2543075277483,0,17805075949736,[(167, 15472730712126),(55, 9765822374016)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3549007355,0,28392058840,[(183, 17776683890896),(175, 18051519164147),(63, 11393459436352)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,2578788452021,0,20630307616168,[(175, 24843051485),(111, 11393459436352)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 20630307616168),(191, 28392058840),(127, 13021096498688)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(26, 138, 383585945068877),(25, 27, -386939189465913),(24, 55, 143143852571590),(23, 14, -175623429631863),(22, 13, -176132368408502),(21, 4, -101789565164239),(20, 56, -660379990836064),(19, 14, -370638212835644),(18, 14, -76685287860354),(17, 5, -99029852710555),(16, 28, -307660537212356),(15, 10, -233383011056288),(14, 2, -45167879636885),(13, 9, -223183835093479),(12, 4, -134342306410959),(11, 1, -30799429876703),(10, 9, -55210735107599),(9, 4, -71352393916254),(8, 1, -18201447377762),(7, 5, -99118577894430),(6, 2, -28454618192578),(5, 3, -83422240290708),(4, 1, -25937812733825),(3, 2, -43691775813346),(2, 1, -21508804070655),(1, 1, -21508804070655),(0, 1, -21512353078010)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,30,[]⟩,⟨2,30,[]⟩,⟨3,22,[]⟩]
def batchB003 : List Choice := [⟨5,17,[]⟩,⟨7,11,[]⟩,⟨11,20,[]⟩,⟨15,10,[]⟩,⟨21,13,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB016 : List Choice := [⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB016))⟩
end NOTTKernel.R06871

namespace NOTTKernel.R06871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06871

namespace NOTTKernel.R06871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06871

namespace NOTTKernel.R06871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06871

namespace NOTTKernel.R06871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06871

namespace NOTTKernel.R06871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06871

namespace NOTTKernel.R06871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06871

namespace NOTTKernel.R06871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB016))
end NOTTKernel.R06871

namespace NOTTKernel.R06871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,39],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06871
