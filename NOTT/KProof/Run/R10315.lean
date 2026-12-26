import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10315
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026911665306,[],[[462377855183300000,4,4,5],[26881107240835000000,32,8,200,1849,9245,3],[29901850340000000,1,0],[29901850340000000,1,1],[29901850340000000,1,2],[29901850340000000,1,3],[29901850340000000,1,4],[29901850340000000,1,5],[29901850340000000,1,6],[29901850340000000,1,7],[29901850340000000,1,8]]⟩
def wire : List Int := (([9,7,-48076138010870,20,0,0,0,5403133113471,0,0,1,1,0,5400142928437,0,1,0,2990185034,2,1,0,5400142928437,0,1,0,2990185034,3,2,1,5397152743403,0,2,2,5980370068,1,5980370068,5,2,1,5397152743403,0,1,1,5980370068,7,3,1,5730773636943] ++ [0,2,5,-1000862680620,3,-1000862680620,15,4,1,6064394530483,0,1,7,-1334483574160,23,4,1,767393821503,0,1,7,19853519261760,31,5,1,1101014715043,0,2,23,-1668104467700,15,24816899077200,47,5,1,10348571818709,0,1,15,-21420886441130,63,6,1,5385192003269,0,2,47,29780278892640]) ++ ([31,-25705063729356,79,5,1,6061404345449,0,1,15,14950925170,95,6,1,1098024530009,0,2,79,29780278892640,31,17941110204,111,6,1,10345581633675,0,2,79,-25705063729356,47,17941110204,127,7,1,5382201818235,0,3,111,34743658708080,95,-29989241017582,63,20931295238,175,6,1,10345581633675,0,1] ++ [47,17941110204,191,7,1,5382201818235,0,2,175,34743658708080,63,20931295238,239,7,1,10342591448641,0,2,175,20931295238,111,20931295238,255,8,1,5379211633201,0,3,239,39707038523520,191,23921480272,127,23921480272,511,9,1,0,0,1,255,48412904698809]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,511],20,511,-48076138010870,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5403133113471,0,35659048940245,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩] [⟨1,5400142928437,0,35656058755211,[(0, 2990185034)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩]) (HAppend.hAppend [⟨2,5400142928437,0,35656058755211,[(0, 2990185034)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩] [⟨3,5397152743403,0,35650078385143,[(2, 5980370068),(1, 5980370068)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5397152743403,0,35650078385143,[(1, 5980370068)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5730773636943,0,36650941065763,[(5, -1000862680620),(3, -1000862680620)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6064394530483,0,43282425348903,[(7, -1334483574160)],[15,31,47,63,79,95,111,127,175,191,239,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,767393821503,0,16797421804003,[(7, 19853519261760)],[23,31,63,95,127,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1101014715043,0,18465526271703,[(23, -1668104467700),(15, 24816899077200)],[31,63,95,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,10348571818709,0,78238036366959,[(15, -21420886441130)],[47,63,111,127,175,191,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5385192003269,0,48457757474319,[(47, 29780278892640),(31, -25705063729356)],[63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6061404345449,0,48227864054139,[(15, 14950925170)],[79,95,111,127,239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1098024530009,0,18447585161499,[(79, 29780278892640),(31, 17941110204)],[95,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,10345581633675,0,83180484887161,[(79, -25705063729356),(47, 17941110204)],[111,127,239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,5382201818235,0,48436826179081,[(111, 34743658708080),(95, -29989241017582),(63, 20931295238)],[127,255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,10345581633675,0,83180484887161,[(47, 17941110204)],[175,191,239,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,5382201818235,0,48436826179081,[(175, 34743658708080),(63, 20931295238)],[191,255,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,10342591448641,0,88119943222329,[(175, 20931295238),(111, 20931295238)],[239,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,5379211633201,0,48412904698809,[(239, 39707038523520),(191, 23921480272),(127, 23921480272)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨19,0,0,0,[(255, 48412904698809)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255]⟩
def initial : Sparse.Cells := [(19, 45, 131291100943119),(18, 45, -2047289610503286),(17, 9, -658922252135904),(16, 12, -560761455423318),(15, 3, -215416377124422),(14, 24, -1185830422945536),(13, 6, -443694256668624),(12, 9, -231118894944018),(11, 3, -151162688356134),(10, 9, -449764436080278),(9, 3, -215470200455034),(8, 6, -169404689927028),(7, 3, -87643532623884),(6, 3, -151207541131644),(5, 3, -147204090409164),(4, 1, -48067167455768),(3, 2, -96134334911536),(2, 1, -48073147825836),(1, 1, -48073147825836),(0, 1, -48076138010870)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,15,[]⟩,⟨5,15,[]⟩,⟨7,11,[]⟩,⟨15,6,[]⟩,⟨23,15,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10315

namespace NOTTKernel.R10315
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10315

namespace NOTTKernel.R10315
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10315

namespace NOTTKernel.R10315
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10315

namespace NOTTKernel.R10315
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10315

namespace NOTTKernel.R10315
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10315

namespace NOTTKernel.R10315
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10315
