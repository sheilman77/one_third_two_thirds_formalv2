import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10817
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,0,3,3,11],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000489357558,[],[[525655326268800000,0,1,2],[383845674354500000,0,2,3],[48850103343100000,0,3,4],[25655326268800000,0,4,5],[1600172572410000000,1,5],[815595930000000,1,0],[815595930000000,1,1],[815595930000000,1,2],[815595930000000,1,3],[815595930000000,1,4]]⟩
def wire : List Int := (([6,3,-4463134480117,16,0,0,0,160425055206,0,0,1,1,1,160343495613,0,1,0,81559593,3,2,1,160261936020,0,1,1,163119186,4,1,1,160343495613,0,1,0,5256634822281,5,2,1,160261936020,0,2,4,163119186,1,5256716381874,7,3,1,160180376427] ++ [0,2,5,244678779,3,244678779,11,3,1,160180376427,0,1,3,3838701422324,15,4,1,160098816834,0,2,11,326238372,7,326238372,19,3,1,160180376427,0,1,3,488745712210,23,4,1,160098816834,0,2,19,326238372,7,488827271803,27,4,1,160098816834,0,2]) ++ ([19,3838782981917,11,326238372,31,5,1,160017257241,0,3,27,407797965,23,407797965,15,407797965,43,4,1,163119186,0,1,11,896622291652,47,5,1,81559593,0,2,43,407797965,15,1056639548893,59,5,1,81559593,0,2,43,407797965,27,800086286205,63,6,1,0] ++ [0,3,59,489357558,47,489357558,31,960103543446]))
def view : Image := ⟨[0,1,3,4,5,7,11,15,19,23,27,31,43,47,59,63],16,63,-4463134480117,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,160425055206,0,961326937341,[],[0,1,3,4,5,7,11,15,19,23,27,31,43,47,59,63]⟩] (HAppend.hAppend [⟨1,160343495613,0,961245377748,[(0, 81559593)],[1,3,5,7,11,15,19,23,27,31,43,47,59,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨2,160261936020,0,961082258562,[(1, 163119186)],[3,7,11,15,19,23,27,31,43,47,59,63]⟩] [⟨3,160343495613,0,961245377748,[(0, 5256634822281)],[4,5,7,15,23,31,47,63]⟩]) (HAppend.hAppend [⟨4,160261936020,0,961082258562,[(4, 163119186),(1, 5256716381874)],[5,7,15,23,31,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,160180376427,0,960837579783,[(5, 244678779),(3, 244678779)],[7,15,23,31,47,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,160180376427,0,800901882135,[(3, 3838701422324)],[11,15,27,31,43,47,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,160098816834,0,960511341411,[(11, 326238372),(7, 326238372)],[15,31,47,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,160180376427,0,960837579783,[(3, 488745712210)],[19,23,27,31,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,160098816834,0,960511341411,[(19, 326238372),(7, 488827271803)],[23,31,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,160098816834,0,800575643763,[(19, 3838782981917),(11, 326238372)],[27,31,59,63]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,160017257241,0,960103543446,[(27, 407797965),(23, 407797965),(15, 407797965)],[31,63]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,163119186,0,897155523,[(11, 896622291652)],[43,47,59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,81559593,0,489357558,[(43, 407797965),(15, 1056639548893)],[47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨14,81559593,0,489357558,[(43, 407797965),(27, 800086286205)],[59,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,0,0,0,[(59, 489357558),(47, 489357558),(31, 960103543446)],[63]⟩])))))).toArray,[1,3,4,5,7,11,15,19,23,27,31,43,47,59]⟩
def initial : Sparse.Cells := [(15, 18, 2085406554754),(14, 3, 1113791035160),(13, 5, 1001687638348),(12, 1, 272433912638),(11, 10, -9635022413678),(10, 2, -759223247853),(9, 4, -5382164877648),(8, 1, -3974144089128),(7, 4, -3497712267827),(6, 1, -624188379014),(5, 3, -2874828842301),(4, 2, 1587326922700),(3, 1, 793500342164),(2, 1, -4462889801338),(1, 1, -4463052920524),(0, 1, -4463134480117)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,51,[21,22,46]⟩]
def batchB001 : List Choice := [⟨3,75,[1,2,14,15,16,31,36,37,43,52,53,59,71]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,8,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]
def batchB013 : List Choice := [⟨59,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB013))⟩
end NOTTKernel.R10817

namespace NOTTKernel.R10817
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10817

namespace NOTTKernel.R10817
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10817

namespace NOTTKernel.R10817
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10817

namespace NOTTKernel.R10817
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10817

namespace NOTTKernel.R10817
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10817

namespace NOTTKernel.R10817
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10817

namespace NOTTKernel.R10817
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB013))
end NOTTKernel.R10817

namespace NOTTKernel.R10817
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,0,3,3,11],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10817
