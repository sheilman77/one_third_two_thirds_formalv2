import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02177
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,15,23],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001342811127,[],[[185964212019200000,0,1,2],[425255346101800000,0,2,3],[367796931864900000,0,3,4],[213294188190000000,1,5],[1888893416440000000,1,6],[1918301610000000,1,0],[1918301610000000,1,1],[1918301610000000,1,2],[1918301610000000,1,3],[1918301610000000,1,4]]⟩
def wire : List Int := (([7,2,-5007259353246,20,0,0,0,211177911268,0,0,1,1,0,210986081107,0,1,0,191830161,2,1,1,210986081107,0,1,0,191830161,3,2,1,210794250946,0,2,2,383660322,1,383660322,5,2,1,210794250946,0,1,1,1860025780514,7,3,1,210602420785] ++ [0,2,5,575490483,3,575490483,9,2,1,210794250946,0,1,1,4252937121340,11,3,1,210602420785,0,2,9,575490483,3,4253128951501,13,3,1,210602420785,0,2,9,1860217610675,5,575490483,15,4,1,210410590624,0,3,13,767320644,11,767320644,7,767320644,18,2]) ++ ([1,210794250946,0,1,2,3678352978971,19,3,1,210602420785,0,2,18,575490483,3,3678544809132,23,4,1,210410590624,0,2,19,767320644,7,3678736639293,27,4,1,210410590624,0,2,19,4253320781662,11,767320644,31,5,1,210218760463,0,3,27,959150805,23,959150805,15,959150805] ++ [47,5,1,189081171805,0,1,15,106647094095,63,6,1,188889341644,0,2,47,1150980966,31,127976512914,87,5,1,21521248980,0,1,23,944446708220,95,6,1,21329418819,0,2,87,1150980966,31,1133336049864,127,7,1,0,0,2,95,149305931733,63,1322225391508]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,87,95,127],20,127,-5007259353246,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,211177911268,0,1285519434012,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,87,95,127]⟩] [⟨1,210986081107,0,1285327603851,[(0, 191830161)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,87,95,127]⟩]) (HAppend.hAppend [⟨2,210986081107,0,1285327603851,[(0, 191830161)],[2,3,7,11,15,18,19,23,27,31,47,63,87,95,127]⟩] [⟨3,210794250946,0,1284943943529,[(2, 383660322),(1, 383660322)],[3,7,11,15,19,23,27,31,47,63,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,210794250946,0,1284943943529,[(1, 1860025780514)],[5,7,13,15,23,31,47,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,210602420785,0,1284368453046,[(5, 575490483),(3, 575490483)],[7,15,23,31,47,63,87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,210794250946,0,1284943943529,[(1, 4252937121340)],[9,11,13,15,27,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,210602420785,0,1284368453046,[(9, 575490483),(3, 4253128951501)],[11,15,27,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,210602420785,0,1284368453046,[(9, 1860217610675),(5, 575490483)],[13,15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,210410590624,0,1283601132402,[(13, 767320644),(11, 767320644),(7, 767320644)],[15,31,47,63,95,127]⟩] (List.replicate 2 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,210794250946,0,1096246432046,[(2, 3678352978971)],[18,19,23,27,31,63,87,95,127]⟩] [⟨11,210602420785,0,1095670941563,[(18, 575490483),(3, 3678544809132)],[19,23,27,31,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,210410590624,0,1094903620919,[(19, 767320644),(7, 3678736639293)],[23,31,63,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,210410590624,0,1283601132402,[(19, 4253320781662),(11, 767320644)],[27,31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,210218760463,0,1282641981597,[(27, 959150805),(23, 959150805),(15, 959150805)],[31,63,95,127]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,189081171805,0,1323376372474,[(15, 106647094095)],[47,63,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,188889341644,0,1322225391508,[(47, 1150980966),(31, 127976512914)],[63,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,21521248980,0,150456912699,[(23, 944446708220)],[87,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,21329418819,0,149305931733,[(87, 1150980966),(31, 1133336049864)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(95, 149305931733),(63, 1322225391508)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,87,95]⟩
def initial : Sparse.Cells := [(19, 54, 15064688576614),(18, 26, 5213907796835),(17, 6, -437908028410),(16, 28, -31053484407503),(15, 8, -16600411455680),(14, 20, -17021811057831),(13, 6, 6517182412239),(12, 6, -6104588277730),(11, 3, -3984417160893),(10, 1, -1328714544114),(9, 8, -17453588208440),(8, 2, -2040379043158),(7, 3, -2260664733786),(6, 1, -754130401745),(5, 3, -13158682996648),(4, 1, -3147041742571),(3, 2, -10013367725526),(2, 1, -5007067523085),(1, 1, -5007067523085),(0, 1, -5007259353246)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,66,[]⟩]
def batchB001 : List Choice := [⟨3,35,[]⟩,⟨5,41,[]⟩]
def batchB003 : List Choice := [⟨7,19,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨18,2,[]⟩,⟨19,1,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R02177

namespace NOTTKernel.R02177
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02177

namespace NOTTKernel.R02177
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02177

namespace NOTTKernel.R02177
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02177

namespace NOTTKernel.R02177
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02177

namespace NOTTKernel.R02177
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02177

namespace NOTTKernel.R02177
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02177

namespace NOTTKernel.R02177
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R02177

namespace NOTTKernel.R02177
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,15,23],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02177
