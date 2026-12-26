import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,13,45],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005033853763,[],[[116067978963300000,0,1,2],[695693438162300000,0,2,3],[62746194291500000,4,1,2],[6274619429150000,7,2,3],[6281810648810000000,1,6],[7191219660000000,1,0],[7191219660000000,1,1],[7191219660000000,1,2],[7191219660000000,1,3],[7191219660000000,1,4],[7191219660000000,1,5]]⟩
def wire : List Int := (([7,6,-7528352262006,18,0,0,0,678175026119,0,0,1,1,0,879090799510,0,1,0,-200915773391,2,1,1,4314731794,0,1,0,673860294325,3,2,1,205230505185,0,2,2,-401831546782,1,1347720588650,5,2,1,676736782189,0,1,1,1565387824275,7,3,1,2876487864] ++ [0,2,5,2021580882975,3,607062051963,9,2,1,1505833620459,0,1,1,5703448739725,11,3,1,831973326134,0,2,9,2021580882975,3,5076705918776,13,3,1,1303479603138,0,2,9,1767741841596,5,-1880228462847,15,4,1,629619308813,0,3,13,2695441177300,11,809416069284,7,-2506971283796,23,4]) ++ ([1,2157365898,0,1,7,2876487864,31,5,1,628900186847,0,2,23,-3133714104745,15,3595609830,45,4,1,1302760481172,0,1,13,2876487864,47,5,1,628900186847,0,2,45,3369301471625,15,3595609830,63,6,1,628181064881,0,2,47,4314731796,31,4314731796,109,5,1,674579416291] ++ [0,1,45,3140905324405,111,6,1,719121966,0,2,109,4043161765950,47,3769086389286,127,7,1,0,0,2,111,5033853762,63,4397267454167]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,109,111,127],18,127,-7528352262006,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,678175026119,0,2149835368588,[],[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,109,111,127]⟩] [⟨1,879090799510,0,3225527209695,[(0, -200915773391)],[1,3,5,7,9,11,13,15,23,31,45,47,63,109,111,127]⟩]) (HAppend.hAppend [⟨2,4314731794,0,1475975074263,[(0, 673860294325)],[2,3,7,11,15,23,31,47,63,111,127]⟩] [⟨3,205230505185,0,1877806621045,[(2, -401831546782),(1, 1347720588650)],[3,7,11,15,23,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,676736782189,0,3292325452057,[(1, 1565387824275)],[5,7,13,15,23,31,45,47,63,109,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2876487864,0,1270744569082,[(5, 2021580882975),(3, 607062051963)],[7,15,23,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1505833620459,0,6608712805137,[(1, 5703448739725)],[9,11,13,15,31,45,47,63,109,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,831973326134,0,4587131922162,[(9, 2021580882975),(3, 5076705918776)],[11,15,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1303479603138,0,6473157030178,[(9, 1767741841596),(5, -1880228462847)],[13,15,31,45,47,63,109,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,629619308813,0,3777715852878,[(13, 2695441177300),(11, 809416069284),(7, -2506971283796)],[15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2157365898,0,1267868081218,[(7, 2876487864)],[23,31,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,628900186847,0,4401582185963,[(23, -3133714104745),(15, 3595609830)],[31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨12,1302760481172,0,7143421714673,[(13, 2876487864)],[45,47,63,109,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,628900186847,0,3774120243048,[(45, 3369301471625),(15, 3595609830)],[47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,628181064881,0,4397267454167,[(47, 4314731796),(31, 4314731796)],[63,127]⟩]) (HAppend.hAppend (List.replicate 45 (default : Site)) [⟨15,674579416291,0,4048195619712,[(45, 3140905324405)],[109,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,719121966,0,5033853762,[(109, 4043161765950),(47, 3769086389286)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,0,0,0,[(111, 5033853762),(63, 4397267454167)],[127]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,45,47,63,109,111]⟩
def initial : Sparse.Cells := [(17, 33, 23092132837031),(16, 12, 14174786452059),(15, 2, -2014622503507),(14, 21, -83485676397679),(13, 10, -29587778469194),(12, 2, -8296433152317),(11, 11, -53988507296201),(10, 3, -16557416721839),(9, 8, -28058713138767),(8, 2, -8302186128045),(7, 3, -3488697536355),(6, 1, -2025819295672),(5, 3, -16566046185431),(4, 1, -6163880211122),(3, 2, -13637870961210),(2, 1, -6854491967681),(1, 1, -7729268035397),(0, 1, -7528352262006)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,74,[]⟩]
def batchB001 : List Choice := [⟨3,30,[]⟩,⟨5,23,[]⟩,⟨7,14,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R06324

namespace NOTTKernel.R06324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06324

namespace NOTTKernel.R06324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06324

namespace NOTTKernel.R06324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06324

namespace NOTTKernel.R06324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06324

namespace NOTTKernel.R06324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06324

namespace NOTTKernel.R06324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R06324

namespace NOTTKernel.R06324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,13,45],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06324
