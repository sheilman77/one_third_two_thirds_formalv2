import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,13,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020019886096,[],[[50000000000000000,7,2,3],[2397269696970000000000,5,3,5],[130136515151500000000,25,6,20,157],[28599837280000000,1,0],[28599837280000000,1,1],[28599837280000000,1,2],[28599837280000000,1,3],[28599837280000000,1,4],[28599837280000000,1,5],[28599837280000000,1,6]]⟩
def wire : List Int := (([7,4,-18872989478281,19,0,0,0,2622750189126,0,0,1,1,1,6259909902368,0,1,0,-3637159713242,2,1,1,2619890205398,0,1,0,2859983728,3,2,1,6257049918640,0,2,2,-7274319426484,1,5719967456,5,2,1,14299918640,0,1,1,12491219967456,7,3,1,11439934912] ++ [0,2,5,8579951184,3,18736829951184,9,2,1,6462510524700,0,1,1,-405201244664,11,3,1,6459650540972,0,2,9,8579951184,3,-607801866996,13,3,1,216900540972,0,2,9,18736829951184,5,-607801866996,15,4,1,214040557244,0,3,13,11439934912,11,24982439934912,7,-810402489328,18,2]) ++ ([1,2617030221670,0,1,2,5719967456,19,3,1,6254189934912,0,2,18,-10911479139726,3,8579951184,23,4,1,8579951184,0,2,19,24982439934912,7,11439934912,27,4,1,6456790557244,0,2,19,-810402489328,11,11439934912,31,5,1,211180573516,0,3,27,31228049918640,23,-1013003111660,15,14299918640] ++ [45,4,1,2611310254214,0,1,13,-9577638852968,47,5,1,2608450270486,0,2,45,14299918640,15,-11972048566210,63,6,1,2605590286758,0,2,47,17159902368,31,-14366458279452,127,7,1,0,0,1,63,18239132007306]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,127],19,127,-18872989478281,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2622750189126,0,11733750756504,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,127]⟩] [⟨1,6259909902368,0,15370910469746,[(0, -3637159713242)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,127]⟩]) (HAppend.hAppend [⟨2,2619890205398,0,14333621075806,[(0, 2859983728)],[2,3,7,11,15,18,19,23,27,31,47,63,127]⟩] [⟨3,6257049918640,0,21607940502290,[(2, -7274319426484),(1, 5719967456)],[3,7,11,15,19,23,27,31,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,14299918640,0,2879690502290,[(1, 12491219967456)],[5,7,13,15,23,31,45,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,11439934912,0,2871110551106,[(5, 8579951184),(3, 18736829951184)],[7,15,23,31,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,6462510524700,0,22635243532590,[(1, -405201244664)],[9,11,13,15,27,31,45,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6459650540972,0,28869413581406,[(9, 8579951184),(3, -607801866996)],[11,15,27,31,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,216900540972,0,3898413581406,[(9, 18736829951184),(5, -607801866996)],[13,15,31,45,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,214040557244,0,3886973646494,[(13, 11439934912),(11, 24982439934912),(7, -810402489328)],[15,31,47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,2617030221670,0,16930631411380,[(2, 5719967456)],[18,19,23,27,31,63,127]⟩]) (HAppend.hAppend [⟨11,6254189934912,0,27842110551106,[(18, -10911479139726),(3, 8579951184)],[19,23,27,31,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,8579951184,0,2859670616194,[(19, 24982439934912),(7, 11439934912)],[23,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,6456790557244,0,35100723646494,[(19, -810402489328),(11, 11439934912)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,211180573516,0,3872673727854,[(27, 31228049918640),(23, -1013003111660),(15, 14299918640)],[31,63,127]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨15,2611310254214,0,18270591828314,[(13, -9577638852968)],[45,47,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2608450270486,0,18256291909674,[(45, 14299918640),(15, -11972048566210)],[47,63,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,2605590286758,0,18239132007306,[(47, 17159902368),(31, -14366458279452)],[63,127]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(63, 18239132007306)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63]⟩
def initial : Sparse.Cells := [(18, 30, 61079315619390),(17, 30, -486094644599790),(16, 10, -165931397223610),(15, 2, -33960529282002),(14, 20, -33005680810820),(13, 6, -153575746936906),(12, 6, -24611534815706),(11, 3, -78407606909559),(10, 1, -18864409527097),(9, 8, -36223079249208),(8, 2, -14805251576066),(7, 3, -72771252364099),(6, 1, -22915350436187),(5, 3, -21185567515619),(4, 1, -10018929224067),(3, 2, -48648878145104),(2, 1, -18870129494553),(1, 1, -22510149191523),(0, 1, -18872989478281)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,49,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩]
def batchB003 : List Choice := [⟨5,83,[]⟩]
def batchB004 : List Choice := [⟨7,19,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,12,[]⟩,⟨15,1,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R00549

namespace NOTTKernel.R00549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00549

namespace NOTTKernel.R00549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00549

namespace NOTTKernel.R00549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00549

namespace NOTTKernel.R00549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00549

namespace NOTTKernel.R00549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00549

namespace NOTTKernel.R00549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00549

namespace NOTTKernel.R00549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB004))
end NOTTKernel.R00549

namespace NOTTKernel.R00549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,13,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00549
