import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,63,255],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013636362726,[],[[500000000000000000000,26,8,20,177],[15151514140000000,1,0],[15151514140000000,1,1],[15151514140000000,1,2],[15151514140000000,1,3],[15151514140000000,1,4],[15151514140000000,1,5],[15151514140000000,1,6],[15151514140000000,1,7],[15151514140000000,1,8]]⟩
def wire : List Int := ([9,1,-88586727276951,14,0,0,0,10013636362726,0,0,1,1,1,10012121211312,0,1,0,1515151414,2,1,1,10012121211312,0,1,0,1515151414,3,2,1,10010606059898,0,2,2,3030302828,1,3030302828,5,2,1,10010606059898,0,1,1,3030302828,7,3,1,10009090908484] ++ ([0,2,5,4545454242,3,4545454242,15,4,1,10007575757070,0,1,7,6060605656,31,5,1,10006060605656,0,1,15,7575757070,63,6,1,10004545454242,0,1,31,9090908484,95,6,1,10004545454242,0,1,31,9090908484,127,7,1,10003030302828,0,2,95,10606059898,63,10606059898] ++ [191,7,1,10003030302828,0,1,63,10606059898,255,8,1,10001515151414,0,2,191,12121211312,127,12121211312,511,9,1,0,0,1,255,90013636362726]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,191,255,511],14,511,-88586727276951,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,10013636362726,0,90068181813630,[],[0,1,2,3,5,7,15,31,63,95,127,191,255,511]⟩] (HAppend.hAppend [⟨1,10012121211312,0,90066666662216,[(0, 1515151414)],[1,3,5,7,15,31,63,95,127,191,255,511]⟩] [⟨2,10012121211312,0,90066666662216,[(0, 1515151414)],[2,3,7,15,31,63,95,127,191,255,511]⟩])) (HAppend.hAppend [⟨3,10010606059898,0,90063636359388,[(2, 3030302828),(1, 3030302828)],[3,7,15,31,63,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,10010606059898,0,90063636359388,[(1, 3030302828)],[5,7,15,31,63,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,10009090908484,0,90059090905146,[(5, 4545454242),(3, 4545454242)],[7,15,31,63,95,127,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,10007575757070,0,90053030299490,[(7, 6060605656)],[15,31,63,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,10006060605656,0,90045454542420,[(15, 7575757070)],[31,63,95,127,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,10004545454242,0,90036363633936,[(31, 9090908484)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨9,10004545454242,0,90036363633936,[(31, 9090908484)],[95,127,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,10003030302828,0,90025757574038,[(95, 10606059898),(63, 10606059898)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨11,10003030302828,0,90025757574038,[(63, 10606059898)],[191,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨12,10001515151414,0,90013636362726,[(191, 12121211312),(127, 12121211312)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨13,0,0,0,[(255, 90013636362726)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,63,95,127,191,255]⟩
def initial : Sparse.Cells := [(13, 9, 13333090830111),(12, 9, -796789636434423),(11, 3, -265632909112077),(10, 6, -531265818224154),(9, 3, -265664727291771),(8, 3, -265664727291771),(7, 3, -265692000017223),(6, 3, -265714727288433),(5, 3, -265732909105401),(4, 1, -88582181822709),(3, 2, -177164363645418),(2, 1, -88585212125537),(1, 1, -88585212125537),(0, 1, -88586727276951)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08002

namespace NOTTKernel.R08002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08002

namespace NOTTKernel.R08002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08002

namespace NOTTKernel.R08002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08002

namespace NOTTKernel.R08002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08002

namespace NOTTKernel.R08002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08002

namespace NOTTKernel.R08002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,63,255],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08002
