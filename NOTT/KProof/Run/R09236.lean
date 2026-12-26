import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020584989304,[],[[115638587040400000,4,4,5],[44218070647980000,7,5,6],[25645880042270000000,1,7],[1859792184234000000000,5,6,7],[25731236630000000,1,0],[25731236630000000,1,1],[25731236630000000,1,2],[25731236630000000,1,3],[25731236630000000,1,4],[25731236630000000,1,5],[25731236630000000,1,6]]⟩
def wire : List Int := (([8,7,-22178243840784,20,0,0,0,2582599869865,0,0,1,1,0,2580026746202,0,1,0,2573123663,2,1,0,2580026746202,0,1,0,2573123663,3,2,1,2577453622539,0,2,2,5146247326,1,5146247326,5,2,1,2661638513905,0,1,1,-163223535406,7,3,1,2659065390242] ++ [0,2,5,7719370989,3,-244835303109,11,3,1,5533712829066,0,1,3,-8868777619581,15,4,1,5699509488135,0,2,11,-663186636276,7,-12161776391572,21,3,1,1418494628473,0,1,5,3729431656296,23,4,1,1415921504810,0,2,21,10292494652,7,4972575541728,31,5,1,4456365602703,0,2]) ++ ([23,-15202220489465,15,6215719427160,47,5,1,1248290132758,0,1,15,22256096776885,63,6,1,5146247326,0,2,47,7458863312592,31,26707316132262,75,4,1,6233362401733,0,1,11,-2798598290668,79,5,1,6399159060802,0,2,75,-828983295345,15,-3498247863335,95,6,1,5156015175370,0,2,79,7458863312592] ++ [31,-4197897436002,111,6,1,1947939705425,0,2,79,26707316132262,47,-4197897436002,127,7,1,704795819993,0,3,111,8702007198024,95,31158535487639,63,-4897547008669,223,7,1,4451219355377,0,1,95,4933570739951,255,8,1,0,0,2,223,35609754843016,127,5638366559944]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,223,255],20,255,-22178243840784,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2582599869865,0,15824988933277,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,223,255]⟩] [⟨1,2580026746202,0,15822415809614,[(0, 2573123663)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,2580026746202,0,16978801680017,[(0, 2573123663)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,223,255]⟩] [⟨3,2577453622539,0,16973655432691,[(2, 5146247326),(1, 5146247326)],[3,7,11,15,23,31,47,63,75,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2661638513905,0,15985639345020,[(1, -163223535406)],[5,7,15,21,23,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2659065390242,0,17218490735800,[(5, 7719370989),(3, -244835303109)],[7,15,23,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5533712829066,0,29792593004476,[(3, -8868777619581)],[11,15,31,47,63,75,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5699509488135,0,30455779640752,[(11, -663186636276),(7, -12161776391572)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1418494628473,0,12256207688724,[(5, 3729431656296)],[21,23,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,1415921504810,0,12245915194072,[(21, 10292494652),(7, 4972575541728)],[23,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4456365602703,0,27448135683537,[(23, -15202220489465),(15, 6215719427160)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1248290132758,0,8199682863867,[(15, 22256096776885)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5146247326,0,740819551275,[(47, 7458863312592),(31, 26707316132262)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨13,6233362401733,0,40218706594885,[(11, -2798598290668)],[75,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,6399159060802,0,41047689890230,[(75, -828983295345),(15, -3498247863335)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5156015175370,0,36796902047583,[(79, 7458863312592),(31, -4197897436002)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,1947939705425,0,14340373757968,[(79, 26707316132262),(47, -4197897436002)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,704795819993,0,5638366559944,[(111, 8702007198024),(95, 31158535487639),(63, -4897547008669)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨18,4451219355377,0,35609754843016,[(95, 4933570739951)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 35609754843016),(127, 5638366559944)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(19, 58, 216330892091820),(18, 16, -428134933396644),(17, 42, -162101647517440),(16, 12, -143687199143936),(15, 16, -507072065235860),(14, 7, -253877207720819),(13, 2, -67675800760088),(12, 14, -45737379194790),(11, 5, -55771717168941),(10, 9, -267625823779167),(9, 4, -70843337903741),(8, 1, -18609462596231),(7, 5, -167052201053366),(6, 2, -62078604178752),(5, 3, -67161894427346),(4, 1, -22338894252527),(3, 2, -44341048939590),(2, 1, -22175670717121),(1, 1, -22175670717121),(0, 1, -22178243840784)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09236

namespace NOTTKernel.R09236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09236

namespace NOTTKernel.R09236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09236

namespace NOTTKernel.R09236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09236

namespace NOTTKernel.R09236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09236

namespace NOTTKernel.R09236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09236

namespace NOTTKernel.R09236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09236
