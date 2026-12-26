import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,15,79],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039406895400,[],[[451782839341600000,4,5,6],[648201800042000000000,5,3,6],[964343213168000000000,5,6,7],[3869626593374000000,27,8688],[49258619250000000,1,0],[49258619250000000,1,1],[49258619250000000,1,2],[49258619250000000,1,3],[49258619250000000,1,4],[49258619250000000,1,5],[49258619250000000,1,6],[49258619250000000,1,7]]⟩
def wire : List Int := (([8,6,-32093256798118,20,0,0,0,3909033488772,-23217759560244,0,1,1,0,4552309426889,-23217759560244,1,0,-643275938117,2,1,1,3904107626847,0,1,0,4925861925,3,2,1,4547383564964,0,2,2,-1286551876234,1,9851723850,5,2,1,4547383564964,-23217759560244,1,1,9851723850,7,3,1,4542457703039] ++ [0,2,5,14777585775,3,14777585775,9,2,1,3250979964880,-23217759560244,1,1,2602658924018,11,3,1,3246054102955,0,2,9,14777585775,3,3903988386027,13,3,1,3246054102955,-23217759560244,2,9,14777585775,5,3903988386027,15,4,1,4534369361239,0,3,13,-5153261033136,11,-5153261033136,7,32353367200,23,4]) ++ ([1,4866429748155,0,1,7,-1295888180464,31,5,1,4858341406355,0,2,23,40441709000,15,-1619860225580,55,5,1,14777585774,0,1,23,24258260811905,63,6,1,6689243974,0,2,55,48530050800,31,29109912974286,79,5,1,7437889359396,0,1,15,-14517599990785,95,6,1,7761861404512,0,2] ++ [79,-1943832270696,31,-17421119988942,127,7,1,2910209242131,0,2,95,33961565136667,63,-20324639987099,207,6,1,4527680117265,0,1,79,17461255452786,223,7,1,4851652162381,0,2,207,-2267804315812,95,20371464694917,255,8,1,0,0,2,223,38813217299048,127,23281673937048]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,207,223,255],20,255,-32093256798118,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3909033488772,-23217759560244,24701088203656,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,207,223,255]⟩] [⟨1,4552309426889,-23217759560244,25992565941815,[(0, -643275938117)],[1,3,5,7,9,11,13,15,23,31,55,63,79,95,127,207,223,255]⟩]) (HAppend.hAppend [⟨2,3904107626847,0,24696162341731,[(0, 4925861925)],[2,3,7,11,15,23,31,55,63,79,95,127,207,223,255]⟩] [⟨3,4547383564964,0,25982714217965,[(2, -1286551876234),(1, 9851723850)],[3,7,11,15,23,31,55,63,79,95,127,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4547383564964,-23217759560244,25982714217965,[(1, 9851723850)],[5,7,13,15,23,31,55,63,79,95,127,207,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4542457703039,0,25967936632190,[(5, 14777585775),(3, 14777585775)],[7,15,23,31,55,63,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3250979964880,-23217759560244,25308603251294,[(1, 2602658924018)],[9,11,13,15,31,63,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3246054102955,0,25293825665519,[(9, 14777585775),(3, 3903988386027)],[11,15,31,63,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,3246054102955,-23217759560244,25293825665519,[(9, 14777585775),(5, 3903988386027)],[13,15,31,63,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,4534369361239,0,30447086698655,[(13, -5153261033136),(11, -5153261033136),(7, 32353367200)],[15,31,63,79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4866429748155,0,27263824812654,[(7, -1295888180464)],[23,31,55,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4858341406355,0,32066946924235,[(23, 40441709000),(15, -1619860225580)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,14777585774,0,3005564000749,[(23, 24258260811905)],[55,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6689243974,0,2957033949949,[(55, 48530050800),(31, 29109912974286)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,7437889359396,0,54006668436022,[(15, -14517599990785)],[79,95,127,207,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,7761861404512,0,57243239073715,[(79, -1943832270696),(31, -17421119988942)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,2910209242131,0,23281673937048,[(95, 33961565136667),(63, -20324639987099)],[127,255]⟩] (List.replicate 79 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4527680117265,0,36545412983236,[(79, 17461255452786)],[207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,4851652162381,0,38813217299048,[(207, -2267804315812),(95, 20371464694917)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 38813217299048),(127, 23281673937048)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,207,223]⟩
def initial : Sparse.Cells := [(19, 60, 235878630338255),(18, 27, -861791160724035),(17, 8, -248258385579944),(16, 33, -718582315934590),(15, 19, -982448169821018),(14, 8, -387948429202232),(13, 14, -96858923890859),(12, 3, -29896794185549),(11, 11, -387316762574856),(10, 3, -102671576621264),(9, 8, -271807629275952),(8, 2, -105377307973288),(7, 3, -88412683279200),(6, 1, -53351633372461),(5, 3, -98783912079872),(4, 1, -55944440572629),(3, 2, -66101563824812),(2, 1, -32088330936193),(1, 1, -55954292296479),(0, 1, -55311016358362)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,29,[]⟩,⟨7,8,[]⟩,⟨9,16,[]⟩,⟨11,4,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩]
def batchB008 : List Choice := [⟨23,6,[]⟩,⟨31,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R06435

namespace NOTTKernel.R06435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06435

namespace NOTTKernel.R06435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06435

namespace NOTTKernel.R06435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06435

namespace NOTTKernel.R06435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06435

namespace NOTTKernel.R06435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06435

namespace NOTTKernel.R06435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R06435

namespace NOTTKernel.R06435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,15,79],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06435
