import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,63,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10066772495494,[],[[25750731549770000,7,4,5],[25511892656100000,3,6,7,6],[35849039592310000,7,7,8],[7169807918462000000,32,8,500,4721,9442,3],[74191661660000000,1,0],[74191661660000000,1,1],[74191661660000000,1,2],[74191661660000000,1,3],[74191661660000000,1,4],[74191661660000000,1,5],[74191661660000000,1,6],[74191661660000000,1,7],[74191661660000000,1,8]]⟩
def wire : List Int := (([9,7,-29868272886777,27,0,0,0,3651676454722,0,0,1,1,0,3644257288556,0,1,0,7419166166,2,1,0,3644257288556,0,1,0,7419166166,3,2,1,3636838122390,0,2,2,14838332332,1,14838332332,5,2,1,3636838122390,0,1,1,14838332332,7,3,1,4520446835291] ++ ([0,2,5,-2650826138703,3,-2650826138703,15,4,1,5176788161966,0,1,7,-2625365306700,31,5,1,1954261408154,0,1,15,16112633769060,47,5,1,7744442150777,0,1,15,-12838269944055,63,6,1,4521915396965,0,2,47,19335160522872,31,-15405923932866,79,5,1,4890524009069,0,1,15,1431320764485] ++ [95,6,1,1667997255257,0,2,79,19335160522872,31,1717584917382,111,6,1,7458177997880,0,2,79,-15405923932866,47,1717584917382,127,7,1,4235651244068,0,3,111,22557687276684,95,-17973577921677,63,2003849070279,191,7,1,293683319063,0,1,63,29597624545314,255,8,1,7419166166,0,2,191,2290113223176])) ++ ([127,33825856623216,263,4,1,4513027669125,0,1,7,29676664664,271,5,1,5169368995800,0,2,263,-3281706633375,15,37095830830,287,6,1,1946842241988,0,2,271,19335160522872,31,44514996996,303,6,1,7737022984611,0,2,271,-15405923932866,47,44514996996,319,7,1,4514496230799,0,3,303,22557687276684] ++ ([287,-17973577921677,63,51934163162,335,6,1,4883104842903,0,2,271,1717584917382,79,44514996996,351,7,1,1660578089091,0,3,335,22557687276684,287,2003849070279,95,51934163162,367,7,1,7450758831714,0,3,335,-17973577921677,303,2003849070279,111,51934163162,383,8,1,4228232077902,0,4,367,25780214030496,351,-20541231910488] ++ [319,2290113223176,127,59353329328,447,8,1,286264152897,0,2,319,33825856623216,191,59353329328,511,9,1,0,0,3,447,2576377376073,383,38054088701118,255,66772495494])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,263,271,287,303,319,335,351,367,383,447,511],27,511,-29868272886777,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3651676454722,0,27407286153273,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,263,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,3644257288556,0,27399866987107,[(0, 7419166166)],[1,3,5,7,15,31,47,63,79,95,111,127,191,255,263,271,287,303,319,335,351,367,383,447,511]⟩] [⟨2,3644257288556,0,27399866987107,[(0, 7419166166)],[2,3,7,15,31,47,63,79,95,111,127,191,255,263,271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend [⟨3,3636838122390,0,27385028654775,[(2, 14838332332),(1, 14838332332)],[3,7,15,31,47,63,79,95,111,127,191,255,263,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3636838122390,0,27385028654775,[(1, 14838332332)],[5,7,15,31,47,63,79,95,111,127,191,255,263,271,287,303,319,335,351,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4520446835291,0,30035854793478,[(5, -2650826138703),(3, -2650826138703)],[7,15,31,47,63,79,95,111,127,191,255,263,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,5176788161966,0,32661220100178,[(7, -2625365306700)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,1954261408154,0,16548586331118,[(15, 16112633769060)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,7744442150777,0,51289670786856,[(15, -12838269944055)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,4521915396965,0,31954510263984,[(47, 19335160522872),(31, -15405923932866)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4890524009069,0,35254211719905,[(15, 1431320764485)],[79,95,111,127,255,335,351,367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,1667997255257,0,15919051197033,[(79, 19335160522872),(31, 1717584917382)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,7458177997880,0,56450316395394,[(79, -15405923932866),(47, 1717584917382)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,4235651244068,0,33892629118710,[(111, 22557687276684),(95, -17973577921677),(63, 2003849070279)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,293683319063,0,2356885718670,[(63, 29597624545314)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,7419166166,0,66772495494,[(191, 2290113223176),(127, 33825856623216)],[255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,4513027669125,0,34482109967109,[(7, 29676664664)],[263,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,5169368995800,0,37763816600484,[(263, -3281706633375),(15, 37095830830)],[271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,1946842241988,0,18428656077612,[(271, 19335160522872),(31, 44514996996)],[287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,7737022984611,0,58959921275973,[(271, -15405923932866),(47, 44514996996)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4514496230799,0,36402233999289,[(303, 22557687276684),(287, -17973577921677),(63, 51934163162)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,4883104842903,0,40070544067314,[(271, 1717584917382),(79, 44514996996)],[335,351,367,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,1660578089091,0,17512856790630,[(335, 22557687276684),(287, 2003849070279),(95, 51934163162)],[351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,7450758831714,0,63834302731614,[(335, -17973577921677),(303, 2003849070279),(111, 51934163162)],[367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,4228232077902,0,38054088701118,[(367, 25780214030496),(351, -20541231910488),(319, 2290113223176),(127, 59353329328)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,286264152897,0,2576377376073,[(319, 33825856623216),(191, 59353329328)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 2576377376073),(383, 38054088701118),(255, 66772495494)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,191,255,263,271,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(26, 144, 1025517835391283),(25, 30, 51014600868618),(24, 90, -2609771079950478),(23, 24, -1181255987913864),(22, 24, -330099418748283),(21, 9, -303135551207946),(20, 24, -749625385579359),(19, 9, -448685376435054),(18, 9, -153386158561281),(17, 6, -212501947495635),(16, 3, -97401494586954),(15, 24, 80512470198477),(14, 6, -11536692485175),(13, 18, -530556935873292),(12, 6, -286019105587254),(11, 6, -94943141080695),(10, 3, -101072658207591),(9, 6, -189122439757059),(8, 3, -143881430333211),(7, 3, -57028719193866),(6, 3, -105366620501046),(5, 3, -97490524580946),(4, 1, -29846015388279),(3, 2, -59692030776558),(2, 1, -29860853720611),(1, 1, -29860853720611),(0, 1, -29868272886777)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10588

namespace NOTTKernel.R10588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10588

namespace NOTTKernel.R10588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10588

namespace NOTTKernel.R10588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10588

namespace NOTTKernel.R10588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10588

namespace NOTTKernel.R10588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10588

namespace NOTTKernel.R10588
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,63,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10588
