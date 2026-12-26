import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,47,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014208288624,[],[[452476892765400000,4,4,5],[54752310723460000000,32,8,100,953,9530,5],[15786987360000000,1,0],[15786987360000000,1,1],[15786987360000000,1,2],[15786987360000000,1,3],[15786987360000000,1,4],[15786987360000000,1,5],[15786987360000000,1,6],[15786987360000000,1,7],[15786987360000000,1,8]]⟩
def wire : List Int := (([9,7,-50509634209156,22,0,0,0,5489439360968,0,0,1,1,0,5487860662232,0,1,0,1578698736,2,1,0,5487860662232,0,1,0,1578698736,3,2,1,5486281963496,0,2,2,3157397472,1,3157397472,5,2,1,5815685141430,0,1,1,-655648958396,7,3,1,5814106442694] ++ [0,2,5,4736096208,3,-983473437594,11,3,1,5484703264760,0,1,3,4736096208,15,4,1,6141930921892,0,2,11,-2628910628528,7,-1311297916792,21,3,1,959934337107,0,1,5,14567252412969,23,4,1,958355638371,0,2,21,6314794944,7,19423003217292,31,5,1,1286180117569,0,2]) ++ ([23,-1639122395990,15,24278754021615,47,5,1,10335717972877,0,1,15,-20968935254925,63,6,1,5479967168554,0,2,47,29134504825938,31,-25162722305910,79,5,1,6140352223156,0,1,15,7893493680,95,6,1,1284601418833,0,2,79,29134504825938,31,9472192416,111,6,1,10334139274141,0,2,79,-25162722305910] ++ ([47,9472192416,127,7,1,5478388469818,0,3,111,33990255630261,95,-29356509356895,63,11050891152,175,6,1,10334139274141,0,1,47,9472192416,191,7,1,5478388469818,0,2,175,33990255630261,63,11050891152,239,7,1,10332560575405,0,2,175,11050891152,111,11050891152,255,8,1,5476809771082,0,3] ++ [239,38846006434584,191,12629589888,127,12629589888,511,9,1,0,0,1,255,49291287939738])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,511],22,511,-50509634209156,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5489439360968,0,32237254917410,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩] [⟨1,5487860662232,0,32235676218674,[(0, 1578698736)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩]) (HAppend.hAppend [⟨2,5487860662232,0,36760445146327,[(0, 1578698736)],[2,3,7,11,15,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩] (HAppend.hAppend [⟨3,5486281963496,0,36757287748855,[(2, 3157397472),(1, 3157397472)],[3,7,11,15,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5815685141430,0,32891325177070,[(1, -655648958396)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5814106442694,0,37740761186449,[(5, 4736096208),(3, -983473437594)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5484703264760,0,41606723758234,[(3, 4736096208)],[11,15,31,47,63,79,95,111,127,175,191,239,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6141930921892,0,44235634386762,[(11, -2628910628528),(7, -1311297916792)],[15,31,47,63,79,95,111,127,175,191,239,255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,959934337107,0,18324072764101,[(5, 14567252412969)],[21,23,31,63,95,127,191,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,958355638371,0,18317757969157,[(21, 6314794944),(7, 19423003217292)],[23,31,63,95,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,1286180117569,0,19956880365147,[(23, -1639122395990),(15, 24278754021615)],[31,63,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,10335717972877,0,78449473246716,[(15, -20968935254925)],[47,63,111,127,175,191,239,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5479967168554,0,49314968420778,[(47, 29134504825938),(31, -25162722305910)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,6140352223156,0,49081912998669,[(15, 7893493680)],[79,95,111,127,239,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,1284601418833,0,19947408172731,[(79, 29134504825938),(31, 9472192416)],[95,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,10334139274141,0,83294173159887,[(79, -25162722305910),(47, 9472192416)],[111,127,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5478388469818,0,49303917529626,[(111, 33990255630261),(95, -29356509356895),(63, 11050891152)],[127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨17,10334139274141,0,83294173159887,[(47, 9472192416)],[175,191,239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,5478388469818,0,49303917529626,[(175, 33990255630261),(63, 11050891152)],[191,255,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,10332560575405,0,88137294374322,[(175, 11050891152),(111, 11050891152)],[239,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,5476809771082,0,49291287939738,[(239, 38846006434584),(191, 12629589888),(127, 12629589888)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨21,0,0,0,[(255, 49291287939738)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255]⟩
def initial : Sparse.Cells := [(21, 72, 110715310890477),(20, 72, -3438257420770659),(19, 15, -1128186262862772),(18, 19, -930930787685653),(17, 5, -369125065827149),(16, 38, -1962550353364610),(15, 10, -759226960402903),(14, 14, -400477818257978),(13, 5, -264288283046204),(12, 14, -731911712485937),(11, 5, -369172426789229),(10, 9, -281947309073208),(9, 4, -132456839082719),(8, 1, -36596452055847),(7, 5, -264327750514604),(6, 2, -101000324033480),(5, 3, -154135711473692),(4, 1, -51163704468816),(3, 2, -101009796225896),(2, 1, -50508055510420),(1, 1, -50508055510420),(0, 1, -50509634209156)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,18,[]⟩,⟨5,38,[]⟩,⟨7,15,[]⟩,⟨11,7,[]⟩,⟨15,6,[]⟩]
def batchB005 : List Choice := [⟨21,31,[]⟩,⟨23,15,[]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R09318

namespace NOTTKernel.R09318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09318

namespace NOTTKernel.R09318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09318

namespace NOTTKernel.R09318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09318

namespace NOTTKernel.R09318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09318

namespace NOTTKernel.R09318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09318

namespace NOTTKernel.R09318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R09318

namespace NOTTKernel.R09318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,47,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09318
