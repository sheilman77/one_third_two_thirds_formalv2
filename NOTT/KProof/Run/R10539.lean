import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10539
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,31,31,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019693601784,[],[[50000000000000000,8,4,5],[2129629629630000000000,5,5,8],[14351851851850000000,32,8,200,1849,9245,3],[21881779760000000,1,0],[21881779760000000,1,1],[21881779760000000,1,2],[21881779760000000,1,3],[21881779760000000,1,4],[21881779760000000,1,5],[21881779760000000,1,6],[21881779760000000,1,7],[21881779760000000,1,8]]⟩
def wire : List Int := (([9,7,-20846825391437,19,0,0,0,2890063972154,0,0,1,1,0,2887875794178,0,1,0,2188177976,2,1,0,2887875794178,0,1,0,2188177976,3,2,1,2885687616202,0,2,2,4376355952,1,4376355952,5,2,1,2885687616202,0,1,1,4376355952,7,3,1,5013129067856] ++ [0,2,5,-6382324354962,3,-6382324354962,15,4,1,5010940889880,0,1,7,8752711904,31,5,1,8752711904,0,1,15,25010940889880,39,4,1,5751681630620,0,1,7,-2954210251056,47,5,1,5749493452644,0,2,39,10940889880,15,-3692762813820,63,6,1,747305274668,0,2,47,30013129067856]) ++ ([31,-4431315376584,95,6,1,6564533928,0,1,31,13129067856,127,7,1,745117096692,0,2,95,-5169867939348,63,15317245832,159,6,1,6564533928,0,1,31,13129067856,191,7,1,745117096692,0,2,159,-5169867939348,63,15317245832,223,7,1,4376355952,0,2,159,15317245832,95,15317245832] ++ [255,8,1,742928918716,0,3,223,-5908420502112,191,17505423808,127,17505423808,383,8,1,2188177976,0,1,127,5943431349728,511,9,1,0,0,2,383,19693601784,255,6686360268444]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,383,511],19,511,-20846825391437,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2890063972154,0,19450319860770,[],[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,383,511]⟩] [⟨1,2887875794178,0,19448131682794,[(0, 2188177976)],[1,3,5,7,15,31,39,47,63,95,127,159,191,223,255,383,511]⟩]) (HAppend.hAppend [⟨2,2887875794178,0,19448131682794,[(0, 2188177976)],[2,3,7,15,31,39,47,63,95,127,159,191,223,255,383,511]⟩] [⟨3,2885687616202,0,19443755326842,[(2, 4376355952),(1, 4376355952)],[3,7,15,31,39,47,63,95,127,159,191,223,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2885687616202,0,19443755326842,[(1, 4376355952)],[5,7,15,31,39,47,63,95,127,159,191,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5013129067856,0,25826079681804,[(5, -6382324354962),(3, -6382324354962)],[7,15,31,39,47,63,95,127,159,191,223,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5010940889880,0,25817326969900,[(7, 8752711904)],[15,31,47,63,95,127,159,191,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,8752711904,0,806386080020,[(15, 25010940889880)],[31,63,95,127,159,191,223,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5751681630620,0,36002512155080,[(7, -2954210251056)],[39,47,63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,5749493452644,0,35991571265200,[(39, 10940889880),(15, -3692762813820)],[47,63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,747305274668,0,5978442197344,[(47, 30013129067856),(31, -4431315376584)],[63,127,191,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,6564533928,0,793257012164,[(31, 13129067856)],[95,127,223,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,745117096692,0,5963124951512,[(95, -5169867939348),(63, 15317245832)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,6564533928,0,793257012164,[(31, 13129067856)],[159,191,223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,745117096692,0,6703865692252,[(159, -5169867939348),(63, 15317245832)],[191,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,4376355952,0,777939766332,[(159, 15317245832),(95, 15317245832)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,742928918716,0,6686360268444,[(223, -5908420502112),(191, 17505423808),(127, 17505423808)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨17,2188177976,0,19693601784,[(127, 5943431349728)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(383, 19693601784),(255, 6686360268444)],[511]⟩]))))))).toArray,[3,5,7,15,31,39,47,63,95,127,159,191,223,255,383]⟩
def initial : Sparse.Cells := [(18, 42, 89124545489706),(17, 12, 26338943743908),(16, 30, -138041529528930),(15, 6, -13046671781994),(14, 12, -44982232452828),(13, 3, -6569287628493),(12, 12, -44982232452828),(11, 3, -6569287628493),(10, 9, -23041196218779),(9, 6, -183217349664102),(8, 3, -90530386390581),(7, 3, -6608674832061),(6, 3, -81641497501701),(5, 3, -81667755637413),(4, 1, -20840260857509),(3, 2, -41680521715018),(2, 1, -20844637213461),(1, 1, -20844637213461),(0, 1, -20846825391437)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,5,[]⟩,⟨31,20,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,1,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10539

namespace NOTTKernel.R10539
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10539

namespace NOTTKernel.R10539
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10539

namespace NOTTKernel.R10539
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10539

namespace NOTTKernel.R10539
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10539

namespace NOTTKernel.R10539
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10539

namespace NOTTKernel.R10539
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,31,31,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10539
