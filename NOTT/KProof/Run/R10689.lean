import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,7,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000000,[],[[50000000000000000,8,5,6],[46368061464110000000,1,7],[375693853589000000000,5,6,7],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6]]⟩
def wire : List Int := ([8,7,-35562755540507,16,0,0,0,4724306146411,0,0,1,1,0,4711806146411,0,1,0,12500000000,2,1,0,4711806146411,0,1,0,12500000000,3,2,1,4699306146411,0,2,2,25000000000,1,25000000000,5,2,1,4699306146411,0,1,1,25000000000,7,3,1,5062500000000] ++ ([0,2,5,-1089581560767,3,-1089581560767,15,4,1,5050000000000,0,1,7,50000000000,31,5,1,5037500000000,0,1,15,62500000000,63,6,1,25000000000,0,1,31,30075000000000,71,4,1,9298612292822,0,1,7,-16944449171288,79,5,1,9286112292822,0,2,71,62500000000,15,-21180561464110] ++ [95,6,1,9273612292822,0,2,79,75000000000,31,-25416673756932,127,7,1,4261112292822,0,2,95,35087500000000,63,-29652786049754,207,6,1,5025000000000,0,1,79,25566673756932,223,7,1,5012500000000,0,2,207,87500000000,95,29827786049754,255,8,1,0,0,2,223,40100000000000,127,34088898342576]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,71,79,95,127,207,223,255],16,255,-35562755540507,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4724306146411,0,33571530732055,[],[0,1,2,3,5,7,15,31,63,71,79,95,127,207,223,255]⟩] (HAppend.hAppend [⟨1,4711806146411,0,33559030732055,[(0, 12500000000)],[1,3,5,7,15,31,63,71,79,95,127,207,223,255]⟩] [⟨2,4711806146411,0,33559030732055,[(0, 12500000000)],[2,3,7,15,31,63,71,79,95,127,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4699306146411,0,33534030732055,[(2, 25000000000),(1, 25000000000)],[3,7,15,31,63,71,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4699306146411,0,33534030732055,[(1, 25000000000)],[5,7,15,31,63,71,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5062500000000,0,34623612292822,[(5, -1089581560767),(3, -1089581560767)],[7,15,31,63,71,79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5050000000000,0,34573612292822,[(7, 50000000000)],[15,31,63,79,95,127,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5037500000000,0,34511112292822,[(15, 62500000000)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,25000000000,0,4436112292822,[(31, 30075000000000)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,9298612292822,0,65816673756932,[(7, -16944449171288)],[71,79,95,127,207,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,9286112292822,0,65754173756932,[(71, 62500000000),(15, -21180561464110)],[79,95,127,207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,9273612292822,0,69176398342576,[(79, 75000000000),(31, -25416673756932)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4261112292822,0,34088898342576,[(95, 35087500000000),(63, -29652786049754)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨13,5025000000000,0,40187500000000,[(79, 25566673756932)],[207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,5012500000000,0,40100000000000,[(207, 87500000000),(95, 29827786049754)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,0,0,[(223, 40100000000000),(127, 34088898342576)],[255]⟩])))))).toArray,[3,5,7,15,31,63,71,79,95,127,207,223]⟩
def initial : Sparse.Cells := [(15, 27, 268695298956456),(14, 15, -430385024612916),(13, 6, -180326511972246),(12, 12, -311486456541540),(11, 9, -519033587088456),(10, 6, -333726554513838),(9, 3, -160677858817686),(8, 3, -19282011303822),(7, 3, -109507011303822),(6, 3, -109694511303822),(5, 3, -109844511303822),(4, 1, -35525255540507),(3, 2, -71050511081014),(2, 1, -35550255540507),(1, 1, -35550255540507),(0, 1, -35562755540507)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10689

namespace NOTTKernel.R10689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10689

namespace NOTTKernel.R10689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10689

namespace NOTTKernel.R10689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10689

namespace NOTTKernel.R10689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10689

namespace NOTTKernel.R10689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10689

namespace NOTTKernel.R10689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,7,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10689
