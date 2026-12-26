import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨54000000000,540055435572774,[1,1,1,2,1,3,3,3,3,3,6,6],[[17585634047941800000,0,5,6],[147377580888600000,2,1,2],[186747563590020000000,1,7],[3805869788782800000,31],[69294465900000000,1,0],[69294465900000000,1,1],[69294465900000000,1,2],[69294465900000000,1,3],[69294465900000000,1,4],[69294465900000000,1,5],[69294465900000000,1,6],[1,34,3,1,171264140495226000000000],[1,34,5,1,342528280990452000000000]]⟩
def wire : List Int := ([8,7,-4153587734391,12,0,0,0,346727083058,0,0,1,1,0,346598759973,0,1,0,128323085,2,1,0,292014470755,0,1,0,54712612303,3,2,1,291886147670,-3171558157319,2,2,256646170,1,109425224606,5,2,1,401054726106,-6343116314638,1,1,-108911932266,7,3,1,346342113803] ++ ([0,2,5,164137836909,3,-163367898399,15,4,1,346213790718,0,1,7,513292340,31,5,1,346085467633,0,1,15,641615425,63,6,1,345957144548,0,1,31,769938510,95,6,1,345957144548,0,1,31,3257368836277,127,7,1,345828821463,0,2,95,898261595,63,898261595] ++ [255,8,1,0,0,1,127,2766630571704]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,255],12,255,-4153587734391,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,346727083058,0,2661055039648,[],[0,1,2,3,5,7,15,31,63,95,127,255]⟩] [⟨1,346598759973,0,2715511005781,[(0, 128323085)],[1,3,5,7,15,31,63,95,127,255]⟩]) (HAppend.hAppend [⟨2,292014470755,0,2606342427345,[(0, 54712612303)],[2,3,7,15,31,63,95,127,255]⟩] (HAppend.hAppend [⟨3,291886147670,-3171558157319,2606085781175,[(2, 256646170),(1, 109425224606)],[3,7,15,31,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,401054726106,-6343116314638,2933591516483,[(1, -108911932266)],[5,7,15,31,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,346342113803,0,2769453679574,[(5, 164137836909),(3, -163367898399)],[7,15,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,346213790718,0,2768940387234,[(7, 513292340)],[15,31,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,346085467633,0,2768298771809,[(15, 641615425)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,345957144548,0,2767528833299,[(31, 769938510)],[63,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,345957144548,0,2767528833299,[(31, 3257368836277)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,345828821463,0,2766630571704,[(95, 898261595),(63, 898261595)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨11,0,0,0,[(127, 2766630571704)],[255]⟩])))))).toArray,[3,5,7,15,31,63,95,127]⟩
def initial : Sparse.Cells := [(11, 6, 1251274838587),(10, 6, -15348508591637),(9, 3, -2792050733953),(8, 3, -12561847427254),(7, 3, -12564157242784),(6, 3, -12566082089059),(5, 3, -12567621966079),(4, 1, -10605487658210),(3, 2, -14485768977256),(2, 1, -4098875122088),(1, 1, -4153459411306),(0, 1, -4153587734391)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,68,[67]⟩]
def batchB001 : List Choice := [⟨5,70,[69]⟩,⟨7,13,[]⟩,⟨15,8,[]⟩]
def batchB004 : List Choice := [⟨31,4,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R10750

namespace NOTTKernel.R10750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10750

namespace NOTTKernel.R10750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10750

namespace NOTTKernel.R10750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10750

namespace NOTTKernel.R10750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10750

namespace NOTTKernel.R10750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10750

namespace NOTTKernel.R10750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10750

namespace NOTTKernel.R10750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R10750

namespace NOTTKernel.R10750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10750
