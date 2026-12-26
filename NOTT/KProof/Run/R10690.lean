import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,7,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000000,[],[[50000000000000000,8,5,6],[45888379352110000000,1,7],[423662064789000000000,5,6,7],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6]]⟩
def wire : List Int := ([8,7,-35113773083675,15,0,0,0,4676337935211,0,0,1,1,0,4663837935211,0,1,0,12500000000,2,1,0,4663837935211,0,1,0,12500000000,3,2,1,4651337935211,0,2,2,25000000000,1,25000000000,5,2,1,4651337935211,0,1,1,25000000000,7,3,1,5062500000000] ++ ([0,2,5,-1233486194367,3,-1233486194367,15,4,1,5050000000000,0,1,7,50000000000,31,5,1,5037500000000,0,1,15,62500000000,63,6,1,25000000000,0,1,31,30075000000000,71,4,1,9202675870422,0,1,7,-16560703481688,79,5,1,9190175870422,0,2,71,62500000000,15,-20700879352110] ++ [95,6,1,9177675870422,0,2,79,75000000000,31,-24841055222532,127,7,1,4165175870422,0,2,95,35087500000000,63,-28981231092954,223,7,1,5012500000000,0,1,95,29156231092954,255,8,1,0,0,2,223,40100000000000,127,33321406963376]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,71,79,95,127,223,255],15,255,-35113773083675,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4676337935211,0,33331689676055,[],[0,1,2,3,5,7,15,31,63,71,79,95,127,223,255]⟩] (HAppend.hAppend [⟨1,4663837935211,0,33319189676055,[(0, 12500000000)],[1,3,5,7,15,31,63,71,79,95,127,223,255]⟩] [⟨2,4663837935211,0,33319189676055,[(0, 12500000000)],[2,3,7,15,31,63,71,79,95,127,223,255]⟩])) (HAppend.hAppend [⟨3,4651337935211,0,33294189676055,[(2, 25000000000),(1, 25000000000)],[3,7,15,31,63,71,79,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4651337935211,0,33294189676055,[(1, 25000000000)],[5,7,15,31,63,71,79,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5062500000000,0,34527675870422,[(5, -1233486194367),(3, -1233486194367)],[7,15,31,63,71,79,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5050000000000,0,34477675870422,[(7, 50000000000)],[15,31,63,79,95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5037500000000,0,34415175870422,[(15, 62500000000)],[31,63,95,127,223,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,25000000000,0,4340175870422,[(31, 30075000000000)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,9202675870422,0,68546406963376,[(7, -16560703481688)],[71,79,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,9190175870422,0,68483906963376,[(71, 62500000000),(15, -20700879352110)],[79,95,127,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,9177675870422,0,68408906963376,[(79, 75000000000),(31, -24841055222532)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,4165175870422,0,33321406963376,[(95, 35087500000000),(63, -28981231092954)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨13,5012500000000,0,40100000000000,[(95, 29156231092954)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,0,0,0,[(223, 40100000000000),(127, 33321406963376)],[255]⟩])))))).toArray,[3,5,7,15,31,63,71,79,95,127,223]⟩
def initial : Sparse.Cells := [(14, 21, 209698496941374),(13, 9, -249564667834782),(12, 12, -301493718784356),(11, 9, -511970747671368),(10, 6, -329305804169646),(9, 3, -158611388279190),(8, 3, -18366777834126),(7, 3, -108591777834126),(6, 3, -108779277834126),(5, 3, -108929277834126),(4, 1, -35076273083675),(3, 2, -70152546167350),(2, 1, -35101273083675),(1, 1, -35101273083675),(0, 1, -35113773083675)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10690

namespace NOTTKernel.R10690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10690

namespace NOTTKernel.R10690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10690

namespace NOTTKernel.R10690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10690

namespace NOTTKernel.R10690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10690

namespace NOTTKernel.R10690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10690

namespace NOTTKernel.R10690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,7,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10690
