import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002514758792,[],[[322432122741600000,0,2,3],[335967449002200000,0,3,4],[321128282691900000,0,4,5],[2050807068990000000,1,6],[3592512560000000,1,0],[3592512560000000,1,1],[3592512560000000,1,2],[3592512560000000,1,3],[3592512560000000,1,4],[3592512560000000,1,5]]⟩
def wire : List Int := (([7,2,-4993634936556,20,0,0,0,207236214435,0,0,1,1,0,206876963179,0,1,0,359251256,2,1,1,206876963179,0,1,0,359251256,3,2,1,206517711923,0,2,2,718502512,1,718502512,5,2,1,206517711923,0,1,1,718502512,7,3,1,206158460667] ++ [0,2,5,1077753768,3,1077753768,9,2,1,206517711923,0,1,1,3225039729928,11,3,1,206158460667,0,2,9,1077753768,3,3225398981184,13,3,1,206158460667,0,2,9,1077753768,5,1077753768,15,4,1,205799209411,0,3,13,1437005024,11,1437005024,7,1437005024,18,2]) ++ ([1,206517711923,0,1,2,3360392992534,19,3,1,206158460667,0,2,18,1077753768,3,3360752243790,23,4,1,205799209411,0,2,19,1437005024,7,3361111495046,27,4,1,205799209411,0,2,19,3225758232440,11,1437005024,31,5,1,205439958155,0,3,27,1796256280,23,1796256280,15,1796256280] ++ [39,4,1,205799209411,0,1,7,3212719831943,47,5,1,205439958155,0,2,39,1796256280,15,3213079083199,55,5,1,205439958155,0,2,39,3361470746302,23,1796256280,63,6,1,205080706899,0,3,55,2155507536,47,2155507536,31,2155507536,127,7,1,0,0,1,63,1435564948293]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,127],20,127,-4993634936556,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,207236214435,0,1443109224669,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,127]⟩] [⟨1,206876963179,0,1442749973413,[(0, 359251256)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,127]⟩]) (HAppend.hAppend [⟨2,206876963179,0,1442749973413,[(0, 359251256)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,127]⟩] [⟨3,206517711923,0,1442031470901,[(2, 718502512),(1, 718502512)],[3,7,11,15,19,23,27,31,39,47,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,206517711923,0,1442031470901,[(1, 718502512)],[5,7,13,15,23,31,39,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,206158460667,0,1440953717133,[(5, 1077753768),(3, 1077753768)],[7,15,23,31,39,47,55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,206517711923,0,1442031470901,[(1, 3225039729928)],[9,11,13,15,27,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,206158460667,0,1440953717133,[(9, 1077753768),(3, 3225398981184)],[11,15,27,31,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,206158460667,0,1440953717133,[(9, 1077753768),(5, 1077753768)],[13,15,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,205799209411,0,1439516712109,[(13, 1437005024),(11, 1437005024),(7, 1437005024)],[15,31,47,63,127]⟩] (List.replicate 2 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,206517711923,0,1442031470901,[(2, 3360392992534)],[18,19,23,27,31,55,63,127]⟩] [⟨11,206158460667,0,1440953717133,[(18, 1077753768),(3, 3360752243790)],[19,23,27,31,55,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,205799209411,0,1439516712109,[(19, 1437005024),(7, 3361111495046)],[23,31,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,205799209411,0,1439516712109,[(19, 3225758232440),(11, 1437005024)],[27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,205439958155,0,1437720455829,[(27, 1796256280),(23, 1796256280),(15, 1796256280)],[31,63,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,205799209411,0,1439516712109,[(7, 3212719831943)],[39,47,55,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,205439958155,0,1437720455829,[(39, 1796256280),(15, 3213079083199)],[47,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,205439958155,0,1437720455829,[(39, 3361470746302),(23, 1796256280)],[55,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,205080706899,0,1435564948293,[(55, 2155507536),(47, 2155507536),(31, 2155507536)],[63,127]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(63, 1435564948293)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63]⟩
def initial : Sparse.Cells := [(19, 40, 8551569105606),(18, 40, -48871028826114),(17, 9, -5023296618489),(16, 11, -6649311839103),(15, 3, -5336278791231),(14, 20, -37284640669962),(13, 6, -515303709414),(12, 6, -9782207603844),(11, 3, -4895414816994),(10, 1, -1632882692766),(9, 8, -27023054482304),(8, 2, -6758637630624),(7, 3, -5301474604812),(6, 1, -1768235955372),(5, 3, -14974438287060),(4, 1, -4992557182788),(3, 2, -9985114365576),(2, 1, -4993275685300),(1, 1, -4993275685300),(0, 1, -4993634936556)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,45,[]⟩,⟨3,23,[]⟩]
def batchB002 : List Choice := [⟨5,41,[]⟩,⟨7,13,[]⟩,⟨9,11,[]⟩,⟨11,6,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,2,[]⟩,⟨27,0,[]⟩]
def batchB012 : List Choice := [⟨31,1,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB012))⟩
end NOTTKernel.R02148

namespace NOTTKernel.R02148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02148

namespace NOTTKernel.R02148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02148

namespace NOTTKernel.R02148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02148

namespace NOTTKernel.R02148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02148

namespace NOTTKernel.R02148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02148

namespace NOTTKernel.R02148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02148

namespace NOTTKernel.R02148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB012))
end NOTTKernel.R02148

namespace NOTTKernel.R02148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02148
