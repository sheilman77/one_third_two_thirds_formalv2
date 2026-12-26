import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09647
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,31,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10082638180909,[],[[50000000000000000,7,6,7],[2500000000000000000000,5,7,8],[25000000000000000000,32,8,100,953,9530,5],[91820201010000000,1,0],[91820201010000000,1,1],[91820201010000000,1,2],[91820201010000000,1,3],[91820201010000000,1,4],[91820201010000000,1,5],[91820201010000000,1,6],[91820201010000000,1,7],[91820201010000000,1,8]]⟩
def wire : List Int := (([9,7,-22684828840664,19,0,0,0,2582638180909,0,0,1,1,0,2573456160808,0,1,0,9182020101,2,1,0,2573456160808,0,1,0,9182020101,3,2,1,2564274140707,0,2,2,18364040202,1,18364040202,5,2,1,2564274140707,0,1,1,18364040202,7,3,1,2555092120606] ++ [0,2,5,27546060303,3,27546060303,11,3,1,2555092120606,0,1,3,27546060303,15,4,1,2545910100505,0,2,11,36728080404,7,36728080404,21,3,1,2555092120606,0,1,5,27546060303,23,4,1,2545910100505,0,2,21,36728080404,7,36728080404,31,5,1,6279478080404,0,2]) ++ ([23,-18667839899495,15,-18667839899495,47,5,1,2536728080404,0,1,15,45910100505,63,6,1,6270296060303,0,2,47,-22401407879394,31,55092120606,127,7,1,18364040202,0,1,63,43763524140707,159,6,1,6270296060303,0,1,31,55092120606,191,7,1,6261114040202,0,2,159,64274140707,63,64274140707] ++ [255,8,1,9182020101,0,2,191,50015456160808,127,73456160808,447,8,1,6251932020101,0,1,191,73456160808,511,9,1,0,0,2,447,56267388180909,255,82638180909]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,159,191,255,447,511],19,511,-22684828840664,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2582638180909,0,21655940904545,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,159,191,255,447,511]⟩] [⟨1,2573456160808,0,21646758884444,[(0, 9182020101)],[1,3,5,7,11,15,21,23,31,47,63,127,159,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,2573456160808,0,21646758884444,[(0, 9182020101)],[2,3,7,11,15,23,31,47,63,127,159,191,255,447,511]⟩] [⟨3,2564274140707,0,21628394844242,[(2, 18364040202),(1, 18364040202)],[3,7,11,15,23,31,47,63,127,159,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2564274140707,0,21628394844242,[(1, 18364040202)],[5,7,15,21,23,31,47,63,127,159,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2555092120606,0,21600848783939,[(5, 27546060303),(3, 27546060303)],[7,15,23,31,47,63,127,159,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2555092120606,0,21600848783939,[(3, 27546060303)],[11,15,31,47,63,127,159,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2545910100505,0,21564120703535,[(11, 36728080404),(7, 36728080404)],[15,31,47,63,127,159,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2555092120606,0,25343598783939,[(5, 27546060303)],[21,23,31,63,127,159,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2545910100505,0,25306870703535,[(21, 36728080404),(7, 36728080404)],[23,31,63,127,159,191,255,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,6279478080404,0,43974710603030,[(23, -18667839899495),(15, -18667839899495)],[31,63,127,159,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,2536728080404,0,21518210603030,[(15, 45910100505)],[47,63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6270296060303,0,43919618482424,[(47, -22401407879394),(31, 55092120606)],[63,127,191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,18364040202,0,156094341717,[(63, 43763524140707)],[127,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6270296060303,0,50162368482424,[(31, 55092120606)],[159,191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,6261114040202,0,50098094341717,[(159, 64274140707),(63, 64274140707)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,9182020101,0,82638180909,[(191, 50015456160808),(127, 73456160808)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨17,6251932020101,0,56267388180909,[(191, 73456160808)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 56267388180909),(255, 82638180909)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,159,191,255,447]⟩
def initial : Sparse.Cells := [(18, 60, 537440223832860),(17, 23, -963278350691644),(16, 37, 203511033669964),(15, 23, -964967842390228),(14, 9, -370851807766887),(13, 14, 17094998110296),(12, 14, -595594339859602),(11, 5, -112735492695745),(10, 9, -371347636852341),(9, 4, -90372034558616),(8, 1, -22629736720058),(7, 5, -112965043198270),(6, 2, -45259473440116),(5, 3, -67889210160174),(4, 1, -22657282780361),(3, 2, -45314565560722),(2, 1, -22675646820563),(1, 1, -22675646820563),(0, 1, -22684828840664)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09647

namespace NOTTKernel.R09647
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09647

namespace NOTTKernel.R09647
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09647

namespace NOTTKernel.R09647
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09647

namespace NOTTKernel.R09647
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09647

namespace NOTTKernel.R09647
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09647

namespace NOTTKernel.R09647
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,31,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09647
