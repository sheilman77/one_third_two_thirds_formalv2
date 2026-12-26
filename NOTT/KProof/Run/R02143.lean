import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,27],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001146917982,[],[[190926169206100000,0,1,2],[350407811008100000,0,2,3],[431727630149300000,0,3,4],[2695477417910000000,1,6],[1638454260000000,1,0],[1638454260000000,1,1],[1638454260000000,1,2],[1638454260000000,1,3],[1638454260000000,1,4],[1638454260000000,1,5]]⟩
def wire : List Int := (([7,2,-5505303457780,22,0,0,0,270530814347,0,0,1,1,0,270366968921,0,1,0,163845426,2,1,1,270366968921,0,1,0,163845426,3,2,1,270203123495,0,2,2,327690852,1,327690852,5,2,1,270203123495,0,1,1,1909589382913,7,3,1,270039278069] ++ [0,2,5,491536278,3,491536278,9,2,1,270203123495,0,1,1,3504405800933,11,3,1,270039278069,0,2,9,491536278,3,3504569646359,13,3,1,270039278069,0,2,9,1909753228339,5,491536278,15,4,1,269875432643,0,3,13,655381704,11,655381704,7,655381704,18,2]) ++ ([1,270203123495,0,1,2,4317603992345,19,3,1,270039278069,0,2,18,491536278,3,4317767837771,23,4,1,269875432643,0,2,19,655381704,7,4317931683197,27,4,1,269875432643,0,2,19,3504733491785,11,655381704,31,5,1,269711587217,0,3,27,819227130,23,819227130,15,819227130] ++ ([39,4,1,269875432643,0,1,7,655381704,47,5,1,269711587217,0,2,39,819227130,15,819227130,55,5,1,269711587217,0,2,39,4318095528623,23,819227130,63,6,1,269547741791,0,3,55,983072556,47,983072556,31,983072556,91,5,1,327690852,0,1,27,1347738708955] ++ [95,6,1,163845426,0,2,91,983072556,31,1617286450746,127,7,1,0,0,2,95,1146917982,63,1886834192537])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,91,95,127],22,127,-5505303457780,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,270530814347,0,1620891050118,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,91,95,127]⟩] [⟨1,270366968921,0,1620727204692,[(0, 163845426)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127]⟩]) (HAppend.hAppend [⟨2,270366968921,0,1620727204692,[(0, 163845426)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,91,95,127]⟩] [⟨3,270203123495,0,1620399513840,[(2, 327690852),(1, 327690852)],[3,7,11,15,19,23,27,31,39,47,55,63,91,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,270203123495,0,1620399513840,[(1, 1909589382913)],[5,7,13,15,23,31,39,47,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,270039278069,0,1619907977562,[(5, 491536278),(3, 491536278)],[7,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,270203123495,0,1351015617475,[(1, 3504405800933)],[9,11,13,15,27,31,47,63,91,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,270039278069,0,1350524081197,[(9, 491536278),(3, 3504569646359)],[11,15,27,31,47,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,270039278069,0,1619907977562,[(9, 1909753228339),(5, 491536278)],[13,15,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,269875432643,0,1619252595858,[(13, 655381704),(11, 655381704),(7, 655381704)],[15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,270203123495,0,1620399513840,[(2, 4317603992345)],[18,19,23,27,31,55,63,91,95,127]⟩] [⟨11,270039278069,0,1619907977562,[(18, 491536278),(3, 4317767837771)],[19,23,27,31,55,63,91,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,269875432643,0,1619252595858,[(19, 655381704),(7, 4317931683197)],[23,31,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,269875432643,0,1349868699493,[(19, 3504733491785),(11, 655381704)],[27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,269711587217,0,1618433368728,[(27, 819227130),(23, 819227130),(15, 819227130)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,269875432643,0,1888636492223,[(7, 655381704)],[39,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,269711587217,0,1887817265093,[(39, 819227130),(15, 819227130)],[47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,269711587217,0,1887817265093,[(39, 4318095528623),(23, 819227130)],[55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,269547741791,0,1886834192537,[(55, 983072556),(47, 983072556),(31, 983072556)],[63,127]⟩] (List.replicate 27 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,327690852,0,2129990538,[(27, 1347738708955)],[91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨20,163845426,0,1146917982,[(91, 983072556),(31, 1617286450746)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(95, 1146917982),(63, 1886834192537)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,91,95]⟩
def initial : Sparse.Cells := [(21, 66, 14158129606792),(20, 26, 12868766302522),(19, 6, 9040739797575),(18, 40, -74213824264742),(17, 9, -6851601889951),(16, 11, -38877944331722),(15, 3, -14601733318499),(14, 20, -28523600945309),(13, 6, 954307543845),(12, 6, -5209070520101),(11, 3, -3561132251193),(10, 1, -1187535620009),(9, 8, -24285222511653),(8, 2, -3686039276245),(7, 3, -6000726825429),(6, 1, -2000733811421),(5, 3, -14603699463611),(4, 1, -3595550229441),(3, 2, -11009623843004),(2, 1, -5505139612354),(1, 1, -5505139612354),(0, 1, -5505303457780)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,71,[]⟩]
def batchB001 : List Choice := [⟨3,44,[]⟩,⟨5,41,[17,18,23,29,30]⟩]
def batchB003 : List Choice := [⟨7,22,[10,11]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,6,[]⟩,⟨47,4,[1]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R02143

namespace NOTTKernel.R02143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02143

namespace NOTTKernel.R02143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02143

namespace NOTTKernel.R02143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02143

namespace NOTTKernel.R02143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02143

namespace NOTTKernel.R02143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02143

namespace NOTTKernel.R02143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02143

namespace NOTTKernel.R02143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R02143

namespace NOTTKernel.R02143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,27],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02143
