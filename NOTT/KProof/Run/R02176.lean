import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,15,19],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002272404560,[],[[209738324907300000,0,1,2],[370191863688300000,0,2,3],[384457688202100000,0,3,4],[13633802528000000,0,5,6],[49897013790000000,1,5],[2154427638090000000,1,6],[3246292230000000,1,0],[3246292230000000,1,1],[3246292230000000,1,2],[3246292230000000,1,3],[3246292230000000,1,4]]⟩
def wire : List Int := (([7,2,-5108560978567,22,0,0,0,222055611303,0,0,1,1,0,221730982080,0,1,0,324629223,2,1,1,221730982080,0,1,0,324629223,3,2,1,221406352857,0,2,2,649258446,1,649258446,5,2,1,221406352857,0,1,1,2098032507519,7,3,1,221081723634] ++ [0,2,5,973887669,3,973887669,9,2,1,221406352857,0,1,1,3702567895329,11,3,1,221081723634,0,2,9,973887669,3,3702892524552,13,3,1,221081723634,0,2,9,2098357136742,5,973887669,15,4,1,220757094411,0,3,13,1298516892,11,1298516892,7,1298516892,18,2]) ++ ([1,221406352857,0,1,2,3845226140467,19,3,1,221081723634,0,2,18,973887669,3,3845550769690,23,4,1,220757094411,0,2,19,1298516892,7,3845875398913,27,4,1,220757094411,0,2,19,3703217153775,11,1298516892,31,5,1,220432465188,0,3,27,1623146115,23,1623146115,15,1623146115] ++ ([47,5,1,215767393032,0,1,15,24948506895,63,6,1,215442763809,0,2,47,1947775338,31,29938208274,83,4,1,5638959825,0,1,19,998109080516,87,5,1,5314330602,0,2,83,1623146115,23,1213551844325,91,5,1,5314330602,0,2,83,3703541782998,27,1213551844325,95,6] ++ [1,4989701379,0,3,91,1947775338,87,1947775338,31,1428994608134,127,7,1,0,0,2,95,34927909653,63,1508099346663])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,83,87,91,95,127],22,127,-5108560978567,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,222055611303,0,1468791956132,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,83,87,91,95,127]⟩] [⟨1,221730982080,0,1468467326909,[(0, 324629223)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,83,87,91,95,127]⟩]) (HAppend.hAppend [⟨2,221730982080,0,1468467326909,[(0, 324629223)],[2,3,7,11,15,18,19,23,27,31,47,63,83,87,91,95,127]⟩] [⟨3,221406352857,0,1467818068463,[(2, 649258446),(1, 649258446)],[3,7,11,15,19,23,27,31,47,63,83,87,91,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,221406352857,0,1467818068463,[(1, 2098032507519)],[5,7,13,15,23,31,47,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,221081723634,0,1466844180794,[(5, 973887669),(3, 973887669)],[7,15,23,31,47,63,87,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,221406352857,0,1252699933877,[(1, 3702567895329)],[9,11,13,15,27,31,47,63,91,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,221081723634,0,1251726046208,[(9, 973887669),(3, 3702892524552)],[11,15,27,31,47,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,221081723634,0,1466844180794,[(9, 2098357136742),(5, 973887669)],[13,15,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,220757094411,0,1465545663902,[(13, 1298516892),(11, 1298516892),(7, 1298516892)],[15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,221406352857,0,1037581799291,[(2, 3845226140467)],[18,19,23,27,31,63,83,87,91,95,127]⟩] [⟨11,221081723634,0,1036607911622,[(18, 973887669),(3, 3845550769690)],[19,23,27,31,63,83,87,91,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,220757094411,0,1250427529316,[(19, 1298516892),(7, 3845875398913)],[23,31,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,220757094411,0,1250427529316,[(19, 3703217153775),(11, 1298516892)],[27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,220432465188,0,1463922517787,[(27, 1623146115),(23, 1623146115),(15, 1623146115)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,215767393032,0,1510047122001,[(15, 24948506895)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,215442763809,0,1508099346663,[(47, 1947775338),(31, 29938208274)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 19 (default : Site)) [⟨17,5638959825,0,38498831106,[(19, 998109080516)],[83,87,91,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,5314330602,0,36875684991,[(83, 1623146115),(23, 1213551844325)],[87,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5314330602,0,36875684991,[(83, 3703541782998),(27, 1213551844325)],[91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨20,4989701379,0,34927909653,[(91, 1947775338),(87, 1947775338),(31, 1428994608134)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(95, 34927909653),(63, 1508099346663)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,83,87,91,95]⟩
def initial : Sparse.Cells := [(21, 66, 30853260864886),(20, 38, 28291896865238),(19, 9, 20713509042207),(18, 9, 1027355205396),(17, 3, -791781722076),(16, 28, -40992678273730),(15, 8, -19543105140785),(14, 20, -22063919501129),(13, 6, 3113354349339),(12, 6, -5467043576823),(11, 3, -3786108963624),(10, 1, -1263010208877),(9, 8, -19742693195945),(8, 2, -2316541271429),(7, 3, -4214083699038),(6, 1, -1405668454015),(5, 3, -13222456360614),(4, 1, -3010203841825),(3, 2, -10215174181796),(2, 1, -5108236349344),(1, 1, -5108236349344),(0, 1, -5108560978567)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,68,[]⟩]
def batchB001 : List Choice := [⟨3,40,[]⟩,⟨5,25,[]⟩,⟨7,25,[13,22]⟩]
def batchB004 : List Choice := [⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,4,[]⟩,⟨18,6,[3]⟩,⟨19,6,[2,3]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨83,26,[1,2,3,4,5,6,7,11,15,19,23]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R02176

namespace NOTTKernel.R02176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02176

namespace NOTTKernel.R02176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02176

namespace NOTTKernel.R02176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02176

namespace NOTTKernel.R02176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02176

namespace NOTTKernel.R02176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02176

namespace NOTTKernel.R02176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02176

namespace NOTTKernel.R02176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R02176

namespace NOTTKernel.R02176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,15,19],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02176
