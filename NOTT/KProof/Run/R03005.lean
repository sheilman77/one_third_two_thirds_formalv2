import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,13,23],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000602189854,[],[[150107246902600000,0,1,2],[455342622655500000,0,2,3],[335405509120500000,0,3,4],[37534837250500000,0,5,6],[2161838678310000000,1,6],[860271220000000,1,0],[860271220000000,1,1],[860271220000000,1,2],[860271220000000,1,3],[860271220000000,1,4],[860271220000000,1,5]]⟩
def wire : List Int := (([7,2,-5074693846501,20,0,0,0,216700030563,0,0,1,1,0,216614003441,0,1,0,86027122,2,1,1,216614003441,0,1,0,86027122,3,2,1,216527976319,0,2,2,172054244,1,172054244,5,2,1,216527976319,0,1,1,1501244523270,7,3,1,216441949197] ++ [0,2,5,258081366,3,258081366,9,2,1,216527976319,0,1,1,4553598280799,11,3,1,216441949197,0,2,9,258081366,3,4553684307921,13,3,1,216441949197,0,2,9,1501330550392,5,258081366,15,4,1,216355922075,0,3,13,344108488,11,344108488,7,344108488,19,3]) ++ ([1,216441949197,0,1,3,3354313172571,23,4,1,216355922075,0,2,19,344108488,7,3354399199693,27,4,1,216355922075,0,2,19,4553770335043,11,344108488,31,5,1,216269894953,0,3,27,430135610,23,430135610,15,430135610,45,4,1,216355922075,0,1,13,344108488,47,5] ++ [1,216269894953,0,2,45,430135610,15,430135610,63,6,1,216183867831,0,2,47,516162732,31,516162732,87,5,1,172054244,0,1,23,1456267711660,95,6,1,86027122,0,2,87,516162732,31,1672451579491,127,7,1,0,0,2,95,602189854,63,1513287074817]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,87,95,127],20,127,-5074693846501,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,216700030563,0,1515093644379,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,87,95,127]⟩] [⟨1,216614003441,0,1515007617257,[(0, 86027122)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,87,95,127]⟩]) (HAppend.hAppend [⟨2,216614003441,0,1515007617257,[(0, 86027122)],[2,3,7,11,15,19,23,27,31,47,63,87,95,127]⟩] [⟨3,216527976319,0,1514835563013,[(2, 172054244),(1, 172054244)],[3,7,11,15,19,23,27,31,47,63,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,216527976319,0,1514835563013,[(1, 1501244523270)],[5,7,13,15,23,31,45,47,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,216441949197,0,1514577481647,[(5, 258081366),(3, 258081366)],[7,15,23,31,47,63,87,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,216527976319,0,1514835563013,[(1, 4553598280799)],[9,11,13,15,27,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,216441949197,0,1514577481647,[(9, 258081366),(3, 4553684307921)],[11,15,27,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,216441949197,0,1514577481647,[(9, 1501330550392),(5, 258081366)],[13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,216355922075,0,1514233373159,[(13, 344108488),(11, 344108488),(7, 344108488)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,216441949197,0,1457730172734,[(3, 3354313172571)],[19,23,27,31,63,87,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,216355922075,0,1457386064246,[(19, 344108488),(7, 3354399199693)],[23,31,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,216355922075,0,1514233373159,[(19, 4553770335043),(11, 344108488)],[27,31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,216269894953,0,1513803237549,[(27, 430135610),(23, 430135610),(15, 430135610)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨14,216355922075,0,1514233373159,[(13, 344108488)],[45,47,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,216269894953,0,1513803237549,[(45, 430135610),(15, 430135610)],[47,63,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,216183867831,0,1513287074817,[(47, 516162732),(31, 516162732)],[63,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,172054244,0,1118352586,[(23, 1456267711660)],[87,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,86027122,0,602189854,[(87, 516162732),(31, 1672451579491)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(95, 602189854),(63, 1513287074817)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,87,95]⟩
def initial : Sparse.Cells := [(19, 51, 10513527229565),(18, 23, 9432477490900),(17, 5, 183518606946),(16, 28, -41304838722853),(15, 10, -20461540918805),(14, 2, -2592095985955),(13, 18, -20857750360544),(12, 5, 4106073438780),(11, 5, -7097819951354),(10, 2, -3440245185128),(9, 8, -17873746288950),(8, 2, -2592784202931),(7, 3, -1562254371642),(6, 1, -521009538580),(5, 3, -13721460582281),(4, 1, -3573363296109),(3, 2, -10148871530270),(2, 1, -5074607819379),(1, 1, -5074607819379),(0, 1, -5074693846501)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,48,[]⟩,⟨3,27,[]⟩]
def batchB002 : List Choice := [⟨5,70,[1,29,33,63,67]⟩]
def batchB003 : List Choice := [⟨7,30,[1,16,27]⟩,⟨9,0,[]⟩,⟨11,3,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨19,1,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,2,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB003))⟩
end NOTTKernel.R03005

namespace NOTTKernel.R03005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03005

namespace NOTTKernel.R03005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03005

namespace NOTTKernel.R03005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03005

namespace NOTTKernel.R03005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03005

namespace NOTTKernel.R03005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03005

namespace NOTTKernel.R03005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03005

namespace NOTTKernel.R03005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB003))
end NOTTKernel.R03005

namespace NOTTKernel.R03005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,13,23],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03005
