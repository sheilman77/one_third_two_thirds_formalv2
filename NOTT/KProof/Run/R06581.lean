import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,31,63,11],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007008306101,[],[[153761789825500000,4,1,2],[28199916832050000,7,2,3],[64923507758000000,4,6,7],[21731636577540000,7,7,8],[2819991683205000000,27,9418],[7787006780000000,1,0],[7787006780000000,1,1],[7787006780000000,1,2],[7787006780000000,1,3],[7787006780000000,1,4],[7787006780000000,1,5],[7787006780000000,1,6],[7787006780000000,1,7],[7787006780000000,1,8]]⟩
def wire : List Int := (([9,6,-23636647695188,25,0,0,0,2938938572296,-16919950099230,0,1,1,0,3751007387472,-16919950099230,1,0,-812068815176,2,1,1,1288603390371,0,1,0,1650335181925,3,2,1,2100672205547,0,2,2,-1624137630352,1,3300670363850,5,2,1,1655007385991,-16919950099230,1,1,4192000002962,7,3,1,4672204066] ++ [0,2,5,4951005545775,3,6288000004443,9,2,1,6570220369999,-16919950099230,1,1,-5638425965054,11,3,1,5460025015209,0,2,9,3330586064370,3,-10078058428986,13,3,1,4474220368518,-16919950099230,2,9,6288000004443,5,-8457638947581,15,4,1,3364025013728,0,3,13,4440781419160,11,8384000005924,7,-13437411238648,23,4]) ++ ([1,3893503388,0,1,7,3114802712,31,5,1,3410510626698,0,2,23,-17033085616550,15,-232428064850,63,6,1,3456996239668,0,1,31,-278913677820,95,6,1,2713232534793,0,1,31,4183668551430,127,7,1,2759718147763,0,2,95,-325399290790,63,4880946643335,191,7,1,1344884818034,0,1] ++ ([63,14784779951438,255,8,1,647606726129,0,2,191,5578224735240,127,16896891373072,267,4,1,4812418289080,0,1,11,2590426904516,271,5,1,2716418287599,0,2,267,10480000007405,15,3238033630645,287,6,1,2762903900569,0,2,271,-278913677820,31,3885640356774,319,7,1,2809389513539,0,2,287,-325399290790] ++ [63,4533247082903,351,7,1,2065625808664,0,2,287,4880946643335,95,4533247082903,383,8,1,2112111421634,0,3,351,-371884903760,319,5578224735240,127,5180853809032,447,8,1,697278091905,0,2,319,16896891373072,191,5180853809032,511,9,1,0,0,3,447,6275502827145,383,19009002794706,255,5828460535161])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,267,271,287,319,351,383,447,511],25,511,-23636647695188,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2938938572296,-16919950099230,15196778286197,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩] [⟨1,3751007387472,-16919950099230,18025586278918,[(0, -812068815176)],[1,3,5,7,9,11,13,15,23,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,1288603390371,0,13546443104272,[(0, 1650335181925)],[2,3,7,11,15,23,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,2100672205547,0,15170580734624,[(2, -1624137630352),(1, 3300670363850)],[3,7,11,15,23,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1655007385991,-16919950099230,13833586275956,[(1, 4192000002962)],[5,7,13,15,23,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4672204066,0,8882580730181,[(5, 4951005545775),(3, 6288000004443)],[7,15,23,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,6570220369999,-16919950099230,36408904902772,[(1, -5638425965054)],[9,11,13,15,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5460025015209,0,34064123485093,[(9, 3330586064370),(3, -10078058428986)],[11,15,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4474220368518,-16919950099230,30120904898329,[(9, 6288000004443),(5, -8457638947581)],[13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3364025013728,0,25680123479169,[(13, 4440781419160),(11, 8384000005924),(7, -13437411238648)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,3893503388,0,8879465927469,[(7, 3114802712)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3410510626698,0,25912551544019,[(23, -17033085616550),(15, -232428064850)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨12,3456996239668,0,26191465221839,[(31, -278913677820)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2713232534793,0,22399952617443,[(31, 4183668551430)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,2759718147763,0,22725351908233,[(95, -325399290790),(63, 4880946643335)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,1344884818034,0,11406685270401,[(63, 14784779951438)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,647606726129,0,5828460535161,[(191, 5578224735240),(127, 16896891373072)],[255,511]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨17,4812418289080,0,33048081239012,[(11, 2590426904516)],[267,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,2716418287599,0,22568081231607,[(267, 10480000007405),(15, 3238033630645)],[271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,2762903900569,0,22846994909427,[(271, -278913677820),(31, 3885640356774)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,2809389513539,0,23172394200217,[(287, -325399290790),(63, 4533247082903)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,2065625808664,0,18637117890946,[(287, 4880946643335),(95, 4533247082903)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,2112111421634,0,19009002794706,[(351, -371884903760),(319, 5578224735240),(127, 5180853809032)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,697278091905,0,6275502827145,[(319, 16896891373072),(191, 5180853809032)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 6275502827145),(383, 19009002794706),(255, 5828460535161)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,267,271,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(24, 165, 127352233790583),(23, 44, -266210221991541),(22, 88, -1538243778626385),(21, 33, -578344453348554),(20, 33, -741972468421054),(19, 22, -483222261688574),(18, 11, -224507165366055),(17, 3, -83899888845601),(16, 33, -209447333580312),(15, 11, -138824560781215),(14, 22, -503714855094321),(13, 11, -252368735725283),(12, 11, -301457140247033),(11, 11, -298389089791013),(10, 3, -47478862834734),(9, 8, -197951545587829),(8, 2, -86353398124418),(7, 3, -91671169559149),(6, 1, -47007092574648),(5, 3, -47488207242870),(4, 1, -37176666606632),(3, 2, -44758496290129),(2, 1, -21986312513263),(1, 1, -41368666609594),(0, 1, -40556597794418)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,27,[]⟩,⟨3,13,[]⟩,⟨5,22,[]⟩,⟨7,4,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06581

namespace NOTTKernel.R06581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06581

namespace NOTTKernel.R06581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06581

namespace NOTTKernel.R06581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06581

namespace NOTTKernel.R06581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06581

namespace NOTTKernel.R06581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06581

namespace NOTTKernel.R06581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,31,63,11],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06581
