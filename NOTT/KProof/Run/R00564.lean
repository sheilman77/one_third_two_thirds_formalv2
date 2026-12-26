import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,15,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013575828833,[],[[300674755529600000,0,4,5],[34094487137390000,7,2,3],[8717750861300000,4,4,5],[1707928130311000000000,5,3,5],[89434904602050000000,25,6,20,157],[19394041190000000,1,0],[19394041190000000,1,1],[19394041190000000,1,2],[19394041190000000,1,3],[19394041190000000,1,4],[19394041190000000,1,5],[19394041190000000,1,6]]⟩
def wire : List Int := (([7,4,-13947636962201,19,0,0,0,1802273920871,0,0,1,1,1,4355681124863,0,1,0,-2553407203992,2,1,1,1806681039380,0,1,0,-4407118509,3,2,1,4360088243372,0,2,2,-5106814407984,1,-8814237018,5,2,1,96874529206,0,1,1,8517613191314,7,3,1,101281647715] ++ [0,2,5,-13221355527,3,12776419786971,9,2,1,4347334173861,0,1,1,16693902004,11,3,1,4351741292370,0,2,9,-13221355527,3,25040853006,13,3,1,88527578204,0,2,9,12776419786971,5,25040853006,15,4,1,99281219341,0,3,13,-43014564548,11,17009840292116,7,8001713496,18,2]) ++ ([1,1711217604021,0,1,2,190926870718,19,3,1,4264624808013,0,2,18,-7660221611976,3,286390306077,23,4,1,5818212356,0,2,19,17035226382628,7,381853741436,27,4,1,4256277857011,0,2,19,33387804008,11,381853741436,31,5,1,3817783982,0,3,27,21262300365145,23,10002141870,15,477317176795] ++ [47,5,1,1886100931519,0,1,15,-5927351005594,63,6,1,1790637496160,0,2,47,572780612154,31,-10720918273068,111,6,1,95463435359,0,1,47,10743824976960,127,7,1,0,0,2,111,668244047513,63,12534462473120]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,111,127],19,127,-13947636962201,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1802273920871,0,8156384715153,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,111,127]⟩] [⟨1,4355681124863,0,10709791919145,[(0, -2553407203992)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,111,127]⟩]) (HAppend.hAppend [⟨2,1806681039380,0,9875005462345,[(0, -4407118509)],[2,3,7,11,15,18,19,23,27,31,47,63,111,127]⟩] [⟨3,4360088243372,0,14981819870329,[(2, -5106814407984),(1, -8814237018)],[3,7,11,15,19,23,27,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,96874529206,0,2192178727831,[(1, 8517613191314)],[5,7,13,15,23,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,101281647715,0,2205400083358,[(5, -13221355527),(3, 12776419786971)],[7,15,23,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4347334173861,0,15024266599270,[(1, 16693902004)],[9,11,13,15,27,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4351741292370,0,19300701668963,[(9, -13221355527),(3, 25040853006)],[11,15,27,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,88527578204,0,2247846812299,[(9, 12776419786971),(5, 25040853006)],[13,15,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,99281219341,0,2290861376847,[(13, -43014564548),(11, 17009840292116),(7, 8001713496)],[15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,1711217604021,0,11198551112574,[(2, 190926870718)],[18,19,23,27,31,63,127]⟩]) (HAppend.hAppend [⟨11,4264624808013,0,18858772724550,[(18, -7660221611976),(3, 286390306077)],[19,23,27,31,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5818212356,0,1823546341922,[(19, 17035226382628),(7, 381853741436)],[23,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,4256277857011,0,23075844565197,[(19, 33387804008),(11, 381853741436)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3817783982,0,1813544200052,[(27, 21262300365145),(23, 10002141870),(15, 477317176795)],[31,63,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,1886100931519,0,11412069024473,[(15, -5927351005594)],[47,63,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1790637496160,0,12534462473120,[(47, 572780612154),(31, -10720918273068)],[63,127]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨17,95463435359,0,668244047513,[(47, 10743824976960)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(111, 668244047513),(63, 12534462473120)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,111]⟩
def initial : Sparse.Cells := [(18, 36, 47491115101083),(17, 8, 7804231605599),(16, 28, -316624018131980),(15, 8, -78146368210081),(14, 20, -28641529357771),(13, 6, -107187757270996),(12, 6, -22178564377896),(11, 3, -56417275101719),(10, 1, -13761117209992),(9, 8, -30727560165329),(8, 2, -11666320599091),(7, 3, -52016206805609),(6, 1, -16484350264189),(5, 3, -18012529648369),(4, 1, -7983430974879),(3, 2, -35568716891905),(2, 1, -13952044080710),(1, 1, -16501044166193),(0, 1, -13947636962201)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,77,[]⟩,⟨2,16,[]⟩]
def batchB002 : List Choice := [⟨3,13,[]⟩]
def batchB003 : List Choice := [⟨5,83,[]⟩]
def batchB004 : List Choice := [⟨7,20,[]⟩,⟨9,9,[]⟩,⟨11,0,[]⟩,⟨13,13,[]⟩,⟨15,4,[]⟩,⟨18,1,[]⟩,⟨19,0,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R00564

namespace NOTTKernel.R00564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00564

namespace NOTTKernel.R00564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00564

namespace NOTTKernel.R00564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00564

namespace NOTTKernel.R00564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00564

namespace NOTTKernel.R00564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00564

namespace NOTTKernel.R00564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00564

namespace NOTTKernel.R00564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00564

namespace NOTTKernel.R00564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB004))
end NOTTKernel.R00564

namespace NOTTKernel.R00564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,15,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00564
