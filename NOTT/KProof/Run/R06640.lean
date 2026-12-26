import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,2,5,7,21],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004265995118,[],[[614124787461300000,0,0,1],[338255831542000000,0,3,4],[17619648860400000,0,5,6],[1235363202000000,4,3,4],[1247921034300000,4,5,6],[13758223950000000000,25,6,20,157],[6094278740000000,1,0],[6094278740000000,1,1],[6094278740000000,1,2],[6094278740000000,1,3],[6094278740000000,1,4],[6094278740000000,1,5],[6094278740000000,1,6]]⟩
def wire : List Int := (([7,1,-5410140305453,21,0,0,0,279430474114,0,0,1,1,1,278821046240,0,1,0,609427874,2,1,1,279720390652,0,1,0,6140957958075,3,2,1,279110962778,0,2,2,1218855748,1,-579833076,5,2,1,279110962778,0,1,1,-579833076,7,3,1,280309365829] ++ [0,2,5,-3595209153,3,-3595209153,10,2,1,265857986347,0,1,2,27724808610,11,3,1,265248558473,0,2,10,1828283622,3,41587212915,15,4,1,266446961524,0,2,11,-4793612204,7,55449617220,21,3,1,290864309026,0,1,5,3347298276676,23,4,1,292062712077,0,2]) ++ ([21,-4793612204,7,3335544930428,31,5,1,278200307772,0,2,23,69312021525,15,-58766731240,39,4,1,266312241100,0,1,7,55988498916,47,5,1,252449836795,0,2,39,69312021525,15,69985623645,55,5,1,278065587348,0,2,39,3323791584180,23,69985623645,63,6,1,264203183043,0,3] ++ ([55,83174425830,47,-70520077488,31,83982748374,85,4,1,26661125983,0,1,21,1233009220776,87,5,1,27859529034,0,2,85,-5992015255,23,1497212403819,95,6,1,13997124729,0,2,87,83174425830,31,1761415586862,119,6,1,13862404305,0,2,87,83982748374,55,1585219098258,127,7,1,0] ++ [0,3,119,97036830135,95,97979873103,63,1849422281301])))
def view : Image := ⟨[0,1,2,3,5,7,10,11,15,21,23,31,39,47,55,63,85,87,95,119,127],21,127,-5410140305453,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,279430474114,0,1837451924234,[],[0,1,2,3,5,7,10,11,15,21,23,31,39,47,55,63,85,87,95,119,127]⟩] [⟨1,278821046240,0,1836842496360,[(0, 609427874)],[1,3,5,7,11,15,21,23,31,39,47,55,63,85,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,279720390652,0,1825388208753,[(0, 6140957958075)],[2,3,7,10,11,15,23,31,39,47,55,63,87,95,119,127]⟩] [⟨3,279110962778,0,1837422329436,[(2, 1218855748),(1, -579833076)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,279110962778,0,1852483136792,[(1, -579833076)],[5,7,15,21,23,31,39,47,55,63,85,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,280309365829,0,1856078345945,[(5, -3595209153),(3, -3595209153)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 2 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,265857986347,0,1797663400143,[(2, 27724808610)],[10,11,15,31,47,63,95,127]⟩] [⟨7,265248558473,0,1795835116521,[(10, 1828283622),(3, 41587212915)],[11,15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,266446961524,0,1800628728725,[(11, -4793612204),(7, 55449617220)],[15,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨9,290864309026,0,1408036784030,[(5, 3347298276676)],[21,23,31,55,63,85,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨10,292062712077,0,1678231982328,[(21, -4793612204),(7, 3335544930428)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,278200307772,0,1859395459965,[(23, 69312021525),(15, -58766731240)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,266312241100,0,1848214225338,[(7, 55988498916)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,252449836795,0,1778902203813,[(39, 69312021525),(15, 69985623645)],[47,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,278065587348,0,1682255928393,[(39, 3323791584180),(23, 69985623645)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,264203183043,0,1849422281301,[(55, 83174425830),(47, -70520077488),(31, 83982748374)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨16,26661125983,0,175027563254,[(21, 1233009220776)],[85,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,27859529034,0,181019578509,[(85, -5992015255),(23, 1497212403819)],[87,95,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,13997124729,0,97979873103,[(87, 83174425830),(31, 1761415586862)],[95,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨19,13862404305,0,97036830135,[(87, 83982748374),(55, 1585219098258)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,0,0,0,[(119, 97036830135),(95, 97979873103),(63, 1849422281301)],[127]⟩]))))))).toArray,[1,2,3,5,7,10,11,15,21,23,31,39,47,55,63,85,87,95,119]⟩
def initial : Sparse.Cells := [(20, 53, 28241590464639),(19, 12, 12669930429367),(18, 15, 5006314935700),(17, 5, 2993112591520),(16, 1, -829803213203),(15, 26, -40153774272419),(14, 7, -1839629591829),(13, 9, -23084686794158),(12, 3, -9931005043651),(11, 10, -16016825653590),(10, 4, -2159941795298),(9, 1, -2062812433979),(8, 6, -13781531556952),(7, 3, -3834529031601),(6, 1, 758542461232),(5, 3, -10098970540399),(4, 1, -5410110710655),(3, 2, -4678074202285),(2, 1, 730817652622),(1, 1, -5409530877579),(0, 1, -5410140305453)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,91,[87,88]⟩]
def batchB001 : List Choice := [⟨2,8,[]⟩,⟨3,13,[]⟩,⟨5,37,[31,32]⟩,⟨7,8,[]⟩,⟨10,4,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,9,[4,5,6]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]
def batchB011 : List Choice := [⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨85,8,[1,2,3,4,5]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB011))⟩
end NOTTKernel.R06640

namespace NOTTKernel.R06640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06640

namespace NOTTKernel.R06640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06640

namespace NOTTKernel.R06640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06640

namespace NOTTKernel.R06640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06640

namespace NOTTKernel.R06640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06640

namespace NOTTKernel.R06640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06640

namespace NOTTKernel.R06640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB011))
end NOTTKernel.R06640

namespace NOTTKernel.R06640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,2,5,7,21],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06640
