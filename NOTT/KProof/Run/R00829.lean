import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,31,2],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012746510827,[],[[11196759342000000,0,5,6],[380290215236900000,4,1,2],[30425651271060000,7,5,6],[152128256355300000000,25,6,20,157],[18209301180000000,1,0],[18209301180000000,1,1],[18209301180000000,1,2],[18209301180000000,1,3],[18209301180000000,1,4],[18209301180000000,1,5],[18209301180000000,1,6]]⟩
def wire : List Int := (([7,4,-21497241922595,23,0,0,0,3332162914622,0,0,1,1,1,3607193261197,0,1,0,-275030346575,2,1,1,6818117786,0,1,0,3325344796836,3,2,1,281848464361,0,2,2,-550060693150,1,6650689593672,5,2,1,7131423206756,0,1,1,-7048459891118,7,3,1,3806078409920] ++ [0,2,5,9976034390508,3,-10572689836677,9,2,1,3605372331079,0,1,1,3641860236,11,3,1,280027534243,0,2,9,9976034390508,3,5462790354,13,3,1,7129602276638,0,2,9,-10572689836677,5,5462790354,15,4,1,3804257479802,0,3,13,13301379187344,11,-14096919782236,7,7283720472,21,3]) ++ ([1,7129602276638,0,1,5,5462790354,23,4,1,3804257479802,0,2,21,13301379187344,7,7283720472,29,4,1,7127781346520,0,2,21,7283720472,13,7283720472,31,5,1,3802436549684,0,3,29,16626723984180,23,9104650590,15,9104650590,63,6,1,1820930118,0,1,31,22803693717396,66,2] ++ ([1,4997187668,0,1,2,115609453656,67,3,1,280027534243,0,2,66,-825091039725,3,117430383774,71,4,1,3804257479802,0,2,67,-14096919782236,7,119251313892,75,4,1,278206604125,0,2,67,7283720472,11,119251313892,79,5,1,3802436549684,0,3,75,-17621149727795,71,9104650590,15,121072244010] ++ [87,5,1,3802436549684,0,2,71,9104650590,23,121072244010,95,6,1,3800615619566,0,3,87,10925580708,79,10925580708,31,122893174128,127,7,1,0,0,2,95,26604309336962,63,12746510826])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,63,66,67,71,75,79,87,95,127],23,127,-21497241922595,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3332162914622,0,11509371990616,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,63,66,67,71,75,79,87,95,127]⟩] [⟨1,3607193261197,0,15384777480602,[(0, -275030346575)],[1,3,5,7,9,11,13,15,21,23,29,31,63,67,71,75,79,87,95,127]⟩]) (HAppend.hAppend [⟨2,6818117786,0,8184027193780,[(0, 3325344796836)],[2,3,7,11,15,23,31,63,66,67,71,75,79,87,95,127]⟩] (HAppend.hAppend [⟨3,281848464361,0,8734087886930,[(2, -550060693150),(1, 6650689593672)],[3,7,11,15,23,31,63,67,71,75,79,87,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7131423206756,0,32808862989792,[(1, -7048459891118)],[5,7,13,15,21,23,29,31,63,71,79,87,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3806078409920,0,22832828599284,[(5, 9976034390508),(3, -10572689836677)],[7,15,23,31,63,71,79,87,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3605372331079,0,18704659487084,[(1, 3641860236)],[9,11,13,15,29,31,63,75,79,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,280027534243,0,8728625096576,[(9, 9976034390508),(3, 5462790354)],[11,15,31,63,75,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,7129602276638,0,36126924066156,[(9, -10572689836677),(5, 5462790354)],[13,15,29,31,63,79,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3804257479802,0,22825544878812,[(13, 13301379187344),(11, -14096919782236),(7, 7283720472)],[15,31,63,79,95,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨10,7129602276638,0,36126924066156,[(5, 5462790354)],[21,23,29,31,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,3804257479802,0,22825544878812,[(21, 13301379187344),(7, 7283720472)],[23,31,63,87,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,7127781346520,0,39443164212402,[(21, 7283720472),(13, 7283720472)],[29,31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,3802436549684,0,22816440228222,[(29, 16626723984180),(23, 9104650590),(15, 9104650590)],[31,63,95,127]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,1820930118,0,12746510826,[(31, 22803693717396)],[63,127]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨15,4997187668,0,8176277870622,[(2, 115609453656)],[66,67,71,75,79,87,95,127]⟩] (HAppend.hAppend [⟨16,280027534243,0,9001368910347,[(66, -825091039725),(3, 117430383774)],[67,71,75,79,87,95,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,3804257479802,0,26624339568260,[(67, -14096919782236),(7, 119251313892)],[71,79,87,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,278206604125,0,8994085189875,[(67, 7283720472),(11, 119251313892)],[75,79,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3802436549684,0,26615234917670,[(75, -17621149727795),(71, 9104650590),(15, 121072244010)],[79,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,3802436549684,0,26615234917670,[(71, 9104650590),(23, 121072244010)],[87,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,3800615619566,0,26604309336962,[(87, 10925580708),(79, 10925580708),(31, 122893174128)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(95, 26604309336962),(63, 12746510826)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,63,66,67,71,75,79,87,95]⟩
def initial : Sparse.Cells := [(22, 60, 66455049265494),(21, 45, -1147417669002153),(20, 10, -257043421860395),(19, 20, -566977606855945),(18, 6, -97735664267720),(17, 6, -168256681781260),(16, 3, -52490058438687),(15, 1, -18056287672103),(14, 15, 16487600441967),(13, 15, -325567805318973),(12, 3, -89950007824063),(11, 4, -89325656958715),(10, 1, -28815269369934),(9, 8, -196281568295815),(8, 2, -61156589615545),(7, 3, -45625210932125),(6, 1, -21768630408934),(5, 3, -73833617937541),(4, 1, -28820732160288),(3, 2, -33843540494407),(2, 1, -18171897125759),(1, 1, -21772272269170),(0, 1, -21497241922595)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,33,[]⟩]
def batchB001 : List Choice := [⟨2,89,[]⟩]
def batchB002 : List Choice := [⟨3,24,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,8,[]⟩,⟨11,5,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨66,15,[]⟩,⟨67,6,[]⟩,⟨71,0,[]⟩,⟨75,2,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R00829

namespace NOTTKernel.R00829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00829

namespace NOTTKernel.R00829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00829

namespace NOTTKernel.R00829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00829

namespace NOTTKernel.R00829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00829

namespace NOTTKernel.R00829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00829

namespace NOTTKernel.R00829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00829

namespace NOTTKernel.R00829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R00829

namespace NOTTKernel.R00829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,31,2],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00829
