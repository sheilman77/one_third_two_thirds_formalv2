import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,31,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041231552292,[],[[246636771300450000,2,6,7],[25336322869955000000,32,8,200,1849,9245,3],[45812835880000000,1,0],[45812835880000000,1,1],[45812835880000000,1,2],[45812835880000000,1,3],[45812835880000000,1,4],[45812835880000000,1,5],[45812835880000000,1,6],[45812835880000000,1,7],[45812835880000000,1,8]]⟩
def wire : List Int := (([9,7,-43830551068269,19,0,0,0,5108496126283,0,0,1,1,0,5103914842695,0,1,0,4581283588,2,1,0,5103914842695,0,1,0,4581283588,3,2,1,5099333559107,0,2,2,9162567176,1,9162567176,5,2,1,5099333559107,0,1,1,9162567176,7,3,1,5094752275519] ++ [0,2,5,13743850764,3,13743850764,15,4,1,5090170991931,0,1,7,18325134352,23,4,1,5090170991931,0,1,7,18325134352,31,5,1,5085589708343,0,2,23,22906417940,15,22906417940,47,5,1,5085589708343,0,1,15,22906417940,63,6,1,5081008424755,0,2,47,27487701528]) ++ ([31,27487701528,111,6,1,148272998746,0,1,47,29623900257582,127,7,1,143691715158,0,2,111,32068985116,63,34561216967179,159,6,1,10013743850764,0,1,31,-29568924854526,191,7,1,10009162567176,0,2,159,32068985116,63,-34497078996947,255,8,1,5071845857579,0,2,191,39498533676776,127,-39425233139368] ++ [415,7,1,4941897993185,0,1,159,35502921003053,447,8,1,4937316709597,0,2,415,36650268704,191,40574766860632,511,9,1,0,0,2,447,44435850386373,255,45646612718211]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,159,191,255,415,447,511],19,511,-43830551068269,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5108496126283,0,35946068075361,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,159,191,255,415,447,511]⟩] [⟨1,5103914842695,0,35941486791773,[(0, 4581283588)],[1,3,5,7,15,23,31,47,63,111,127,159,191,255,415,447,511]⟩]) (HAppend.hAppend [⟨2,5103914842695,0,35941486791773,[(0, 4581283588)],[2,3,7,15,23,31,47,63,111,127,159,191,255,415,447,511]⟩] [⟨3,5099333559107,0,35932324224597,[(2, 9162567176),(1, 9162567176)],[3,7,15,23,31,47,63,111,127,159,191,255,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5099333559107,0,35932324224597,[(1, 9162567176)],[5,7,15,23,31,47,63,111,127,159,191,255,415,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5094752275519,0,35918580373833,[(5, 13743850764),(3, 13743850764)],[7,15,23,31,47,63,111,127,159,191,255,415,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5090170991931,0,35900255239481,[(7, 18325134352)],[15,31,47,63,111,127,159,191,255,415,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5090170991931,0,40832990665490,[(7, 18325134352)],[23,31,63,127,159,191,255,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5085589708343,0,40810084247550,[(23, 22906417940),(15, 22906417940)],[31,63,127,159,191,255,415,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,5085589708343,0,35877348821541,[(15, 22906417940)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,5081008424755,0,40782596546022,[(47, 27487701528),(31, 27487701528)],[63,127,191,255,447,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨11,148272998746,0,6253448563959,[(47, 29623900257582)],[111,127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,143691715158,0,6221379578843,[(111, 32068985116),(63, 34561216967179)],[127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,10013743850764,0,79975421658130,[(31, -29568924854526)],[159,191,255,415,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,10009162567176,0,85010617247005,[(159, 32068985116),(63, -34497078996947)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,5071845857579,0,45646612718211,[(191, 39498533676776),(127, -39425233139368)],[255,511]⟩] (List.replicate 159 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,4941897993185,0,44472500655077,[(159, 35502921003053)],[415,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,4937316709597,0,44435850386373,[(415, 36650268704),(191, 40574766860632)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 44435850386373),(255, 45646612718211)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,111,127,159,191,255,415,447]⟩
def initial : Sparse.Cells := [(18, 48, 254235399300063),(17, 21, -762000543565794),(16, 6, -226967013995532),(15, 27, -1149375458639673),(14, 15, -1143874934091966),(13, 6, -439984540013850),(12, 12, -124875732026931),(11, 3, -42413794670601),(10, 9, -393609097016289),(9, 3, -131285495443347),(8, 6, -262570990886694),(7, 3, -131354214697167),(6, 3, -131354214697167),(5, 3, -131409190100223),(4, 1, -43816807217505),(3, 2, -87633614435010),(2, 1, -43825969784681),(1, 1, -43825969784681),(0, 1, -43830551068269)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,11,[]⟩,⟨5,11,[]⟩,⟨7,10,[]⟩,⟨15,8,[]⟩,⟨23,4,[]⟩,⟨31,3,[]⟩,⟨47,6,[]⟩,⟨63,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10421

namespace NOTTKernel.R10421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10421

namespace NOTTKernel.R10421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10421

namespace NOTTKernel.R10421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10421

namespace NOTTKernel.R10421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10421

namespace NOTTKernel.R10421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10421

namespace NOTTKernel.R10421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,31,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10421
