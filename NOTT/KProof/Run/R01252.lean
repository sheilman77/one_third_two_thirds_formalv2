import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,13,31],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002022896246,[],[[260974626353700000,0,1,2],[543674678436800000,0,2,3],[164869852617900000,0,5,6],[15240421295800000000,25,6,20,157],[2889851780000000,1,0],[2889851780000000,1,1],[2889851780000000,1,2],[2889851780000000,1,3],[2889851780000000,1,4],[2889851780000000,1,5],[2889851780000000,1,6]]⟩
def wire : List Int := (([7,4,-5638874305594,17,0,0,0,306831322162,0,0,1,1,1,306542336984,0,1,0,288985178,2,1,1,306542336984,0,1,0,288985178,3,2,1,306253351806,0,2,2,577970356,1,577970356,5,2,1,306253351806,0,1,1,2610324233893,7,3,1,305964366628] ++ [0,2,5,866955534,3,866955534,9,2,1,306253351806,0,1,1,5437324754724,11,3,1,305964366628,0,2,9,866955534,3,5437613739902,13,3,1,305964366628,0,2,9,2610613219071,5,866955534,15,4,1,305675381450,0,3,13,1155940712,11,1155940712,7,1155940712,23,4]) ++ ([1,305675381450,0,1,7,1155940712,31,5,1,305386396272,0,2,23,1444925890,15,1444925890,45,4,1,305675381450,0,1,13,1155940712,47,5,1,305386396272,0,2,45,1444925890,15,1444925890,63,6,1,305097411094,0,2,47,1733911068,31,1733911068,95,6,1,288985178] ++ [0,1,31,3479282992743,127,7,1,0,0,2,95,2022896246,63,2135681877658]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,95,127],17,127,-5638874305594,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,306831322162,0,2141750566396,[],[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,95,127]⟩] (HAppend.hAppend [⟨1,306542336984,0,2141461581218,[(0, 288985178)],[1,3,5,7,9,11,13,15,23,31,45,47,63,95,127]⟩] [⟨2,306542336984,0,2141461581218,[(0, 288985178)],[2,3,7,11,15,23,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,306253351806,0,2140883610862,[(2, 577970356),(1, 577970356)],[3,7,11,15,23,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,306253351806,0,2140883610862,[(1, 2610324233893)],[5,7,13,15,23,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,305964366628,0,2140016655328,[(5, 866955534),(3, 866955534)],[7,15,23,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,306253351806,0,2140883610862,[(1, 5437324754724)],[9,11,13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,305964366628,0,2140016655328,[(9, 866955534),(3, 5437613739902)],[11,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,305964366628,0,2140016655328,[(9, 2610613219071),(5, 866955534)],[13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,305675381450,0,2138860714616,[(13, 1155940712),(11, 1155940712),(7, 1155940712)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,305675381450,0,2138860714616,[(7, 1155940712)],[23,31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,305386396272,0,2137415788726,[(23, 1444925890),(15, 1444925890)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨12,305675381450,0,2138860714616,[(13, 1155940712)],[45,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,305386396272,0,2137415788726,[(45, 1444925890),(15, 1444925890)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,305097411094,0,2135681877658,[(47, 1733911068),(31, 1733911068)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,288985178,0,2022896246,[(31, 3479282992743)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(95, 2022896246),(63, 2135681877658)],[127]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,45,47,63,95]⟩
def initial : Sparse.Cells := [(16, 32, 7479241071322),(15, 11, 8478150304629),(14, 21, -45870480522831),(13, 10, -16112930039715),(12, 2, -615729596186),(11, 11, -29793962615544),(10, 3, -14298207097905),(9, 8, -15511649702429),(8, 2, -618041477610),(7, 3, -601180830474),(6, 1, -201260565692),(5, 3, -14301674920041),(4, 1, -3028261086523),(3, 2, -11276014700120),(2, 1, -5638585320416),(1, 1, -5638585320416),(0, 1, -5638874305594)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,45,[]⟩]
def batchB001 : List Choice := [⟨2,59,[]⟩,⟨3,28,[]⟩]
def batchB003 : List Choice := [⟨5,18,[]⟩,⟨7,15,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R01252

namespace NOTTKernel.R01252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01252

namespace NOTTKernel.R01252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01252

namespace NOTTKernel.R01252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01252

namespace NOTTKernel.R01252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01252

namespace NOTTKernel.R01252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01252

namespace NOTTKernel.R01252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01252

namespace NOTTKernel.R01252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R01252

namespace NOTTKernel.R01252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,13,31],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01252
