import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,13,9],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017231398897,[],[[713808085988400000,0,2,3],[54340705953700000,0,4,5],[37718927102200000,4,1,2],[6728672657510000,7,2,3],[5955882780540000,7,5,6],[33643363287550000000,25,6,20,157],[24616284140000000,1,0],[24616284140000000,1,1],[24616284140000000,1,2],[24616284140000000,1,3],[24616284140000000,1,4],[24616284140000000,1,5],[24616284140000000,1,6]]⟩
def wire : List Int := (([7,4,-7368405991048,26,0,0,0,717558043576,0,0,1,1,1,909796952996,0,1,0,-192238909420,2,1,1,310447765210,0,1,0,407110278366,3,2,1,502686674630,0,2,2,-384477818840,1,814220556732,5,2,1,416956792021,0,1,1,985680321950,7,3,1,9846513655] ++ ([0,2,5,1221330835098,3,1478520482925,9,2,1,1728236056844,0,1,1,5501202652188,11,3,1,1321125778478,0,2,9,1221330835098,3,4682763548340,13,3,1,1235395895869,0,2,9,1478520482925,5,-2455317311544,15,4,1,828285617503,0,3,13,1628441113464,11,1971360643900,7,-3273756415392,19,3] ++ [1,500225046216,0,1,3,7384885242,23,4,1,7384885241,0,2,19,1971360643900,7,9846513656,27,4,1,1318664150064,0,2,19,3864324444492,11,9846513656,31,5,1,825823989089,0,3,27,2464200804875,23,-4092195519240,15,12308142070,45,4,1,489312522891,0,1,13,3527740551449,47,5])) ++ ([1,82202244525,0,2,45,2035551391830,15,4273823924427,63,6,1,79740616111,0,2,47,14769770484,31,4476500237868,73,3,1,1648495440733,0,1,9,239221848333,75,4,1,1241385162367,0,2,73,1628441113464,11,318962464444,77,4,1,1155655279758,0,2,73,1971360643900,13,318962464444,79,5] ++ ([1,748545001392,0,3,77,2035551391830,75,2464200804875,15,398703080555,91,5,1,1238923533953,0,2,75,12308142070,27,398703080555,95,6,1,746083372978,0,3,91,2957040965850,79,14769770484,31,478443696666,109,5,1,409571906780,0,2,77,4273823924427,45,398703080555,111,6,1,2461628414,0,3] ++ [109,2442661670196,79,5019907297405,47,478443696666,127,7,1,0,0,3,111,17231398898,95,5222583610846,63,558184312777])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,73,75,77,79,91,95,109,111,127],26,127,-7368405991048,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,717558043576,0,2453488487512,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,73,75,77,79,91,95,109,111,127]⟩] (HAppend.hAppend [⟨1,909796952996,0,3159346702109,[(0, -192238909420)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,73,75,77,79,91,95,109,111,127]⟩] [⟨2,310447765210,0,2046378209146,[(0, 407110278366)],[2,3,7,11,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩])) (HAppend.hAppend [⟨3,502686674630,0,2430856027986,[(2, -384477818840),(1, 814220556732)],[3,7,11,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,416956792021,0,2173666380159,[(1, 985680321950)],[5,7,13,15,23,31,45,47,63,77,79,95,109,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,9846513655,0,952335545061,[(5, 1221330835098),(3, 1478520482925)],[7,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1728236056844,0,7537487521768,[(1, 5501202652188)],[9,11,13,15,27,31,45,47,63,73,75,77,79,91,95,109,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1321125778478,0,6740859663891,[(9, 1221330835098),(3, 4682763548340)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1235395895869,0,6058967038843,[(9, 1478520482925),(5, -2455317311544)],[13,15,31,45,47,63,77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,828285617503,0,4769499019991,[(13, 1628441113464),(11, 1971360643900),(7, -3273756415392)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,500225046216,0,2913849675305,[(3, 7384885242)],[19,23,27,31,63,91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,7384885241,0,942489031405,[(19, 1971360643900),(7, 9846513656)],[23,31,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,1318664150064,0,7498885355520,[(19, 3864324444492),(11, 9846513656)],[27,31,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,825823989089,0,5034684550645,[(27, 2464200804875),(23, -4092195519240),(15, 12308142070)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨14,489312522891,0,2531226487394,[(13, 3527740551449)],[45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,82202244525,0,495675095564,[(45, 2035551391830),(15, 4273823924427)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,79740616111,0,558184312777,[(47, 14769770484),(31, 4476500237868)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨17,1648495440733,0,8705077637421,[(9, 239221848333)],[73,75,77,79,91,95,109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,1241385162367,0,7501339501178,[(73, 1628441113464),(11, 318962464444)],[75,79,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,1155655279758,0,6733716993521,[(73, 1971360643900),(13, 318962464444)],[77,79,95,109,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,748545001392,0,5037138696303,[(77, 2035551391830),(75, 2464200804875),(15, 398703080555)],[79,95,111,127]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨21,1238923533953,0,8179624576696,[(75, 12308142070),(27, 398703080555)],[91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,746083372978,0,5222583610846,[(91, 2957040965850),(79, 14769770484),(31, 478443696666)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨23,409571906780,0,2459893069094,[(77, 4273823924427),(45, 398703080555)],[109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨24,2461628414,0,17231398898,[(109, 2442661670196),(79, 5019907297405),(47, 478443696666)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(111, 17231398898),(95, 5222583610846),(63, 558184312777)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,73,75,77,79,91,95,109,111]⟩
def initial : Sparse.Cells := [(25, 100, 227107658064483),(24, 30, 71144449601405),(23, 5, 2241016899296),(22, 42, -84812428124384),(21, 9, -14640947980438),(20, 15, -26783812115610),(19, 3, -8822138482576),(18, 4, -4799674084911),(17, 1, -1820220399947),(16, 28, 5281022207234),(15, 10, 3390890039004),(14, 2, -2555722552519),(13, 18, -78834569818234),(12, 5, -11884021866582),(11, 5, -26593957928834),(10, 2, -14077428104774),(9, 8, -32315081587553),(8, 2, -9611203655417),(7, 3, -5564782191760),(6, 1, -2059442248280),(5, 3, -16488790652828),(4, 1, -6574964578518),(3, 2, -14092197875258),(2, 1, -6961295712682),(1, 1, -7560644900468),(0, 1, -7368405991048)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,63,[]⟩]
def batchB001 : List Choice := [⟨2,51,[]⟩,⟨3,24,[]⟩]
def batchB003 : List Choice := [⟨5,28,[25]⟩,⟨7,16,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,6,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R00699

namespace NOTTKernel.R00699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00699

namespace NOTTKernel.R00699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00699

namespace NOTTKernel.R00699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00699

namespace NOTTKernel.R00699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00699

namespace NOTTKernel.R00699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00699

namespace NOTTKernel.R00699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00699

namespace NOTTKernel.R00699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R00699

namespace NOTTKernel.R00699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,13,9],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00699
