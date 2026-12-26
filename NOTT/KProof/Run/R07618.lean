import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002140347909,[],[[220104811815200000,0,1,2],[395902810862300000,0,3,4],[358265840876600000,0,4,5],[12863268222950000000,25,6,20,157],[3057639870000000,1,0],[3057639870000000,1,1],[3057639870000000,1,2],[3057639870000000,1,3],[3057639870000000,1,4],[3057639870000000,1,5],[3057639870000000,1,6]]⟩
def wire : List Int := ([7,1,-5282155933678,14,0,0,0,259405712368,0,0,1,1,1,259099948381,0,1,0,305763987,2,1,1,259099948381,0,1,0,305763987,3,2,1,258794184394,0,2,2,611527974,1,611527974,5,2,1,258794184394,0,1,1,2201659646126,7,3,1,258488420407] ++ ([0,2,5,917291961,3,917291961,15,4,1,258182656420,0,1,7,1223055948,21,3,1,258488420407,0,1,5,3959945400584,23,4,1,258182656420,0,2,21,1223055948,7,3960251164571,31,5,1,257876892433,0,2,23,1528819935,15,1528819935,47,5,1,257876892433,0,1] ++ [15,3584187228701,63,6,1,257571128446,0,2,47,1834583922,31,1834583922,111,6,1,305763987,0,1,47,1545426770676,127,7,1,0,0,2,111,2140347909,63,1802997899122]))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,111,127],14,127,-5282155933678,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,259405712368,0,1809418942849,[],[0,1,2,3,5,7,15,21,23,31,47,63,111,127]⟩] (HAppend.hAppend [⟨1,259099948381,0,1809113178862,[(0, 305763987)],[1,3,5,7,15,21,23,31,47,63,111,127]⟩] [⟨2,259099948381,0,1809113178862,[(0, 305763987)],[2,3,7,15,23,31,47,63,111,127]⟩])) (HAppend.hAppend [⟨3,258794184394,0,1808501650888,[(2, 611527974),(1, 611527974)],[3,7,15,23,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,258794184394,0,1808501650888,[(1, 2201659646126)],[5,7,15,21,23,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,258488420407,0,1807584358927,[(5, 917291961),(3, 917291961)],[7,15,23,31,47,63,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,258182656420,0,1806361302979,[(7, 1223055948)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨7,258488420407,0,1807584358927,[(5, 3959945400584)],[21,23,31,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,258182656420,0,1806361302979,[(21, 1223055948),(7, 3960251164571)],[23,31,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨9,257876892433,0,1804832483044,[(23, 1528819935),(15, 1528819935)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,257876892433,0,1547567118585,[(15, 3584187228701)],[47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,257571128446,0,1802997899122,[(47, 1834583922),(31, 1834583922)],[63,127]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨12,305763987,0,2140347909,[(47, 1545426770676)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,0,0,0,[(111, 2140347909),(63, 1802997899122)],[127]⟩])))))).toArray,[1,2,3,5,7,15,21,23,31,47,63,111]⟩
def initial : Sparse.Cells := [(13, 13, 2419926503694),(12, 3, 1752595234859),(11, 10, -17369068766112),(10, 3, -2883685077169),(9, 7, -14503729528163),(8, 4, -878184504436),(7, 1, 879754877019),(6, 3, -13636246763272),(5, 3, -13639915931116),(4, 1, -3080190523565),(3, 2, -10562477283434),(2, 1, -5281850169691),(1, 1, -5281850169691),(0, 1, -5282155933678)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,44,[]⟩,⟨2,43,[]⟩]
def batchB002 : List Choice := [⟨3,25,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R07618

namespace NOTTKernel.R07618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07618

namespace NOTTKernel.R07618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07618

namespace NOTTKernel.R07618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07618

namespace NOTTKernel.R07618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07618

namespace NOTTKernel.R07618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07618

namespace NOTTKernel.R07618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R07618

namespace NOTTKernel.R07618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07618
