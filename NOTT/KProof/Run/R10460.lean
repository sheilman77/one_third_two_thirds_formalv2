import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10460
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,31,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042006272175,[],[[36647243750390000,7,6,7],[30749802327850000,7,7,8],[16301476960880000000,32,8,200,1849,9245,3],[46673635750000000,1,0],[46673635750000000,1,1],[46673635750000000,1,2],[46673635750000000,1,3],[46673635750000000,1,4],[46673635750000000,1,5],[46673635750000000,1,6],[46673635750000000,1,7],[46673635750000000,1,8]]⟩
def wire : List Int := (([9,7,-28163258211646,23,0,0,0,3302301664349,0,0,1,1,0,3297634300774,0,1,0,4667363575,2,1,0,3297634300774,0,1,0,4667363575,3,2,1,3292966937199,0,2,2,9334727150,1,9334727150,5,2,1,3292966937199,0,1,1,9334727150,7,3,1,3288299573624] ++ [0,2,5,14002090725,3,14002090725,15,4,1,4047918546908,0,1,7,-3038475893136,23,4,1,3283632210049,0,1,7,18669454300,31,5,1,4954118426749,0,2,23,-8352431083500,15,-4530999399205,47,5,1,4043251183333,0,1,15,23336817875,63,6,1,4949451063174,0,2,47,-5437199279046]) ++ ([31,28004181450,127,7,1,369192081145,0,1,63,32061812874203,159,6,1,4774908868570,0,1,31,1075257349074,191,7,1,4770241504995,0,2,159,32671545025,63,1254466907253,255,8,1,189982522966,0,2,191,36642071856232,127,1433676465432,271,5,1,3857936023942,0,1,15,949912614830,287,6] ++ ([1,4764135903783,0,2,271,-5437199279046,31,1139895137796,303,6,1,3853268660367,0,2,271,28004181450,47,1139895137796,319,7,1,4759468540208,0,3,303,-6343399158887,287,32671545025,63,1329877660762,383,8,1,179209558179,0,2,319,36642071856232,127,1519860183728,415,7,1,4584926345604,0,2,287,1254466907253] ++ [159,1329877660762,447,8,1,4580258982029,0,3,415,37338908600,319,1433676465432,191,1519860183728,511,9,1,0,0,3,447,41222330838261,383,1612886023611,255,1709842706694])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,271,287,303,319,383,415,447,511],23,511,-28163258211646,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3302301664349,0,26770224908685,[],[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,271,287,303,319,383,415,447,511]⟩] [⟨1,3297634300774,0,26765557545110,[(0, 4667363575)],[1,3,5,7,15,23,31,47,63,127,159,191,255,271,287,303,319,383,415,447,511]⟩]) (HAppend.hAppend [⟨2,3297634300774,0,26765557545110,[(0, 4667363575)],[2,3,7,15,23,31,47,63,127,159,191,255,271,287,303,319,383,415,447,511]⟩] (HAppend.hAppend [⟨3,3292966937199,0,26756222817960,[(2, 9334727150),(1, 9334727150)],[3,7,15,23,31,47,63,127,159,191,255,271,287,303,319,383,415,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3292966937199,0,26756222817960,[(1, 9334727150)],[5,7,15,23,31,47,63,127,159,191,255,271,287,303,319,383,415,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3288299573624,0,26742220727235,[(5, 14002090725),(3, 14002090725)],[7,15,23,31,47,63,127,159,191,255,271,287,303,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4047918546908,0,29780696620371,[(7, -3038475893136)],[15,31,47,63,127,159,191,255,271,287,303,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,3283632210049,0,26870132179492,[(7, 18669454300)],[23,31,63,127,159,191,255,287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4954118426749,0,35222563262992,[(23, -8352431083500),(15, -4530999399205)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4043251183333,0,29757359802496,[(15, 23336817875)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4949451063174,0,35194559081542,[(47, -5437199279046),(31, 28004181450)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨11,369192081145,0,3132746207339,[(63, 32061812874203)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,4774908868570,0,38384586107951,[(31, 1075257349074)],[159,191,255,415,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,4770241504995,0,38351914562926,[(159, 32671545025),(63, 1254466907253)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,189982522966,0,1709842706694,[(191, 36642071856232),(127, 1433676465432)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,3857936023942,0,31939562902406,[(15, 949912614830)],[271,287,303,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,4764135903783,0,38287629424868,[(271, -5437199279046),(31, 1139895137796)],[287,319,383,415,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,3853268660367,0,31911558720956,[(271, 28004181450),(47, 1139895137796)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,4759468540208,0,38254957879843,[(303, -6343399158887),(287, 32671545025),(63, 1329877660762)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,179209558179,0,1612886023611,[(319, 36642071856232),(127, 1519860183728)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,4584926345604,0,41259669746861,[(287, 1254466907253),(159, 1329877660762)],[415,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,4580258982029,0,41222330838261,[(415, 37338908600),(319, 1433676465432),(191, 1519860183728)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 41222330838261),(383, 1612886023611),(255, 1709842706694)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,159,191,255,271,287,303,319,383,415,447]⟩
def initial : Sparse.Cells := [(22, 111, 503278238499576),(21, 54, -1823595647752074),(20, 15, -507465136603173),(19, 33, 6331508782686),(18, 24, -849197286277653),(17, 6, -180618933284139),(16, 9, -316664913881667),(15, 3, -90671451925506),(14, 24, 275048463051),(13, 15, -524699446426536),(12, 6, -210069690851355),(11, 9, -37559671142781),(10, 9, -326115987010608),(9, 3, -93451179316371),(8, 6, -216521234945799),(7, 3, -84349753727688),(6, 3, -93521189769996),(5, 3, -84405762090588),(4, 1, -28149256120921),(3, 2, -56298512241842),(2, 1, -28158590848071),(1, 1, -28158590848071),(0, 1, -28163258211646)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10460

namespace NOTTKernel.R10460
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10460

namespace NOTTKernel.R10460
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10460

namespace NOTTKernel.R10460
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10460

namespace NOTTKernel.R10460
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10460

namespace NOTTKernel.R10460
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10460

namespace NOTTKernel.R10460
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,31,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10460
