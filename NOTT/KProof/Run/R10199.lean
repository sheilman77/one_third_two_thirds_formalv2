import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,3,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10085301474544,[],[[38534088555350000,7,5,6],[25106626843180000000,1,7],[2500000000000000000000,5,6,7],[1146591144465000,28,4,6,5],[106626843180000000,1,0],[106626843180000000,1,1],[106626843180000000,1,2],[106626843180000000,1,3],[106626843180000000,1,4],[106626843180000000,1,5],[106626843180000000,1,6]]⟩
def wire : List Int := (([8,7,-20248800150347,19,0,0,0,2585301474543,0,0,1,1,0,2574638790225,0,1,0,10662684318,2,1,0,2574638790225,0,1,0,10662684318,3,2,1,6021740876951,0,2,2,-6894204173452,1,-6894204173452,5,2,1,2563976105907,0,1,1,21325368636,7,3,1,6011078192633] ++ [0,2,5,-10341306260178,3,31988052954,15,4,1,6000415508315,0,1,7,42650737272,23,4,1,4853824363850,0,1,7,4629015315132,31,5,1,4843161679532,0,2,23,53313421590,15,5786269143915,47,5,1,1178579197419,0,1,15,24109181554480,63,6,1,21325368636,0,2,47,6943522972698]) ++ ([31,28931017865376,67,3,1,6011078192633,0,1,3,31988052954,71,4,1,6000415508315,0,2,67,42650737272,7,42650737272,79,5,1,5989752823997,0,2,71,53313421590,15,53313421590,87,5,1,4843161679532,0,2,71,5786269143915,23,53313421590,95,6,1,4832498995214,0,3,87,63976105908] ++ [79,6943522972698,31,63976105908,111,6,1,1167916513101,0,2,79,28931017865376,47,63976105908,127,7,1,10662684318,0,3,111,8100776801481,95,33752854176272,63,74638790226,255,8,1,0,0,1,127,85301474544]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,255],19,255,-20248800150347,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2585301474543,0,20945977321996,[],[0,1,2,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,255]⟩] [⟨1,2574638790225,0,20935314637678,[(0, 10662684318)],[1,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,2574638790225,0,24393079408722,[(0, 10662684318)],[2,3,7,15,23,31,47,63,67,71,79,87,95,111,127,255]⟩] [⟨3,6021740876951,0,31287283582174,[(2, -6894204173452),(1, -6894204173452)],[3,7,15,23,31,47,63,67,71,79,87,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2563976105907,0,20913989269042,[(1, 21325368636)],[5,7,15,23,31,47,63,71,79,87,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6011078192633,0,31255295529220,[(5, -10341306260178),(3, 31988052954)],[7,15,23,31,47,63,71,79,87,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6000415508315,0,31212644791948,[(7, 42650737272)],[15,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4853824363850,0,29144271551736,[(7, 4629015315132)],[23,31,63,87,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4843161679532,0,29090958130146,[(23, 53313421590),(15, 5786269143915)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1178579197419,0,7103463237468,[(15, 24109181554480)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,21325368636,0,159940264770,[(47, 6943522972698),(31, 28931017865376)],[63,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,6011078192633,0,37213060300263,[(3, 31988052954)],[67,71,79,87,95,111,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6000415508315,0,37170409562991,[(67, 42650737272),(7, 42650737272)],[71,79,87,95,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,5989752823997,0,37117096141401,[(71, 53313421590),(15, 53313421590)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4843161679532,0,33902131756724,[(71, 5786269143915),(23, 53313421590)],[87,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4832498995214,0,33838155650816,[(87, 63976105908),(79, 6943522972698),(31, 63976105908)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1167916513101,0,8186078276025,[(79, 28931017865376),(47, 63976105908)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,10662684318,0,85301474544,[(111, 8100776801481),(95, 33752854176272),(63, 74638790226)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(127, 85301474544)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,67,71,79,87,95,111,127]⟩
def initial : Sparse.Cells := [(18, 42, 391423814081732),(17, 42, 387841152150884),(16, 11, -3613902378045),(15, 22, -485017473524838),(14, 8, -180526772618203),(13, 8, -222950644963408),(12, 5, -138746279017319),(11, 2, -54200707173054),(10, 9, 44129442247458),(9, 3, -12303328655369),(8, 6, -137983905207523),(7, 3, -70871779585229),(6, 3, -84630873318809),(5, 3, -84758825530625),(4, 1, -20216812097393),(3, 2, -54264683278962),(2, 1, -20238137466029),(1, 1, -20238137466029),(0, 1, -20248800150347)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10199

namespace NOTTKernel.R10199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10199

namespace NOTTKernel.R10199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10199

namespace NOTTKernel.R10199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10199

namespace NOTTKernel.R10199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10199

namespace NOTTKernel.R10199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10199

namespace NOTTKernel.R10199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,3,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10199
