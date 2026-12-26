import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,13,31],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004490606743,[],[[177964373338600000,0,1,2],[433120852777200000,0,2,3],[264603633017500000,0,5,6],[315031747900000,4,1,2],[6199805455940000,7,2,3],[30999027279700000000,25,6,20,157],[6415152490000000,1,0],[6415152490000000,1,1],[6415152490000000,1,2],[6415152490000000,1,3],[6415152490000000,1,4],[6415152490000000,1,5],[6415152490000000,1,6]]⟩
def wire : List Int := (([7,4,-7605318990756,20,0,0,0,624700495447,0,0,1,1,1,778384487919,0,1,0,-153683992472,2,1,1,620679319607,0,1,0,4021175840,3,2,1,774363312079,0,2,2,-307367984944,1,8042351680,5,2,1,6587236836,0,1,1,3323238235552,7,3,1,2566060996] ++ [0,2,5,12063527520,3,2315391753249,9,2,1,1397723518264,0,1,1,3092530467082,11,3,1,1393702342424,0,2,9,12063527520,3,2473191436737,13,3,1,625926267181,0,2,9,4095035486635,5,-1858017091035,15,4,1,621905091341,0,3,13,16084703360,11,3087189004332,7,-2477356121380,18,2]) ++ ([1,620037804358,0,1,2,1283030498,19,3,1,773721796830,0,2,18,-461051977416,3,1924545747,23,4,1,1924545747,0,2,19,3087189004332,7,2566060996,27,4,1,1393060827175,0,2,19,1853852406392,11,2566060996,31,5,1,621263576092,0,3,27,3858986255415,23,-3096695151725,15,3207576245] ++ [45,4,1,625284751932,0,1,13,2566060996,47,5,1,621263576092,0,2,45,20105879200,15,3207576245,63,6,1,620622060843,0,2,47,3849091494,31,3849091494,95,6,1,641515249,0,1,31,6369768695233,127,7,1,0,0,2,95,4490606743,63,4344354425901]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,95,127],20,127,-7605318990756,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,624700495447,0,3266119370811,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,95,127]⟩] [⟨1,778384487919,0,3577508531595,[(0, -153683992472)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,95,127]⟩]) (HAppend.hAppend [⟨2,620679319607,0,3262098194971,[(0, 4021175840)],[2,3,7,11,15,18,19,23,27,31,47,63,95,127]⟩] [⟨3,774363312079,0,3569466179915,[(2, -307367984944),(1, 8042351680)],[3,7,11,15,19,23,27,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6587236836,0,1266137954186,[(1, 3323238235552)],[5,7,13,15,23,31,45,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2566060996,0,1254074426666,[(5, 12063527520),(3, 2315391753249)],[7,15,23,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1397723518264,0,7450663625492,[(1, 3092530467082)],[9,11,13,15,27,31,45,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1393702342424,0,7438600097972,[(9, 12063527520),(3, 2473191436737)],[11,15,27,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,625926267181,0,4367495797000,[(9, 4095035486635),(5, -1858017091035)],[13,15,31,45,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,621905091341,0,4351411093640,[(13, 16084703360),(11, 3087189004332),(7, -2477356121380)],[15,31,47,63,95,127]⟩] (List.replicate 2 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,620037804358,0,3877645392586,[(2, 1283030498)],[18,19,23,27,31,63,95,127]⟩] [⟨11,773721796830,0,4338697370002,[(18, -461051977416),(3, 1924545747)],[19,23,27,31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1924545747,0,1251508365670,[(19, 3087189004332),(7, 2566060996)],[23,31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1393060827175,0,8207189772810,[(19, 1853852406392),(11, 2566060996)],[27,31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,621263576092,0,4348203517395,[(27, 3858986255415),(23, -3096695151725),(15, 3207576245)],[31,63,95,127]⟩] (List.replicate 13 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,625284751932,0,4368309396595,[(13, 2566060996)],[45,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨16,621263576092,0,4348203517395,[(45, 20105879200),(15, 3207576245)],[47,63,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,620622060843,0,4344354425901,[(47, 3849091494),(31, 3849091494)],[63,127]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,641515249,0,4490606743,[(31, 6369768695233)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(95, 4490606743),(63, 4344354425901)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,95]⟩
def initial : Sparse.Cells := [(19, 50, 26033920540936),(18, 20, 32755669335514),(17, 30, -137142193706468),(16, 10, -42617961882142),(15, 2, -6860086746230),(14, 20, -94639704569146),(13, 6, -33515241246144),(12, 6, -29900123050830),(11, 3, -23716844101748),(10, 1, -7600014784418),(9, 8, -35823747504272),(8, 2, -6865218868222),(7, 3, -15367652546560),(6, 1, -4666472516146),(5, 3, -15452544145066),(4, 1, -4435764747676),(3, 2, -15659626431408),(2, 1, -7601297814916),(1, 1, -7759002983228),(0, 1, -7605318990756)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,61,[]⟩]
def batchB001 : List Choice := [⟨2,50,[]⟩,⟨3,22,[]⟩]
def batchB003 : List Choice := [⟨5,26,[]⟩,⟨7,14,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,10,[]⟩,⟨19,6,[]⟩,⟨23,5,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R00546

namespace NOTTKernel.R00546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00546

namespace NOTTKernel.R00546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00546

namespace NOTTKernel.R00546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00546

namespace NOTTKernel.R00546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00546

namespace NOTTKernel.R00546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00546

namespace NOTTKernel.R00546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00546

namespace NOTTKernel.R00546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R00546

namespace NOTTKernel.R00546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,13,31],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00546
