import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10771
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,63,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨162000000000,1620064637047440,[1,1,1,2,1,3,3,3,3,3,3,6,3,9],[[9045685279191600000,0,7,8],[616751269038000000,2,1,2],[15989847715735200000,31],[390609137055780000000,32,8,200,1797,8985,3],[71818941600000000,1,0],[71818941600000000,1,1],[71818941600000000,1,2],[71818941600000000,1,3],[71818941600000000,1,4],[71818941600000000,1,5],[71818941600000000,1,6],[71818941600000000,1,7],[71818941600000000,1,8],[1,34,3,1,719543147208084000000000],[1,34,5,1,1439086294416168000000000]]⟩
def wire : List Int := ([9,7,-4276979377973,14,0,0,0,482632496658,0,0,1,1,0,482588163978,0,1,0,44332680,2,1,0,406446031998,0,1,0,76186464660,3,2,1,406401699318,-4441624365482,2,2,88665360,1,152372929320,5,2,1,558685963278,-8883248730964,1,1,-152195598600,7,3,1,482499498618] ++ ([0,2,5,228559393980,3,-228293397900,15,4,1,482455165938,0,1,7,177330720,31,5,1,482410833258,0,1,15,221663400,63,6,1,482366500578,0,1,31,265996080,127,7,1,482322167898,0,1,63,310328760,191,7,1,482322167898,0,1,63,310328760,255,8] ++ [1,482277835218,0,2,191,354661440,127,354661440,383,8,1,44332680,0,1,127,4416598316262,511,9,1,0,0,2,383,398994120,255,4340500516962]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,191,255,383,511],14,511,-4276979377973,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,482632496658,0,4189812229482,[],[0,1,2,3,5,7,15,31,63,127,191,255,383,511]⟩] (HAppend.hAppend [⟨1,482588163978,0,4265910028782,[(0, 44332680)],[1,3,5,7,15,31,63,127,191,255,383,511]⟩] [⟨2,406446031998,0,4113625764822,[(0, 76186464660)],[2,3,7,15,31,63,127,191,255,383,511]⟩])) (HAppend.hAppend [⟨3,406401699318,-4441624365482,4113537099462,[(2, 88665360),(1, 152372929320)],[3,7,15,31,63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,558685963278,-8883248730964,4570389891342,[(1, -152195598600)],[5,7,15,31,63,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,482499498618,0,4341830497362,[(5, 228559393980),(3, -228293397900)],[7,15,31,63,127,191,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,482455165938,0,4341653166642,[(7, 177330720)],[15,31,63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,482410833258,0,4341431503242,[(15, 221663400)],[31,63,127,191,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,482366500578,0,4341165507162,[(31, 265996080)],[63,127,191,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨9,482322167898,0,4340855178402,[(63, 310328760)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨10,482322167898,0,4340855178402,[(63, 310328760)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨11,482277835218,0,4340500516962,[(191, 354661440),(127, 354661440)],[255,511]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend [⟨12,44332680,0,398994120,[(127, 4416598316262)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨13,0,0,0,[(383, 398994120),(255, 4340500516962)],[511]⟩])))))).toArray,[3,5,7,15,31,63,127,191,255,383]⟩
def initial : Sparse.Cells := [(13, 9, 357627643281),(12, 3, 270296496027),(11, 6, -25956868936878),(10, 3, -12979498452759),(9, 3, -12979498452759),(8, 3, -12980429439039),(7, 3, -12981227427279),(6, 3, -12981892417479),(5, 3, -12982424409639),(4, 1, -13312379374857),(3, 2, -17208515094890),(2, 1, -4200792913313),(1, 1, -4276935045293),(0, 1, -4276979377973)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,22,[]⟩,⟨5,28,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10771

namespace NOTTKernel.R10771
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10771

namespace NOTTKernel.R10771
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10771

namespace NOTTKernel.R10771
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10771

namespace NOTTKernel.R10771
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10771

namespace NOTTKernel.R10771
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10771

namespace NOTTKernel.R10771
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,63,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10771
