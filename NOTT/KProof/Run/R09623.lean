import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,63,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨10270260000000000,102725313234471067140,[1,1,1,2,1,3,2,5,1,4,9,5,14,5,19,14,33,19,52],[[444131828810970300000000,0,4,5],[452775631005429732000000,0,7,8],[2984944691431206504000000,15],[41851846588998045600000000,32,8,100,953,9530,5],[25236927190074600000000,1,0],[25236927190074600000000,1,1],[25236927190074600000000,1,2],[25236927190074600000000,1,3],[25236927190074600000000,1,4],[25236927190074600000000,1,5],[25236927190074600000000,1,6],[25236927190074600000000,1,7],[25236927190074600000000,1,8],[1,33,5,0,89548340742936195120000000000],[1,34,5,1,89548340742936195120000000000],[1,33,7,0,89548340742936195120000000000],[1,34,7,1,29849446914312065040000000000],[1,33,15,0,89548340742936195120000000000],[1,34,15,1,17909668148587239024000000000],[1,33,21,0,89548340742936195120000000000],[1,34,21,1,89548340742936195120000000000],[1,33,23,0,179096681485872390240000000000],[1,34,23,1,44774170371468097560000000000],[1,33,31,0,268645022228808585360000000000],[1,34,31,1,29849446914312065040000000000],[1,33,47,0,89548340742936195120000000000],[1,34,47,1,17909668148587239024000000000],[1,33,63,0,358193362971744780480000000000],[1,34,63,1,25585240212267484320000000000],[1,33,111,0,89548340742936195120000000000],[1,34,111,1,17909668148587239024000000000],[1,33,127,0,447741703714680975600000000000],[1,34,127,1,23565352827088472400000000000],[1,33,191,0,358193362971744780480000000000],[1,34,191,1,25585240212267484320000000000],[1,33,255,0,805935066686425756080000000000],[1,34,255,1,24422274748073507760000000000],[1,33,383,0,447741703714680975600000000000],[1,34,383,1,23565352827088472400000000000],[1,33,511,0,1253676770401106731680000000000],[1,34,511,1,24109168661559744840000000000]]⟩
def wire : List Int := (([9,7,-1289010028528,19,0,0,0,409716783545,0,0,1,1,0,409471055324,0,1,0,245728221,2,1,0,409471055324,0,1,0,245728221,3,2,1,409225327103,0,2,2,491456442,1,491456442,5,2,1,409225327103,-8719189265212,1,1,491456442,7,3,1,408979598882] ++ [-2906396421738,2,5,737184663,3,737184663,11,3,1,408979598882,0,1,3,737184663,15,4,1,408733870661,-1743837853043,2,11,982912884,7,982912884,21,3,1,408979598882,-8719189265212,1,5,737184663,23,4,1,408733870661,-4359594632606,2,21,982912884,7,982912884,31,5,1,408488142440,-2906396421738,2]) ++ ([23,1228641105,15,1228641105,47,5,1,408488142440,-1743837853043,1,15,433673222655,63,6,1,408242414219,-2491196932918,2,47,1474369326,31,1474369326,111,6,1,408242414219,-1743837853043,1,47,1474369326,127,7,1,407996685998,-2294523490846,2,111,1720097547,63,1720097547,191,7,1,407996685998,-2491196932918,1,63,1720097547] ++ [255,8,1,407750957777,-2377960708695,2,191,1965825768,127,1965825768,383,8,1,245728221,-2294523490846,1,127,3702868585898,511,9,1,0,-2347474032942,2,383,2211553989,255,3669758619993]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,191,255,383,511],19,511,-1289010028528,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,409716783545,0,3678604835949,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,191,255,383,511]⟩] [⟨1,409471055324,0,3678359107728,[(0, 245728221)],[1,3,5,7,11,15,21,23,31,47,63,111,127,191,255,383,511]⟩]) (HAppend.hAppend [⟨2,409471055324,0,3678359107728,[(0, 245728221)],[2,3,7,11,15,23,31,47,63,111,127,191,255,383,511]⟩] [⟨3,409225327103,0,3677867651286,[(2, 491456442),(1, 491456442)],[3,7,11,15,23,31,47,63,111,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,409225327103,-8719189265212,3677867651286,[(1, 491456442)],[5,7,15,21,23,31,47,63,111,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,408979598882,-2906396421738,3677130466623,[(5, 737184663),(3, 737184663)],[7,15,23,31,47,63,111,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,408979598882,0,3677130466623,[(3, 737184663)],[11,15,31,47,63,111,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,408733870661,-1743837853043,3676147553739,[(11, 982912884),(7, 982912884)],[15,31,47,63,111,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,408979598882,-8719189265212,3677130466623,[(5, 737184663)],[21,23,31,63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,408733870661,-4359594632606,3676147553739,[(21, 982912884),(7, 982912884)],[23,31,63,127,191,255,383,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,408488142440,-2906396421738,3674918912634,[(23, 1228641105),(15, 1228641105)],[31,63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,408488142440,-1743837853043,3674918912634,[(15, 433673222655)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,408242414219,-2491196932918,3673444543308,[(47, 1474369326),(31, 1474369326)],[63,127,191,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨13,408242414219,-1743837853043,3673444543308,[(47, 1474369326)],[111,127,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,407996685998,-2294523490846,3671724445761,[(111, 1720097547),(63, 1720097547)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,407996685998,-2491196932918,3671724445761,[(63, 1720097547)],[191,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,407750957777,-2377960708695,3669758619993,[(191, 1965825768),(127, 1965825768)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨17,245728221,-2294523490846,2211553989,[(127, 3702868585898)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,-2347474032942,0,[(383, 2211553989),(255, 3669758619993)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,111,127,191,255,383]⟩
def initial : Sparse.Cells := [(18, 52, 13635153000052),(17, 19, 6722539493028),(16, 33, -114231440478561),(15, 14, -50664349089862),(14, 19, -63631963639034),(13, 5, -12976215036900),(12, 14, -50688430455520),(11, 5, -12983586883530),(10, 9, -37725484742559),(9, 4, -22584589515696),(8, 1, -10006724924414),(7, 5, -15151952996805),(6, 2, -2575071318404),(5, 3, -12581796242820),(4, 1, -10007462109077),(3, 2, -2576545687730),(2, 1, -1288764300307),(1, 1, -1288764300307),(0, 1, -1289010028528)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,58,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,20,[]⟩,⟨23,3,[]⟩]
def batchB007 : List Choice := [⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R09623

namespace NOTTKernel.R09623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09623

namespace NOTTKernel.R09623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09623

namespace NOTTKernel.R09623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09623

namespace NOTTKernel.R09623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09623

namespace NOTTKernel.R09623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09623

namespace NOTTKernel.R09623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R09623

namespace NOTTKernel.R09623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,63,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09623
