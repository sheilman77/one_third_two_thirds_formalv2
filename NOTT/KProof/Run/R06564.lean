import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10045989949680,[],[[50000000000000000,7,5,6],[2295241970370000000000,5,6,7],[2704758029630000000,27,8688],[57487437100000000,1,0],[57487437100000000,1,1],[57487437100000000,1,2],[57487437100000000,1,3],[57487437100000000,1,4],[57487437100000000,1,5],[57487437100000000,1,6],[57487437100000000,1,7]]⟩
def wire : List Int := (([8,6,-22102688876597,18,0,0,0,2750747979310,-16228548177780,0,1,1,0,2744999235600,-16228548177780,1,0,5748743710,2,1,1,2744999235600,0,1,0,5748743710,3,2,1,2739250491890,0,2,2,11497487420,1,11497487420,5,2,1,2739250491890,-16228548177780,1,1,11497487420,7,3,1,2733501748180] ++ [0,2,5,17246231130,3,17246231130,9,2,1,2739250491890,-16228548177780,1,1,11497487420,11,3,1,2733501748180,0,2,9,17246231130,3,17246231130,13,3,1,2733501748180,-16228548177780,2,9,17246231130,5,17246231130,15,4,1,2727753004470,0,3,13,22994974840,11,22994974840,7,22994974840,23,4]) ++ ([1,6265744974840,0,1,7,-14128972906640,31,5,1,6259996231130,0,2,23,28743718550,15,-17661216133300,63,6,1,11497487420,0,1,31,37490992462260,87,5,1,6669512290390,0,1,23,-2018836577750,95,6,1,6663763546680,0,2,87,34492462260,31,-2422603893300,127,7,1,415264802970,0,2] ++ [95,43739491205970,63,-2826371208850,223,7,1,6248498743710,0,1,95,2906853620790,255,8,1,0,0,2,223,49987989949680,127,3322118423760]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,223,255],18,255,-22102688876597,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2750747979310,-16228548177780,20383010980970,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,223,255]⟩] [⟨1,2744999235600,-16228548177780,20377262237260,[(0, 5748743710)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,2744999235600,0,20377262237260,[(0, 5748743710)],[2,3,7,11,15,23,31,63,87,95,127,223,255]⟩] [⟨3,2739250491890,0,20365764749840,[(2, 11497487420),(1, 11497487420)],[3,7,11,15,23,31,63,87,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2739250491890,-16228548177780,20365764749840,[(1, 11497487420)],[5,7,13,15,23,31,63,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2733501748180,0,20348518518710,[(5, 17246231130),(3, 17246231130)],[7,15,23,31,63,87,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2739250491890,-16228548177780,20365764749840,[(1, 11497487420)],[9,11,13,15,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2733501748180,0,20348518518710,[(9, 17246231130),(3, 17246231130)],[11,15,31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2733501748180,-16228548177780,20348518518710,[(9, 17246231130),(5, 17246231130)],[13,15,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2727753004470,0,20325523543870,[(13, 22994974840),(11, 22994974840),(7, 22994974840)],[15,31,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6265744974840,0,38015483395720,[(7, -14128972906640)],[23,31,63,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6259996231130,0,37986739677170,[(23, 28743718550),(15, -17661216133300)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,11497487420,0,495747214910,[(31, 37490992462260)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,6669512290390,0,47096102091990,[(23, -2018836577750)],[87,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6663763546680,0,47061609629730,[(87, 34492462260),(31, -2422603893300)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,415264802970,0,3322118423760,[(95, 43739491205970),(63, -2826371208850)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨16,6248498743710,0,49987989949680,[(95, 2906853620790)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(223, 49987989949680),(127, 3322118423760)],[255]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,87,95,127,223]⟩
def initial : Sparse.Cells := [(17, 39, 256388262811297),(16, 14, -526653849834298),(15, 25, 157292756075),(14, 14, -567349800525358),(13, 3, -114648017696181),(12, 11, -13755700304797),(11, 11, -426156617389657),(10, 3, -108591507962931),(9, 8, -176361611515976),(8, 2, -76593489184234),(7, 3, -66204589243011),(6, 1, -38313990823247),(5, 3, -66204589243011),(4, 1, -38313990823247),(3, 2, -44170885290934),(2, 1, -22096940132887),(1, 1, -38325488310667),(0, 1, -38331237054377)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,0,[]⟩,⟨9,8,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06564

namespace NOTTKernel.R06564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06564

namespace NOTTKernel.R06564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06564

namespace NOTTKernel.R06564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06564

namespace NOTTKernel.R06564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06564

namespace NOTTKernel.R06564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06564

namespace NOTTKernel.R06564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06564
