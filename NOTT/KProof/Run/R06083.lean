import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,9,223],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[1677512266640000,7,2,3],[49161243866680000,7,6,7],[2458062193334000000000,5,7,8],[2458062193334000000,27,9418],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,6,-22034518404511,29,0,0,0,2548971284241,-14748373160004,0,1,1,0,2580564841528,-14748373160004,1,0,-31593557287,2,1,1,2538870274140,0,1,0,10101010101,3,2,1,2570463831427,0,2,2,-63187114574,1,20202020202,5,2,1,2361018037376,-14748373160004,1,1,439093608304,7,3,1,2350917027275] ++ ([0,2,5,30303030303,3,658640412456,9,2,1,6418179967732,-14748373160004,1,1,-7675230252408,11,3,1,6408078957631,0,2,9,30303030303,3,-11512845378612,13,3,1,6198633163580,-14748373160004,2,9,658640412456,5,-11512845378612,15,4,1,6188532153479,0,3,13,40404040404,11,878187216608,7,-15350460504816,23,4] ++ [1,2340816017174,0,1,7,40404040404,31,5,1,6178431143378,0,2,23,-19188075631020,15,50505050505,39,4,1,2340816017174,0,1,7,40404040404,47,5,1,6178431143378,0,2,39,-19188075631020,15,50505050505,55,5,1,2330715007073,0,2,39,50505050505,23,50505050505,63,6,1,6168330133277])) ++ ([0,3,55,-23025690757224,47,60606060606,31,60606060606,95,6,1,30303030303,0,1,31,36888768678450,127,7,1,20202020202,0,2,95,70707070707,63,43036896791525,137,3,1,6408078957631,-14748373160004,1,9,30303030303,139,4,1,6397977947530,0,2,137,40404040404,11,40404040404,141,4,1,6188532153479] ++ ([-14748373160004,2,137,878187216608,13,40404040404,143,5,1,6178431143378,0,3,141,50505050505,139,1097734020760,15,50505050505,159,6,1,6168330133277,0,2,143,60606060606,31,60606060606,175,6,1,6168330133277,0,2,143,60606060606,47,60606060606,191,7,1,6158229123176,0,3,175,70707070707,159,70707070707] ++ [63,70707070707,223,7,1,20202020202,0,2,159,43036896791525,95,70707070707,255,8,1,10101010101,0,3,223,80808080808,191,49185024904600,127,80808080808,479,8,1,10101010101,0,1,223,80808080808,511,9,1,0,0,2,479,90909090909,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,137,139,141,143,159,175,191,223,255,479,511],29,511,-22034518404511,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2548971284241,-14748373160004,18421324411578,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,137,139,141,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,2580564841528,-14748373160004,18452917968865,[(0, -31593557287)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,137,139,141,143,159,175,191,223,255,479,511]⟩] [⟨2,2538870274140,0,18578974628140,[(0, 10101010101)],[2,3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255,479,511]⟩])) (HAppend.hAppend [⟨3,2570463831427,0,18642161742714,[(2, -63187114574),(1, 20202020202)],[3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2361018037376,-14748373160004,18013824360561,[(1, 439093608304)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2350917027275,0,17983521330258,[(5, 30303030303),(3, 658640412456)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,6418179967732,-14748373160004,37880742424239,[(1, -7675230252408)],[9,11,13,15,31,47,63,95,127,137,139,141,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6408078957631,0,38059885187987,[(9, 30303030303),(3, -11512845378612)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6198633163580,-14748373160004,37222102011783,[(9, 658640412456),(5, -11512845378612)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6188532153479,0,37181697971379,[(13, 40404040404),(11, 878187216608),(7, -15350460504816)],[15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2340816017174,0,17943117289854,[(7, 40404040404)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6178431143378,0,37131192920874,[(23, -19188075631020),(15, 50505050505)],[31,63,95,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,2340816017174,0,20233428256523,[(7, 40404040404)],[39,47,55,63,127,175,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6178431143378,0,43269220023848,[(39, -19188075631020),(15, 50505050505)],[47,63,127,175,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,2330715007073,0,20182923206018,[(39, 50505050505),(23, 50505050505)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6168330133277,0,43208613963242,[(55, -23025690757224),(47, 60606060606),(31, 60606060606)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,30303030303,0,242424242424,[(31, 36888768678450)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,20202020202,0,171717171717,[(95, 70707070707),(63, 43036896791525)],[127,255,511]⟩] (List.replicate 9 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,6408078957631,-14748373160004,44197912290961,[(9, 30303030303)],[137,139,141,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,6397977947530,0,44366954044608,[(137, 40404040404),(11, 40404040404)],[139,143,159,175,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,6188532153479,-14748373160004,43319725074353,[(137, 878187216608),(13, 40404040404)],[141,143,159,175,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,6178431143378,0,43269220023848,[(141, 50505050505),(139, 1097734020760),(15, 50505050505)],[143,159,175,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6168330133277,0,43208613963242,[(143, 60606060606),(31, 60606060606)],[159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,6168330133277,0,49346641066216,[(143, 60606060606),(47, 60606060606)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,6158229123176,0,49275933995509,[(175, 70707070707),(159, 70707070707),(63, 70707070707)],[191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,20202020202,0,171717171717,[(159, 43036896791525),(95, 70707070707)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,10101010101,0,90909090909,[(223, 80808080808),(191, 49185024904600),(127, 80808080808)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨27,10101010101,0,90909090909,[(223, 80808080808)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(479, 90909090909),(255, 90909090909)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,137,139,141,143,159,175,191,223,255,479]⟩
def initial : Sparse.Cells := [(28, 193, 1917461432784079),(27, 37, 274202262582239),(26, 156, 1625713715656403),(25, 37, 271212363592343),(24, 80, -2768047061361784),(23, 26, -866007492253129),(22, 26, -866007492253129),(21, 15, -479289555853980),(20, 3, -135219728900355),(19, 4, -126419667413994),(18, 1, -44459412343907),(17, 39, 181605006916436),(16, 11, 17482761488045),(15, 28, -1041688642512086),(14, 6, -128280443352264),(13, 11, -388293693974905),(12, 3, -64291736827647),(11, 11, -388293693974905),(10, 3, -64291736827647),(9, 8, -266841770658238),(8, 2, -91719311853864),(7, 3, -96870244391707),(6, 1, -44489715374210),(5, 3, -64412948948859),(4, 1, -36375391513498),(3, 2, -44133514450580),(2, 1, -22024417394410),(1, 1, -36814485121802),(0, 1, -36782891564515)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,9,[]⟩,⟨7,2,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨137,0,[]⟩,⟨139,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06083

namespace NOTTKernel.R06083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06083

namespace NOTTKernel.R06083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06083

namespace NOTTKernel.R06083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06083

namespace NOTTKernel.R06083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06083

namespace NOTTKernel.R06083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06083

namespace NOTTKernel.R06083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,9,223],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06083
