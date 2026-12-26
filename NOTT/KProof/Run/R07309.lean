import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,21],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000441109878,[],[[620594997871700000,0,0,1],[5378456166400000,0,2,3],[346552997181300000,0,3,4],[1523454966000000,4,3,4],[2595744564590000000,1,5],[735183130000000,1,0],[735183130000000,1,1],[735183130000000,1,2],[735183130000000,1,3],[735183130000000,1,4]]⟩
def wire : List Int := ([6,1,-5151466760119,14,0,0,0,259942048022,0,0,1,1,1,259868529709,0,1,0,73518313,2,1,1,259868529709,0,1,0,6206023497030,3,2,1,260904086612,0,2,2,-2071113806,1,-2071113806,5,2,1,260904086612,0,1,1,-2071113806,7,3,1,261939643515] ++ ([0,2,5,-3106670709,3,-3106670709,11,3,1,244486943424,0,1,3,103035991228,15,4,1,245522500327,0,2,11,-4142227612,7,65668572752,21,3,1,274956042744,0,1,5,3423374103417,23,4,1,275991599647,0,2,21,-4142227612,7,3409322147285,31,5,1,259574456459,0,2] ++ [23,82085715940,15,-70259780660,53,4,1,15381586285,0,1,21,1038297825836,55,5,1,16417143188,0,2,53,-5177784515,23,1297872282295,63,6,1,0,0,2,55,98502859128,31,1557446738754]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,53,55,63],14,63,-5151466760119,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,259942048022,0,1547751264644,[],[0,1,2,3,5,7,11,15,21,23,31,53,55,63]⟩] (HAppend.hAppend [⟨1,259868529709,0,1547677746331,[(0, 73518313)],[1,3,5,7,11,15,21,23,31,53,55,63]⟩] [⟨2,259868529709,0,1547677746331,[(0, 6206023497030)],[2,3,7,11,15,23,31,55,63]⟩])) (HAppend.hAppend [⟨3,260904086612,0,1549748860137,[(2, -2071113806),(1, -2071113806)],[3,7,11,15,23,31,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,260904086612,0,1549748860137,[(1, -2071113806)],[5,7,15,21,23,31,53,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,261939643515,0,1552855530846,[(5, -3106670709),(3, -3106670709)],[7,15,23,31,55,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,244486943424,0,1483044730482,[(3, 103035991228)],[11,15,31,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,245522500327,0,1487186958094,[(11, -4142227612),(7, 65668572752)],[15,31,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,274956042744,0,1131622900449,[(5, 3423374103417)],[21,23,31,53,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,275991599647,0,1396375141423,[(21, -4142227612),(7, 3409322147285)],[23,31,55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,259574456459,0,1557446738754,[(23, 82085715940),(15, -70259780660)],[31,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨11,15381586285,0,93325074613,[(21, 1038297825836)],[53,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,16417143188,0,98502859128,[(53, -5177784515),(23, 1297872282295)],[55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,0,0,0,[(55, 98502859128),(31, 1557446738754)],[63]⟩])))))).toArray,[1,2,3,5,7,11,15,21,23,31,53,55]⟩
def initial : Sparse.Cells := [(13, 14, 4471090959531),(12, 5, 3724489780108),(11, 1, -691792426359),(10, 9, -13762933765003),(9, 4, -770029138198),(8, 1, -1730090252195),(7, 5, -12969948587265),(6, 2, -3894906750051),(5, 3, -9263763100246),(4, 1, -5153464355612),(3, 2, -4100978732507),(2, 1, 1054556736911),(1, 1, -5151393241806),(0, 1, -5151466760119)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,39,40,44,48,52,53,74,75,79,83,84,91,92,93,94,95,96]
def hB000P00000_2 : List Nat := [97,98,99]
def batchB000 : List Choice := [⟨1,100,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,32,[21,22,23,24,25,26,27,28,29]⟩,⟨7,4,[]⟩,⟨11,8,[1,5]⟩,⟨15,4,[1]⟩,⟨21,15,[4,5,6,7,8,9,10,11,12,13,14]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]
def batchB010 : List Choice := [⟨53,16,[1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB010))⟩
end NOTTKernel.R07309

namespace NOTTKernel.R07309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07309

namespace NOTTKernel.R07309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07309

namespace NOTTKernel.R07309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07309

namespace NOTTKernel.R07309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 12, 1379936137472193472438060265280318897769971298987381175075392605976748655255879303468108539508964477186548157921900660759480906644360209117890109279091940844382533359676516092963615899086856535291314499587605812885432506588350028485618391518141501283267614686556910497562970924337913945260578822913440931887331602275598148298785457536742412788020286249670182206373178500662493197)] 8 8010683622074639366232065)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 121 [(281474976710656, 3, 48169124436203530894081095650112578467965780442159800122837250275565457404934417624137607626765)] 1 53)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 100 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 4 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07309

namespace NOTTKernel.R07309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07309

namespace NOTTKernel.R07309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07309

namespace NOTTKernel.R07309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07309

namespace NOTTKernel.R07309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB010))
end NOTTKernel.R07309

namespace NOTTKernel.R07309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,21],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07309
