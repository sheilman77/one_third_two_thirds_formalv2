import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,15,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090910,[],[[54966177238100000,0,5,7],[45817461147870000,7,6,7],[2290873057394000000000,5,7,8],[28684599804500000,32,5,10000,69897,9245,3],[11454365286970000000,32,8,200,1849,9245,3],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,7,-22419284131718,21,0,0,0,2668628146347,0,0,1,1,0,2658527136246,0,1,0,10101010101,2,1,0,2658527136246,0,1,0,10101010101,3,2,1,2648426126145,0,2,2,20202020202,1,20202020202,5,2,1,2648426126145,0,1,1,20202020202,7,3,1,2638325116044] ++ [0,2,5,30303030303,3,30303030303,15,4,1,6057890160168,0,1,7,-13678260176496,23,4,1,2628224105943,0,1,7,40404040404,31,5,1,6047789150067,0,2,23,-17097825220620,15,50505050505,47,5,1,5760943152022,0,1,15,1484735040730,63,6,1,5750842141921,0,2,47,60606060606]) ++ ([31,1781682048876,95,6,1,317149028349,0,1,31,34383840730308,127,7,1,20202020203,0,2,95,2078629057022,63,40114480852026,143,5,1,6047789150066,0,1,15,600166822891,159,6,1,6037688139965,0,2,143,60606060606,31,610267832993,175,6,1,5750842141920,0,2,143,1781682048876,47,60606060612] ++ ([191,7,1,5740741131819,0,3,175,70707070707,159,2078629057022,63,70707070714,223,7,1,307048018247,0,2,159,40114480852026,95,620368843095,255,8,1,10101010101,0,3,223,2375576065168,191,45845120973744,127,80808080816,447,8,1,5730640121718,0,1,191,80808080808,511,9,1,0,0,2] ++ [447,51575761095462,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,447,511],21,511,-22419284131718,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2668628146347,0,19637371839445,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] [⟨1,2658527136246,0,19627270829344,[(0, 10101010101)],[1,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,2658527136246,0,19627270829344,[(0, 10101010101)],[2,3,7,15,23,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] [⟨3,2648426126145,0,19607068809142,[(2, 20202020202),(1, 20202020202)],[3,7,15,23,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2648426126145,0,19607068809142,[(1, 20202020202)],[5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2638325116044,0,19576765778839,[(5, 30303030303),(3, 30303030303)],[7,15,23,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6057890160168,0,36684692009560,[(7, -13678260176496)],[15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,2628224105943,0,19536361738435,[(7, 40404040404)],[23,31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6047789150067,0,36634186959055,[(23, -17097825220620),(15, 50505050505)],[31,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,5760943152022,0,40346804084357,[(15, 1484735040730)],[47,63,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,5750842141921,0,40286198023751,[(47, 60606060606),(31, 1781682048876)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,317149028349,0,2250346228747,[(31, 34383840730308)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨12,20202020203,0,171717171725,[(95, 2078629057022),(63, 40114480852026)],[127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6047789150066,0,42641572068709,[(15, 600166822891)],[143,159,175,191,223,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,6037688139965,0,42580966008103,[(143, 60606060606),(31, 610267832993)],[159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,5750842141920,0,46006737135360,[(143, 1781682048876),(47, 60606060612)],[175,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5740741131819,0,45936030064653,[(175, 70707070707),(159, 2078629057022),(63, 70707070714)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,307048018247,0,2466485156077,[(159, 40114480852026),(95, 620368843095)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,10101010101,0,90909090909,[(223, 2375576065168),(191, 45845120973744),(127, 80808080816)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨19,5730640121718,0,51575761095462,[(191, 80808080808)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 51575761095462),(255, 90909090909)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,447]⟩
def initial : Sparse.Cells := [(20, 78, 767897020732989),(19, 24, -830399180983584),(18, 54, 355568844516399),(17, 15, 16173501323691),(16, 24, -832338574922976),(15, 6, -204440059566321),(14, 9, -328674486439668),(13, 3, -106310314274151),(12, 15, 34605252556068),(11, 6, -19904552963445),(10, 9, -318992296490853),(9, 3, -103656609620634),(8, 6, -226207597345293),(7, 3, -66954822092124),(6, 3, -108110814742824),(5, 3, -67076034213336),(4, 1, -22388981101415),(3, 2, -44777962202830),(2, 1, -22409183121617),(1, 1, -22409183121617),(0, 1, -22419284131718)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[1]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10374

namespace NOTTKernel.R10374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10374

namespace NOTTKernel.R10374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10374

namespace NOTTKernel.R10374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10374

namespace NOTTKernel.R10374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10374

namespace NOTTKernel.R10374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10374

namespace NOTTKernel.R10374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,15,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10374
