import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,15,31],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004327307529,[],[[384285100896300000,0,2,3],[401798197399800000,0,5,6],[10695835085190000,7,2,3],[53479175425950000000,25,6,20,157],[6181867900000000,1,0],[6181867900000000,1,1],[6181867900000000,1,2],[6181867900000000,1,3],[6181867900000000,1,4],[6181867900000000,1,5],[6181867900000000,1,6]]⟩
def wire : List Int := (([7,4,-10686253140791,19,0,0,0,1073910816048,0,0,1,1,1,1339137610301,0,1,0,-265226794253,2,1,1,1073292629258,0,1,0,618186790,3,2,1,1338519423511,0,2,2,-530453588506,1,1236373580,5,2,1,3090933950,0,1,1,2672093352702,7,3,1,2472747160] ++ [0,2,5,1854560370,3,4008140029053,9,2,1,2408102932030,0,1,1,1704920365505,11,3,1,2407484745240,0,2,9,1854560370,3,635955043776,13,3,1,1072056255679,0,2,9,4008140029053,5,-3206895965187,15,4,1,1071438068889,0,3,13,2472747160,11,5344186705404,7,-4275861286916,18,2]) ++ ([1,1072674442468,0,1,2,1236373580,19,3,1,1337901236721,0,2,18,-795680382759,3,1854560370,23,4,1,1854560370,0,2,19,5344186705404,7,2472747160,27,4,1,2406866558450,0,2,19,-433010277953,11,2472747160,31,5,1,1070819882099,0,3,27,6680233381755,23,-5344826608645,15,3090933950] ++ [47,5,1,1070819882099,0,1,15,3090933950,63,6,1,1070201695309,0,2,47,3709120740,31,3709120740,95,6,1,618186790,0,1,31,10439192145852,127,7,1,0,0,2,95,4327307530,63,7491411867163]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,95,127],19,127,-10686253140791,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1073910816048,0,4561488245237,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,95,127]⟩] [⟨1,1339137610301,0,4826715039490,[(0, -265226794253)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,95,127]⟩]) (HAppend.hAppend [⟨2,1073292629258,0,5630453566965,[(0, 618186790)],[2,3,7,11,15,18,19,23,27,31,47,63,95,127]⟩] [⟨3,1338519423511,0,6160907155471,[(2, -530453588506),(1, 1236373580)],[3,7,11,15,19,23,27,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3090933950,0,2154621686788,[(1, 2672093352702)],[5,7,13,15,23,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2472747160,0,2152767126418,[(5, 1854560370),(3, 4008140029053)],[7,15,23,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2408102932030,0,11508824698066,[(1, 1704920365505)],[9,11,13,15,27,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2407484745240,0,12842398627257,[(9, 1854560370),(3, 635955043776)],[11,15,27,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1072056255679,0,7500684669013,[(9, 4008140029053),(5, -3206895965187)],[13,15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1071438068889,0,7498211921853,[(13, 2472747160),(11, 5344186705404),(7, -4275861286916)],[15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,1072674442468,0,6698800701903,[(2, 1236373580)],[18,19,23,27,31,63,95,127]⟩]) (HAppend.hAppend [⟨11,1337901236721,0,7494481084662,[(18, -795680382759),(3, 1854560370)],[19,23,27,31,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1854560370,0,2150294379258,[(19, 5344186705404),(7, 2472747160)],[23,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,2406866558450,0,14175354369658,[(19, -433010277953),(11, 2472747160)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1070819882099,0,7495120987903,[(27, 6680233381755),(23, -5344826608645),(15, 3090933950)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,1070819882099,0,7495120987903,[(15, 3090933950)],[47,63,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1070201695309,0,7491411867163,[(47, 3709120740),(31, 3709120740)],[63,127]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,618186790,0,4327307530,[(31, 10439192145852)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(95, 4327307530),(63, 7491411867163)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,95]⟩
def initial : Sparse.Cells := [(18, 48, 26380867684208),(17, 20, 45635770374710),(16, 28, -229100981121666),(15, 8, -66056763960056),(14, 20, -163148072542330),(13, 6, -65073441564378),(12, 6, -40030307656556),(11, 3, -33642701946411),(10, 1, -10684398580421),(9, 8, -66081491431656),(8, 2, -16724702088015),(7, 3, -30139127025588),(6, 1, -9246559569539),(5, 3, -22427584067837),(4, 1, -8279386582342),(3, 2, -22166332103971),(2, 1, -10685634954001),(1, 1, -10951479935044),(0, 1, -10686253140791)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,55,[]⟩,⟨2,29,[]⟩]
def batchB002 : List Choice := [⟨3,16,[]⟩,⟨5,29,[]⟩,⟨7,12,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,8,[]⟩,⟨19,4,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R00563

namespace NOTTKernel.R00563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00563

namespace NOTTKernel.R00563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00563

namespace NOTTKernel.R00563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00563

namespace NOTTKernel.R00563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00563

namespace NOTTKernel.R00563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00563

namespace NOTTKernel.R00563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R00563

namespace NOTTKernel.R00563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,15,31],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00563
