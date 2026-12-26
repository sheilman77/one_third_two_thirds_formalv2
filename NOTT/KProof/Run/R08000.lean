import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08000
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,63,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005668659801,[],[[50000000000000000,7,5,6],[1830410714286000000000,5,6,8],[158479464285700000000,26,8,20,177],[6298510890000000,1,0],[6298510890000000,1,1],[6298510890000000,1,2],[6298510890000000,1,3],[6298510890000000,1,4],[6298510890000000,1,5],[6298510890000000,1,6],[6298510890000000,1,7],[6298510890000000,1,8]]⟩
def wire : List Int := ([9,1,-26421167864909,15,0,0,0,3175257945515,0,0,1,1,1,3174628094426,0,1,0,629851089,2,1,1,3174628094426,0,1,0,629851089,3,2,1,3173998243337,0,2,2,1259702178,1,1259702178,5,2,1,3173998243337,0,1,1,1259702178,7,3,1,3173368392248] ++ ([0,2,5,1889553267,3,1889553267,15,4,1,3172738541159,0,1,7,2519404356,31,5,1,6245269404356,0,1,15,-15362654315985,63,6,1,1889553267,0,1,31,37460279106534,95,6,1,7583818124695,0,1,31,-8031292322034,127,7,1,1340438273606,0,2,95,43703658957623,63,-9369841042373] ++ [191,7,1,1259702178,0,1,63,4408957623,255,8,1,1339808422517,0,2,191,-10708389762712,127,5038808712,383,8,1,629851089,0,1,127,10718467380136,511,9,1,0,0,2,383,5668659801,255,12058275802653]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,191,255,383,511],15,511,-26421167864909,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3175257945515,0,23458218299003,[],[0,1,2,3,5,7,15,31,63,95,127,191,255,383,511]⟩] (HAppend.hAppend [⟨1,3174628094426,0,23457588447914,[(0, 629851089)],[1,3,5,7,15,31,63,95,127,191,255,383,511]⟩] [⟨2,3174628094426,0,23457588447914,[(0, 629851089)],[2,3,7,15,31,63,95,127,191,255,383,511]⟩])) (HAppend.hAppend [⟨3,3173998243337,0,23456328745736,[(2, 1259702178),(1, 1259702178)],[3,7,15,31,63,95,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3173998243337,0,23456328745736,[(1, 1259702178)],[5,7,15,31,63,95,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3173368392248,0,23454439192469,[(5, 1889553267),(3, 1889553267)],[7,15,31,63,95,127,191,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3172738541159,0,23451919788113,[(7, 2519404356)],[15,31,63,95,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,6245269404356,0,38814574104098,[(15, -15362654315985)],[31,63,95,127,191,255,383,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1889553267,0,1354294997564,[(31, 37460279106534)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,7583818124695,0,54427794997560,[(31, -8031292322034)],[95,127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,1340438273606,0,10724136039937,[(95, 43703658957623),(63, -9369841042373)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1259702178,0,1349886039941,[(63, 4408957623)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,1339808422517,0,12058275802653,[(191, -10708389762712),(127, 5038808712)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨13,629851089,0,5668659801,[(127, 10718467380136)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,0,0,0,[(383, 5668659801),(255, 12058275802653)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,63,95,127,191,255,383]⟩
def initial : Sparse.Cells := [(14, 15, 9082399368546),(13, 6, 4934076360042),(12, 9, -104410171174179),(11, 3, -12938506817541),(10, 6, -59376727920774),(9, 3, -149426447976114),(8, 3, -12951733690410),(7, 3, -125332571010012),(6, 3, -79244608062057),(5, 3, -79252166275125),(4, 1, -26419278311642),(3, 2, -52838556623284),(2, 1, -26420538013820),(1, 1, -26420538013820),(0, 1, -26421167864909)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,8,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨15,4,[]⟩,⟨31,3,[]⟩,⟨63,4,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08000

namespace NOTTKernel.R08000
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08000

namespace NOTTKernel.R08000
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08000

namespace NOTTKernel.R08000
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08000

namespace NOTTKernel.R08000
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08000

namespace NOTTKernel.R08000
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08000

namespace NOTTKernel.R08000
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,63,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08000
