import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,55],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003037843616,[],[[401976982929500000,0,3,4],[555060704327600000,0,4,5],[366995104360000000,1,6],[3936830778970000000,1,7],[3797304520000000,1,0],[3797304520000000,1,1],[3797304520000000,1,2],[3797304520000000,1,3],[3797304520000000,1,4],[3797304520000000,1,5]]⟩
def wire : List Int := (([8,7,-7196389228722,22,0,0,0,432660971045,0,0,1,1,0,432281240593,0,1,0,379730452,2,1,0,432281240593,0,1,0,379730452,3,2,1,431901510141,0,2,2,759460904,1,759460904,5,2,1,431901510141,0,1,1,759460904,7,3,1,431521779689] ++ [0,2,5,1139191356,3,1139191356,11,3,1,431521779689,0,1,3,1139191356,15,4,1,431142049237,0,2,11,1518921808,7,1518921808,21,3,1,431521779689,0,1,5,4020909020651,23,4,1,431142049237,0,2,21,1518921808,7,4021288751103,31,5,1,430762318785,0,2]) ++ ([23,1898652260,15,1898652260,37,3,1,431521779689,0,1,5,5551746234632,39,4,1,431142049237,0,2,37,1518921808,7,5552125965084,47,5,1,430762318785,0,2,39,1898652260,15,5552505695536,53,4,1,431142049237,0,2,37,4021288751103,21,1518921808,55,5,1,430762318785,0,3] ++ ([53,1898652260,39,4021668481555,23,1898652260,63,6,1,430382588333,0,3,55,2278382712,47,2278382712,31,2278382712,95,6,1,394062808349,0,1,31,220197062616,127,7,1,393683077897,0,2,95,2658113164,63,256896573052,183,6,1,37079240888,0,1,55,2362098467382,191,7,1,36699510436] ++ [0,2,183,2658113164,63,2755781545279,255,8,1,0,0,2,191,293596083488,127,3149464623176])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,183,191,255],22,255,-7196389228722,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,432660971045,0,3057351968259,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,183,191,255]⟩] [⟨1,432281240593,0,3056972237807,[(0, 379730452)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,432281240593,0,3056972237807,[(0, 379730452)],[2,3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend [⟨3,431901510141,0,3056212776903,[(2, 759460904),(1, 759460904)],[3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,431901510141,0,3056212776903,[(1, 759460904)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,431521779689,0,3055073585547,[(5, 1139191356),(3, 1139191356)],[7,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,431521779689,0,3055073585547,[(3, 1139191356)],[11,15,31,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,431142049237,0,3053554663739,[(11, 1518921808),(7, 1518921808)],[15,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,431521779689,0,2661770238102,[(5, 4020909020651)],[21,23,31,53,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,431142049237,0,2660251316294,[(21, 1518921808),(7, 4021288751103)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,430762318785,0,3051656011479,[(23, 1898652260),(15, 1898652260)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,431521779689,0,3055073585547,[(5, 5551746234632)],[37,39,47,53,55,63,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,431142049237,0,3053554663739,[(37, 1518921808),(7, 5552125965084)],[39,47,55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,430762318785,0,3051656011479,[(39, 1898652260),(15, 5552505695536)],[47,63,127,191,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,431142049237,0,2660251316294,[(37, 4021288751103),(21, 1518921808)],[53,55,63,127,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,430762318785,0,2658352664034,[(53, 1898652260),(39, 4021668481555),(23, 1898652260)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,430382588333,0,3049377628767,[(55, 2278382712),(47, 2278382712),(31, 2278382712)],[63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,394062808349,0,3152122736340,[(31, 220197062616)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,393683077897,0,3149464623176,[(95, 2658113164),(63, 256896573052)],[127,255]⟩] (List.replicate 55 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,37079240888,0,296254196652,[(55, 2362098467382)],[183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,36699510436,0,293596083488,[(183, 2658113164),(63, 2755781545279)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(191, 293596083488),(127, 3149464623176)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,183,191]⟩
def initial : Sparse.Cells := [(21, 75, 50521051225524),(20, 38, 29562909180736),(19, 10, 19664785463730),(18, 37, -106728700185268),(17, 9, -46655386566754),(16, 28, -67290340682446),(15, 10, -3956199210090),(14, 2, -795037146538),(13, 9, -14760776057994),(12, 4, -6567939523704),(11, 1, -1643503802734),(10, 9, -48637160130298),(9, 4, -12691288379628),(8, 1, -3174341016715),(7, 5, -35962959621010),(6, 2, -14388221692020),(5, 3, -21582332538030),(4, 1, -7195250037366),(3, 2, -14390500074732),(2, 1, -7196009498270),(1, 1, -7196009498270),(0, 1, -7196389228722)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,64,[]⟩,⟨5,27,[]⟩]
def batchB002 : List Choice := [⟨7,18,[]⟩,⟨11,26,[21]⟩,⟨15,9,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R08425

namespace NOTTKernel.R08425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08425

namespace NOTTKernel.R08425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08425

namespace NOTTKernel.R08425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08425

namespace NOTTKernel.R08425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08425

namespace NOTTKernel.R08425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08425

namespace NOTTKernel.R08425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R08425

namespace NOTTKernel.R08425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,55],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08425
