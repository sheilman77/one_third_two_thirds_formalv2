import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004116508634,[],[[347574848828700000,0,2,3],[390973930358700000,0,3,4],[239518647958600000,0,4,5],[10966286427000000000,25,6,20,157],[5880726620000000,1,0],[5880726620000000,1,1],[5880726620000000,1,2],[5880726620000000,1,3],[5880726620000000,1,4],[5880726620000000,1,5],[5880726620000000,1,6]]⟩
def wire : List Int := (([7,4,-5007582469708,21,0,0,0,223442237174,0,0,1,1,1,222854164512,0,1,0,588072662,2,1,1,222854164512,0,1,0,588072662,3,2,1,222266091850,0,2,2,1176145324,1,1176145324,5,2,1,222266091850,0,1,1,1176145324,7,3,1,221678019188] ++ [0,2,5,1764217986,3,1764217986,9,2,1,222266091850,0,1,1,3476924633611,11,3,1,221678019188,0,2,9,1764217986,3,3477512706273,13,3,1,221678019188,0,2,9,1764217986,5,1764217986,15,4,1,221089946526,0,3,13,2352290648,11,2352290648,7,2352290648,18,2]) ++ ([1,222266091850,0,1,2,3910915448911,19,3,1,221678019188,0,2,18,1764217986,3,3911503521573,23,4,1,221089946526,0,2,19,2352290648,7,3912091594235,27,4,1,221089946526,0,2,19,3478100778935,11,2352290648,31,5,1,220501873864,0,3,27,2940363310,23,2940363310,15,2940363310] ++ ([39,4,1,221089946526,0,1,7,2397538770234,47,5,1,220501873864,0,2,39,2940363310,15,2398126842896,55,5,1,220501873864,0,2,39,3912679666897,23,2940363310,63,6,1,219913801202,0,3,55,3528435972,47,3528435972,31,3528435972,119,6,1,588072662,0,1,55,1319482807212] ++ [127,7,1,0,0,2,119,4116508634,63,1539396608414])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,119,127],21,127,-5007582469708,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,223442237174,0,1551746134316,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,119,127]⟩] [⟨1,222854164512,0,1551158061654,[(0, 588072662)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,119,127]⟩]) (HAppend.hAppend [⟨2,222854164512,0,1551158061654,[(0, 588072662)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,119,127]⟩] [⟨3,222266091850,0,1549981916330,[(2, 1176145324),(1, 1176145324)],[3,7,11,15,19,23,27,31,39,47,55,63,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,222266091850,0,1549981916330,[(1, 1176145324)],[5,7,13,15,23,31,39,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,221678019188,0,1548217698344,[(5, 1764217986),(3, 1764217986)],[7,15,23,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,222266091850,0,1549981916330,[(1, 3476924633611)],[9,11,13,15,27,31,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,221678019188,0,1548217698344,[(9, 1764217986),(3, 3477512706273)],[11,15,27,31,47,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,221678019188,0,1548217698344,[(9, 1764217986),(5, 1764217986)],[13,15,31,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,221089946526,0,1545865407696,[(13, 2352290648),(11, 2352290648),(7, 2352290648)],[15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,222266091850,0,1330656187790,[(2, 3910915448911)],[18,19,23,27,31,55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,221678019188,0,1328891969804,[(18, 1764217986),(3, 3911503521573)],[19,23,27,31,55,63,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,221089946526,0,1326539679156,[(19, 2352290648),(7, 3912091594235)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,221089946526,0,1545865407696,[(19, 3478100778935),(11, 2352290648)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,220501873864,0,1542925044386,[(27, 2940363310),(23, 2940363310),(15, 2940363310)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,221089946526,0,1545865407696,[(7, 2397538770234)],[39,47,55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,220501873864,0,1542925044386,[(39, 2940363310),(15, 2398126842896)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,220501873864,0,1323599315846,[(39, 3912679666897),(23, 2940363310)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,219913801202,0,1539396608414,[(55, 3528435972),(47, 3528435972),(31, 3528435972)],[63,127]⟩] (List.replicate 55 (default : Site))) (HAppend.hAppend [⟨19,588072662,0,4116508634,[(55, 1319482807212)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,0,0,0,[(119, 4116508634),(63, 1539396608414)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,119]⟩
def initial : Sparse.Cells := [(20, 49, 23631698194761),(19, 9, 9259706017947),(18, 40, -47240920737452),(17, 9, -2615639246961),(16, 11, -14736329948964),(15, 3, -7819545790506),(14, 20, -30030088980407),(13, 6, 2573498381955),(12, 6, -6551774637006),(11, 3, -3282944190447),(10, 1, -1096078948135),(9, 8, -26110619991556),(8, 2, -6532359579185),(7, 3, -4584916636347),(6, 1, -1530069763435),(5, 3, -15012162101208),(4, 1, -5005818251722),(3, 2, -10011636503444),(2, 1, -5006994397046),(1, 1, -5006994397046),(0, 1, -5007582469708)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,82,[]⟩]
def batchB001 : List Choice := [⟨2,39,[]⟩,⟨3,21,[]⟩]
def batchB003 : List Choice := [⟨5,41,[]⟩,⟨7,14,[]⟩,⟨9,9,[]⟩,⟨11,2,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R00529

namespace NOTTKernel.R00529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00529

namespace NOTTKernel.R00529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00529

namespace NOTTKernel.R00529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00529

namespace NOTTKernel.R00529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00529

namespace NOTTKernel.R00529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00529

namespace NOTTKernel.R00529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00529

namespace NOTTKernel.R00529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R00529

namespace NOTTKernel.R00529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00529
