import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10900
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,3,15,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1228208566605208725424787,[],[[34733441642470127107305600000,0,5,6],[4336886763726493644634720000,7,5,6],[357030109841600000,24,6,1214711769170000,8602688867880647],[19281139193155322035410000000,1,0],[19281139193155322035410000000,1,1],[19281139193155322035410000000,1,2],[19281139193155322035410000000,1,3],[19281139193155322035410000000,1,4],[19281139193155322035410000000,1,5],[19281139193155322035410000000,1,6]]⟩
def wire : List Int := (([7,0,-22670682575743,26,0,0,1,4568810547538,0,0,1,1,1,4552937531665,0,1,0,15873015873,3,2,1,4537064515792,0,1,1,31746031746,5,2,1,4537064515792,0,1,1,31746031746,7,3,1,4521191499919,0,2,5,47619047619,3,47619047619,11,3,1,4521191499919] ++ ([0,1,3,47619047619,15,4,1,4505318484046,0,2,11,63492063492,7,63492063492,19,3,1,4521191499919,0,1,3,47619047619,23,4,1,4505318484046,0,2,19,63492063492,7,63492063492,27,4,1,4505318484046,0,2,19,63492063492,11,63492063492,31,5,1,4489445468173,0,3] ++ [27,79365079365,23,79365079365,15,79365079365,47,5,1,31746031746,0,1,15,22367862261500,63,6,1,15873015873,0,2,47,95238095238,31,26841434713800,64,1,1,4552937531665,0,1,0,2875270819041,65,2,1,4537064515792,0,2,64,31746031746,1,2891143834914,67,3,1,4521191499919,0,2])) ++ ([65,47619047619,3,2907016850787,69,3,1,4521191499919,0,2,65,47619047619,5,2907016850787,71,4,1,4505318484046,0,3,69,63492063492,67,63492063492,7,2922889866660,75,4,1,4505318484046,0,2,67,63492063492,11,2922889866660,79,5,1,4489445468173,0,3,75,79365079365,71,79365079365,15,2938762882533] ++ ([83,4,1,4505318484046,0,2,67,63492063492,19,2922889866660,87,5,1,4489445468173,0,3,83,79365079365,71,79365079365,23,2938762882533,91,5,1,4489445468173,0,3,83,79365079365,75,79365079365,27,2938762882533,95,6,1,4473572452300,0,4,91,95238095238,87,95238095238,79,95238095238,31,2954635898406] ++ [111,6,1,15873015873,0,2,79,26841434713800,47,95238095238,127,7,1,0,0,3,111,111111111111,95,31315007166100,63,111111111111])))
def view : Image := ⟨[0,1,3,5,7,11,15,19,23,27,31,47,63,64,65,67,69,71,75,79,83,87,91,95,111,127],26,127,-22670682575743,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4568810547538,0,22732941626579,[],[0,1,3,5,7,11,15,19,23,27,31,47,63,64,65,67,69,71,75,79,83,87,91,95,111,127]⟩] (HAppend.hAppend [⟨1,4552937531665,0,22717068610706,[(0, 15873015873)],[1,3,5,7,11,15,19,23,27,31,47,63,65,67,69,71,75,79,83,87,91,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨2,4537064515792,0,22685322578960,[(1, 31746031746)],[3,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨3,4537064515792,0,22685322578960,[(1, 31746031746)],[5,7,15,23,31,47,63,69,71,79,87,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨4,4521191499919,0,22637703531341,[(5, 47619047619),(3, 47619047619)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨5,4521191499919,0,22637703531341,[(3, 47619047619)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4505318484046,0,22574211467849,[(11, 63492063492),(7, 63492063492)],[15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨7,4521191499919,0,27095402967768,[(3, 47619047619)],[19,23,27,31,63,83,87,91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨8,4505318484046,0,27031910904276,[(19, 63492063492),(7, 63492063492)],[23,31,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,4505318484046,0,27031910904276,[(19, 63492063492),(11, 63492063492)],[27,31,63,91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,4489445468173,0,26952545824911,[(27, 79365079365),(23, 79365079365),(15, 79365079365)],[31,63,95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,31746031746,0,206349206349,[(15, 22367862261500)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,15873015873,0,111111111111,[(47, 95238095238),(31, 26841434713800)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,4552937531665,0,27174768047133,[(0, 2875270819041)],[64,65,67,69,71,75,79,83,87,91,95,111,127]⟩] (HAppend.hAppend [⟨14,4537064515792,0,27143022015387,[(64, 31746031746),(1, 2891143834914)],[65,67,69,71,75,79,83,87,91,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,4521191499919,0,27095402967768,[(65, 47619047619),(3, 2907016850787)],[67,71,75,79,83,87,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,4521191499919,0,27095402967768,[(65, 47619047619),(5, 2907016850787)],[69,71,79,87,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,4505318484046,0,27031910904276,[(69, 63492063492),(67, 63492063492),(7, 2922889866660)],[71,79,87,95,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,4505318484046,0,27031910904276,[(67, 63492063492),(11, 2922889866660)],[75,79,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,4489445468173,0,26952545824911,[(75, 79365079365),(71, 79365079365),(15, 2938762882533)],[79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,4505318484046,0,31489610340703,[(67, 63492063492),(19, 2922889866660)],[83,87,91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,4489445468173,0,31410245261338,[(83, 79365079365),(71, 79365079365),(23, 2938762882533)],[87,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,4489445468173,0,31410245261338,[(83, 79365079365),(75, 79365079365),(27, 2938762882533)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,4473572452300,0,31315007166100,[(91, 95238095238),(87, 95238095238),(79, 95238095238),(31, 2954635898406)],[95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,15873015873,0,111111111111,[(79, 26841434713800),(47, 95238095238)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(111, 111111111111),(95, 31315007166100),(63, 111111111111)],[127]⟩]))))))).toArray,[0,1,3,5,7,11,15,19,23,27,31,47,63,64,65,67,69,71,75,79,83,87,91,95,111]⟩
def initial : Sparse.Cells := [(25, 77, 715402241448769),(24, 18, 108877121508975),(23, 48, -934941669083616),(22, 10, -195731895344800),(21, 15, -293597843017200),(20, 4, -78610218455380),(19, 15, -293597843017200),(18, 4, -78610218455380),(17, 8, -157220436910760),(16, 3, -59148140032011),(15, 3, -59148140032011),(14, 2, -39527331449912),(13, 1, -19795411756702),(12, 11, 35124222828391),(11, 3, -432270466539),(10, 8, -179460698701184),(9, 2, -45023904834026),(8, 3, -67535857251039),(7, 1, -22575444480505),(6, 3, -67535857251039),(5, 1, -22575444480505),(4, 2, -45150888961010),(3, 1, -22623063528124),(2, 1, -22623063528124),(1, 1, -22654809559870),(0, 1, -22670682575743)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10900

namespace NOTTKernel.R10900
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10900

namespace NOTTKernel.R10900
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10900

namespace NOTTKernel.R10900
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10900

namespace NOTTKernel.R10900
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10900

namespace NOTTKernel.R10900
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10900

namespace NOTTKernel.R10900
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,3,15,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10900
