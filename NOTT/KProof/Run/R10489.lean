import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨486000000000,4860193911142320,[1,1,1,2,1,3,3,3,6,3,9,9,9,18,9,27],[[27137055837574800000,0,7,8],[1850253807114000000,2,1,2],[47969543147205600000,31],[1171827411167340000000,32,8,200,1797,8985,3],[215456824800000000,1,0],[215456824800000000,1,1],[215456824800000000,1,2],[215456824800000000,1,3],[215456824800000000,1,4],[215456824800000000,1,5],[215456824800000000,1,6],[215456824800000000,1,7],[215456824800000000,1,8],[1,34,3,1,2158629441624252000000000],[1,34,5,1,4317258883248504000000000]]⟩
def wire : List Int := ([9,7,-4276979377973,16,0,0,0,482632496658,0,0,1,1,0,482588163978,0,1,0,44332680,2,1,0,406446031998,0,1,0,76186464660,3,2,1,406401699318,-4441624365482,2,2,88665360,1,152372929320,5,2,1,558685963278,-8883248730964,1,1,-152195598600,7,3,1,482499498618] ++ ([0,2,5,228559393980,3,-228293397900,15,4,1,482455165938,0,1,7,177330720,23,4,1,482455165938,0,1,7,177330720,31,5,1,482410833258,0,2,23,221663400,15,221663400,47,5,1,482410833258,0,1,15,221663400,63,6,1,482366500578,0,2,47,265996080] ++ [31,265996080,127,7,1,482322167898,0,1,63,310328760,191,7,1,482322167898,0,1,63,310328760,255,8,1,482277835218,0,2,191,354661440,127,354661440,383,8,1,44332680,0,1,127,4416598316262,511,9,1,0,0,2,383,398994120,255,4340500516962]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,383,511],16,511,-4276979377973,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,482632496658,0,4189812229482,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,383,511]⟩] (HAppend.hAppend [⟨1,482588163978,0,4265910028782,[(0, 44332680)],[1,3,5,7,15,23,31,47,63,127,191,255,383,511]⟩] [⟨2,406446031998,0,4113625764822,[(0, 76186464660)],[2,3,7,15,23,31,47,63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,406401699318,-4441624365482,4113537099462,[(2, 88665360),(1, 152372929320)],[3,7,15,23,31,47,63,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,558685963278,-8883248730964,4570389891342,[(1, -152195598600)],[5,7,15,23,31,47,63,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,482499498618,0,4341830497362,[(5, 228559393980),(3, -228293397900)],[7,15,23,31,47,63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,482455165938,0,4341653166642,[(7, 177330720)],[15,31,47,63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,482455165938,0,4341653166642,[(7, 177330720)],[23,31,63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,482410833258,0,4341431503242,[(23, 221663400),(15, 221663400)],[31,63,127,191,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,482410833258,0,4341431503242,[(15, 221663400)],[47,63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,482366500578,0,4341165507162,[(47, 265996080),(31, 265996080)],[63,127,191,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,482322167898,0,4340855178402,[(63, 310328760)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,482322167898,0,4340855178402,[(63, 310328760)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,482277835218,0,4340500516962,[(191, 354661440),(127, 354661440)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,44332680,0,398994120,[(127, 4416598316262)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,0,0,[(383, 398994120),(255, 4340500516962)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,127,191,255,383]⟩
def initial : Sparse.Cells := [(15, 27, 1072882929843),(14, 9, 810889488081),(13, 18, -77870606810634),(12, 9, -38938495358277),(11, 9, -38938495358277),(10, 9, -38941288317117),(9, 3, -12981227427279),(8, 6, -25962454854558),(7, 3, -12981892417479),(6, 3, -12981892417479),(5, 3, -12982424409639),(4, 1, -13312379374857),(3, 2, -17208515094890),(2, 1, -4200792913313),(1, 1, -4276935045293),(0, 1, -4276979377973)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,32,[]⟩,⟨5,38,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10489

namespace NOTTKernel.R10489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10489

namespace NOTTKernel.R10489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10489

namespace NOTTKernel.R10489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10489

namespace NOTTKernel.R10489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10489

namespace NOTTKernel.R10489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10489

namespace NOTTKernel.R10489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10489
