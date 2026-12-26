import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00044
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,0,1,3,31],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003385591901,[],[[208776090292400000,0,0,1],[337970653586400000,0,1,2],[275959173920900000,0,2,3],[168557081804000000,0,3,4],[879342692790000000,1,5],[5642653170000000,1,0],[5642653170000000,1,1],[5642653170000000,1,2],[5642653170000000,1,3],[5642653170000000,1,4]]⟩
def wire : List Int := (([6,3,-3967341845485,17,0,0,0,90755595864,0,0,1,1,1,90191330547,0,1,0,564265317,2,1,1,90191330547,0,1,0,2088325168241,3,2,1,89627065230,0,2,2,1128530634,1,1128530634,4,1,1,90191330547,0,1,0,3380270801181,5,2,1,89627065230] ++ [0,2,4,1128530634,1,3380835066498,6,2,1,89627065230,0,2,4,2088889433558,2,1128530634,7,3,1,89062799913,0,3,6,1692795951,5,1692795951,3,1692795951,9,2,1,89627065230,0,1,1,2760720269843,11,3,1,89062799913,0,2,9,1692795951,3,2761284535160,13,3]) ++ ([1,89062799913,0,2,9,3381399331815,5,1692795951,15,4,1,88498534596,0,3,13,2257061268,11,2257061268,7,2257061268,19,3,1,89062799913,0,1,3,1687263613991,23,4,1,88498534596,0,2,19,2257061268,7,1687827879308,27,4,1,88498534596,0,2,19,2761848800477,11,2257061268] ++ [31,5,1,87934269279,0,3,27,2821326585,23,2821326585,15,2821326585,63,6,1,0,0,1,31,527605615674]))
def view : Image := ⟨[0,1,2,3,4,5,6,7,9,11,13,15,19,23,27,31,63],17,63,-3967341845485,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,90755595864,0,536069595429,[],[0,1,2,3,4,5,6,7,9,11,13,15,19,23,27,31,63]⟩] (HAppend.hAppend [⟨1,90191330547,0,535505330112,[(0, 564265317)],[1,3,5,7,9,11,13,15,19,23,27,31,63]⟩] [⟨2,90191330547,0,535505330112,[(0, 2088325168241)],[2,3,6,7,11,15,19,23,27,31,63]⟩])) (HAppend.hAppend [⟨3,89627065230,0,534376799478,[(2, 1128530634),(1, 1128530634)],[3,7,11,15,19,23,27,31,63]⟩] (HAppend.hAppend [⟨4,90191330547,0,535505330112,[(0, 3380270801181)],[4,5,6,7,13,15,23,31,63]⟩] [⟨5,89627065230,0,534376799478,[(4, 1128530634),(1, 3380835066498)],[5,7,13,15,23,31,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨6,89627065230,0,534376799478,[(4, 2088889433558),(2, 1128530634)],[6,7,15,23,31,63]⟩] (HAppend.hAppend [⟨7,89062799913,0,532684003527,[(6, 1692795951),(5, 1692795951),(3, 1692795951)],[7,15,23,31,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,89627065230,0,534376799478,[(1, 2760720269843)],[9,11,13,15,27,31,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,89062799913,0,532684003527,[(9, 1692795951),(3, 2761284535160)],[11,15,27,31,63]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,89062799913,0,532684003527,[(9, 3381399331815),(5, 1692795951)],[13,15,31,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,88498534596,0,530426942259,[(13, 2257061268),(11, 2257061268),(7, 2257061268)],[15,31,63]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,89062799913,0,532684003527,[(3, 1687263613991)],[19,23,27,31,63]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨13,88498534596,0,530426942259,[(19, 2257061268),(7, 1687827879308)],[23,31,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,88498534596,0,530426942259,[(19, 2761848800477),(11, 2257061268)],[27,31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,87934269279,0,527605615674,[(27, 2821326585),(23, 2821326585),(15, 2821326585)],[31,63]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(31, 527605615674)],[63]⟩])))))).toArray,[1,2,3,4,5,6,7,9,11,13,15,19,23,27,31]⟩
def initial : Sparse.Cells := [(16, 25, 7205195433897),(15, 25, -5984944957953),(14, 5, 1536126176398),(13, 8, 281136225088),(12, 2, -2469009968162),(11, 12, -7872740524064),(10, 3, 1006842586052),(9, 3, -1525332640198),(8, 1, -1206057310325),(7, 6, -7381335205134),(6, 2, -376069757356),(5, 2, -1171885027340),(4, 1, -587071044304),(3, 2, -5843537196144),(2, 1, -1879016677244),(1, 1, -3966777580168),(0, 1, -3967341845485)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,53,[]⟩,⟨2,36,[]⟩]
def batchB002 : List Choice := [⟨3,16,[]⟩,⟨4,4,[]⟩,⟨5,6,[]⟩,⟨6,5,[]⟩,⟨7,4,[]⟩,⟨9,4,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,1,[]⟩,⟨19,3,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R00044

namespace NOTTKernel.R00044
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00044

namespace NOTTKernel.R00044
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00044

namespace NOTTKernel.R00044
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00044

namespace NOTTKernel.R00044
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00044

namespace NOTTKernel.R00044
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00044

namespace NOTTKernel.R00044
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R00044

namespace NOTTKernel.R00044
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,0,1,3,31],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00044
