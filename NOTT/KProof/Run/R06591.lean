import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06591
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,31,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022596124000,[],[[50000000000000000,7,5,6],[937625000000000000000,5,6,7],[4062375000000000000,27,8688],[28245155000000000,1,0],[28245155000000000,1,1],[28245155000000000,1,2],[28245155000000000,1,3],[28245155000000000,1,4],[28245155000000000,1,5],[28245155000000000,1,6],[28245155000000000,1,7]]⟩
def wire : List Int := (([8,6,-33760577296663,17,0,0,0,4084971124000,-24374250000000,0,1,1,0,4082146608500,-24374250000000,1,0,2824515500,2,1,1,4082146608500,0,1,0,2824515500,3,2,1,4079322093000,0,2,2,5649031000,1,5649031000,5,2,1,4079322093000,-24374250000000,1,1,5649031000,7,3,1,4076497577500] ++ [0,2,5,8473546500,3,8473546500,9,2,1,4079322093000,-24374250000000,1,1,5649031000,11,3,1,4076497577500,0,2,9,8473546500,3,8473546500,13,3,1,4076497577500,-24374250000000,2,9,8473546500,5,8473546500,15,4,1,4073673062000,0,3,13,11298062000,11,11298062000,7,11298062000,23,4]) ++ ([1,4073673062000,0,1,7,11298062000,31,5,1,6251223546500,0,2,23,-10887752422500,15,-10887752422500,63,6,1,5649031000,0,1,31,37473447093000,95,6,1,9373149031000,0,1,31,-18731552907000,127,7,1,3127574515500,0,2,95,43719021608500,63,-21853478391500,223,7,1,6245574515500,0,1] ++ [95,21893021608500,255,8,1,0,0,2,223,49964596124000,127,25020596124000]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,223,255],17,255,-33760577296663,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4084971124000,-24374250000000,29781057558000,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,223,255]⟩] (HAppend.hAppend [⟨1,4082146608500,-24374250000000,29778233042500,[(0, 2824515500)],[1,3,5,7,9,11,13,15,23,31,63,95,127,223,255]⟩] [⟨2,4082146608500,0,29778233042500,[(0, 2824515500)],[2,3,7,11,15,23,31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4079322093000,0,29772584011500,[(2, 5649031000),(1, 5649031000)],[3,7,11,15,23,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4079322093000,-24374250000000,29772584011500,[(1, 5649031000)],[5,7,13,15,23,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4076497577500,0,29764110465000,[(5, 8473546500),(3, 8473546500)],[7,15,23,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,4079322093000,-24374250000000,29772584011500,[(1, 5649031000)],[9,11,13,15,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4076497577500,0,29764110465000,[(9, 8473546500),(3, 8473546500)],[11,15,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,4076497577500,-24374250000000,29764110465000,[(9, 8473546500),(5, 8473546500)],[13,15,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4073673062000,0,29752812403000,[(13, 11298062000),(11, 11298062000),(7, 11298062000)],[15,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4073673062000,0,29752812403000,[(7, 11298062000)],[23,31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6251223546500,0,40640564825500,[(23, -10887752422500),(15, -10887752422500)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,5649031000,0,3167117732500,[(31, 37473447093000)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,9373149031000,0,68739617732500,[(31, -18731552907000)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,3127574515500,0,25020596124000,[(95, 43719021608500),(63, -21853478391500)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨15,6245574515500,0,49964596124000,[(95, 21893021608500)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(223, 49964596124000),(127, 25020596124000)],[255]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,95,127,223]⟩
def initial : Sparse.Cells := [(16, 33, 109058848624121),(15, 11, -456044774489293),(14, 22, -534960048978586),(13, 11, -696868012182793),(12, 11, -78613012182793),(11, 11, -490820930205793),(10, 3, -101196996424989),(9, 8, -269858657133304),(8, 2, -116235760407326),(7, 3, -101230890610989),(6, 1, -58126353750163),(5, 3, -101230890610989),(4, 1, -58126353750163),(3, 2, -67504207500326),(2, 1, -33757752781163),(1, 1, -58132002781163),(0, 1, -58134827296663)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,8,[]⟩,⟨3,7,[]⟩,⟨5,14,[]⟩,⟨7,5,[]⟩,⟨9,16,[]⟩,⟨11,4,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06591

namespace NOTTKernel.R06591
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06591

namespace NOTTKernel.R06591
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06591

namespace NOTTKernel.R06591
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06591

namespace NOTTKernel.R06591
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06591

namespace NOTTKernel.R06591
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06591

namespace NOTTKernel.R06591
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,31,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06591
