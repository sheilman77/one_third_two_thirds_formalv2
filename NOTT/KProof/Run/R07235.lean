import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008988293368,[],[[227383614555800000,2,5,6],[272616385444200000000,25,7,20,173],[11235366710000000,1,0],[11235366710000000,1,1],[11235366710000000,1,2],[11235366710000000,1,3],[11235366710000000,1,4],[11235366710000000,1,5],[11235366710000000,1,6],[11235366710000000,1,7]]⟩
def wire : List Int := (([8,1,-44192695702702,18,0,0,0,5461316002252,0,0,1,1,1,5460192465581,0,1,0,1123536671,2,1,1,5460192465581,0,1,0,1123536671,3,2,1,5459068928910,0,2,2,2247073342,1,2247073342,5,2,1,5459068928910,0,1,1,2247073342,7,3,1,5457945392239] ++ [0,2,5,3370610013,3,3370610013,11,3,1,5457945392239,0,1,3,3370610013,15,4,1,5456821855568,0,2,11,4494146684,7,4494146684,21,3,1,5457945392239,0,1,5,3370610013,23,4,1,5456821855568,0,2,21,4494146684,7,4494146684,31,5,1,5455698318897,0,2]) ++ ([23,5617683355,15,5617683355,47,5,1,908026027781,0,1,15,22743979138935,63,6,1,906902491110,0,2,47,6741220026,31,27292774966722,87,5,1,10003370610013,0,1,23,-22732743772225,95,6,1,10002247073342,0,2,87,6741220026,31,-27279292526670,127,7,1,5453451245555,0,2,95,31841570794509] ++ [63,-31825841281115,223,7,1,4548795827787,0,1,95,38174158718885,255,8,1,0,0,2,223,36390366622296,127,43627609964440]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,223,255],18,255,-44192695702702,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5461316002252,0,34563724408996,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,223,255]⟩] [⟨1,5460192465581,0,34562600872325,[(0, 1123536671)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,5460192465581,0,34562600872325,[(0, 1123536671)],[2,3,7,11,15,23,31,47,63,87,95,127,223,255]⟩] [⟨3,5459068928910,0,34560353798983,[(2, 2247073342),(1, 2247073342)],[3,7,11,15,23,31,47,63,87,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5459068928910,0,34560353798983,[(1, 2247073342)],[5,7,15,21,23,31,47,63,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5457945392239,0,34556983188970,[(5, 3370610013),(3, 3370610013)],[7,15,23,31,47,63,87,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5457945392239,0,34556983188970,[(3, 3370610013)],[11,15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5456821855568,0,34552489042286,[(11, 4494146684),(7, 4494146684)],[15,31,47,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5457945392239,0,39104655480086,[(5, 3370610013)],[21,23,31,63,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5456821855568,0,39100161333402,[(21, 4494146684),(7, 4494146684)],[23,31,63,87,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5455698318897,0,39094543650047,[(23, 5617683355),(15, 5617683355)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,908026027781,0,11808509903351,[(15, 22743979138935)],[47,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,906902491110,0,11801768683325,[(47, 6741220026),(31, 27292774966722)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,10003370610013,0,74571266561207,[(23, -22732743772225)],[87,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,10002247073342,0,74564525341181,[(87, 6741220026),(31, -27279292526670)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,5453451245555,0,43627609964440,[(95, 31841570794509),(63, -31825841281115)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨16,4548795827787,0,36390366622296,[(95, 38174158718885)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(223, 36390366622296),(127, 43627609964440)],[255]⟩])))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,223]⟩
def initial : Sparse.Cells := [(17, 40, 35109495476796),(16, 13, -414462004821022),(15, 27, -1201448734831910),(14, 13, -910726068166527),(13, 4, -267656816432868),(12, 14, -259101309058390),(11, 5, -107187405985285),(10, 9, -397582583873733),(9, 4, -176725841343968),(8, 1, -44185954482676),(7, 5, -220907301679960),(6, 2, -88371908965352),(5, 3, -132557863448028),(4, 1, -44189325092689),(3, 2, -88378650185378),(2, 1, -44191572166031),(1, 1, -44191572166031),(0, 1, -44192695702702)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,13,[]⟩,⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩,⟨11,7,[]⟩,⟨15,6,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,5,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07235

namespace NOTTKernel.R07235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07235

namespace NOTTKernel.R07235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07235

namespace NOTTKernel.R07235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07235

namespace NOTTKernel.R07235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07235

namespace NOTTKernel.R07235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07235

namespace NOTTKernel.R07235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07235
