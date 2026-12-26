import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,11,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008557720318,[],[[326959013987300000,0,4,5],[33652049300640000,7,2,3],[1507422955084000000000,5,3,5],[18590045064530000000,1,6],[12225314740000000,1,0],[12225314740000000,1,1],[12225314740000000,1,2],[12225314740000000,1,3],[12225314740000000,1,4],[12225314740000000,1,5]]⟩
def wire : List Int := (([7,6,-15546870908963,17,0,0,0,1866339695296,0,0,1,1,0,4208961804274,0,1,0,-2342622108978,2,1,1,1865117163822,0,1,0,1222531474,3,2,1,4207739272800,0,2,2,-4685244217956,1,2445062948,5,2,1,6112657369,0,1,1,8405698293810,7,3,1,4890125895] ++ [0,2,5,3667594422,3,12608547440715,9,2,1,4558098292696,0,1,1,-698272976844,11,3,1,4556875761222,0,2,9,3667594422,3,-1047409465266,13,3,1,355249145791,0,2,9,12608547440715,5,-1047409465266,15,4,1,354026614317,0,3,13,4890125896,11,16811396587620,7,-1396545953688,23,4]) ++ ([1,3667594421,0,1,7,4890125896,31,5,1,352804082843,0,2,23,-1745682442110,15,6112657370,43,4,1,6063076184832,0,1,11,-2755211554567,47,5,1,1860227037927,0,2,43,21014245734525,15,-4261411978177,63,6,1,1859004506453,0,2,47,7335188844,31,-9037202541660,111,6,1,1222531474] ++ [0,1,47,11154027038718,127,7,1,0,0,2,111,8557720318,63,13013031545171]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,111,127],17,127,-15546870908963,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1866339695296,0,8301780466551,[],[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,111,127]⟩] (HAppend.hAppend [⟨1,4208961804274,0,10644402575529,[(0, -2342622108978)],[1,3,5,7,9,11,13,15,23,31,43,47,63,111,127]⟩] [⟨2,1865117163822,0,10158339910056,[(0, 1222531474)],[2,3,7,11,15,23,31,43,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4207739272800,0,14843584128012,[(2, -4685244217956),(1, 2445062948)],[3,7,11,15,23,31,43,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6112657369,0,2238704281719,[(1, 8405698293810)],[5,7,13,15,23,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4890125895,0,2235036687297,[(5, 3667594422),(3, 12608547440715)],[7,15,23,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,4558098292696,0,16595379227492,[(1, -698272976844)],[9,11,13,15,31,43,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4556875761222,0,20793338248501,[(9, 3667594422),(3, -1047409465266)],[11,15,31,43,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,355249145791,0,3986831786777,[(9, 12608547440715),(5, -1047409465266)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,354026614317,0,3981941660881,[(13, 4890125896),(11, 16811396587620),(7, -1396545953688)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3667594421,0,2230146561401,[(7, 4890125896)],[23,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,352804082843,0,3975829003511,[(23, -1745682442110),(15, 6112657370)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨12,6063076184832,0,32176830493561,[(11, -2755211554567)],[43,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1860227037927,0,11162584759036,[(43, 21014245734525),(15, -4261411978177)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1859004506453,0,13013031545171,[(47, 7335188844),(31, -9037202541660)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,1222531474,0,8557720318,[(47, 11154027038718)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,0,0,0,[(111, 8557720318),(63, 13013031545171)],[127]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,43,47,63,111]⟩
def initial : Sparse.Cells := [(16, 33, 51668270830246),(15, 11, 33149324989094),(14, 22, -267861883076108),(13, 11, -89544972436804),(12, 3, -67062492545034),(11, 11, -78988369758328),(10, 3, -22366302421029),(9, 8, -51433921269929),(8, 2, -16510422743467),(7, 3, -58796857881333),(6, 1, -18587765994785),(5, 3, -22380972798717),(4, 1, -9483794724131),(3, 2, -38117940550438),(2, 1, -15545648377489),(1, 1, -17889493017941),(0, 1, -15546870908963)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,26,[]⟩,⟨3,21,[]⟩]
def batchB002 : List Choice := [⟨5,73,[]⟩,⟨7,20,[]⟩]
def batchB004 : List Choice := [⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R06297

namespace NOTTKernel.R06297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06297

namespace NOTTKernel.R06297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06297

namespace NOTTKernel.R06297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06297

namespace NOTTKernel.R06297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06297

namespace NOTTKernel.R06297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06297

namespace NOTTKernel.R06297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06297

namespace NOTTKernel.R06297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB004))
end NOTTKernel.R06297

namespace NOTTKernel.R06297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,11,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06297
