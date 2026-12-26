import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,11],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000714857094,[],[[145752103050400000,0,1,2],[760050485795300000,0,2,3],[44268679665600000,0,4,5],[4994064577360000000,1,5],[1191428490000000,1,0],[1191428490000000,1,1],[1191428490000000,1,2],[1191428490000000,1,3],[1191428490000000,1,4]]⟩
def wire : List Int := (([6,2,-6848616676069,19,0,0,0,500002171981,0,0,1,1,0,499883029132,0,1,0,119142849,2,1,1,499883029132,0,1,0,119142849,3,2,1,499763886283,0,2,2,238285698,1,238285698,5,2,1,499763886283,0,1,1,1457759316202,7,3,1,499644743434] ++ [0,2,5,357428547,3,357428547,9,2,1,499763886283,0,1,1,7600743143651,11,3,1,499644743434,0,2,9,357428547,3,7600862286500,13,3,1,499644743434,0,2,9,1457878459051,5,357428547,15,4,1,499525600585,0,3,13,476571396,11,476571396,7,476571396,18,2]) ++ ([1,499763886283,0,1,2,238285698,19,3,1,499644743434,0,2,18,357428547,3,357428547,23,4,1,499525600585,0,2,19,476571396,7,476571396,27,4,1,499525600585,0,2,19,7600981429349,11,476571396,31,5,1,499406457736,0,3,27,595714245,23,595714245,15,595714245] ++ [43,4,1,238285698,0,1,11,2440312627600,47,5,1,119142849,0,2,43,595714245,15,2939719085336,59,5,1,119142849,0,2,43,595714245,27,2497032288680,63,6,1,0,0,3,59,714857094,47,714857094,31,2996438746416]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,43,47,59,63],19,63,-6848616676069,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,500002171981,0,2941625370920,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,43,47,59,63]⟩] [⟨1,499883029132,0,2941506228071,[(0, 119142849)],[1,3,5,7,9,11,13,15,19,23,27,31,43,47,59,63]⟩]) (HAppend.hAppend [⟨2,499883029132,0,2941506228071,[(0, 119142849)],[2,3,7,11,15,18,19,23,27,31,43,47,59,63]⟩] [⟨3,499763886283,0,2941267942373,[(2, 238285698),(1, 238285698)],[3,7,11,15,19,23,27,31,43,47,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,499763886283,0,2941267942373,[(1, 1457759316202)],[5,7,13,15,23,31,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,499644743434,0,2940910513826,[(5, 357428547),(3, 357428547)],[7,15,23,31,47,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,499763886283,0,2441980627486,[(1, 7600743143651)],[9,11,13,15,27,31,43,47,59,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,499644743434,0,2441623198939,[(9, 357428547),(3, 7600862286500)],[11,15,27,31,43,47,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,499644743434,0,2940910513826,[(9, 1457878459051),(5, 357428547)],[13,15,31,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,499525600585,0,2940433942430,[(13, 476571396),(11, 476571396),(7, 476571396)],[15,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,499763886283,0,2997868460604,[(2, 238285698)],[18,19,23,27,31,59,63]⟩]) (HAppend.hAppend [⟨11,499644743434,0,2997511032057,[(18, 357428547),(3, 357428547)],[19,23,27,31,59,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,499525600585,0,2997034460661,[(19, 476571396),(7, 476571396)],[23,31,63]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,499525600585,0,2497747145774,[(19, 7600981429349),(11, 476571396)],[27,31,59,63]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,499406457736,0,2996438746416,[(27, 595714245),(23, 595714245),(15, 595714245)],[31,63]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨15,238285698,0,1310571339,[(11, 2440312627600)],[43,47,59,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,119142849,0,714857094,[(43, 595714245),(15, 2939719085336)],[47,63]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨17,119142849,0,714857094,[(43, 595714245),(27, 2497032288680)],[59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,0,0,0,[(59, 714857094),(47, 714857094),(31, 2996438746416)],[63]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,43,47,59]⟩
def initial : Sparse.Cells := [(18, 40, 47016287009708),(17, 9, 29081205536793),(16, 11, 13093467367849),(15, 3, 9578746999734),(14, 20, -55101457965134),(13, 6, 4518477662244),(12, 6, -39627030454970),(11, 3, -20543705456925),(10, 1, -6848259247522),(9, 8, -20004819457308),(8, 2, -3180256718989),(7, 3, 2257809116934),(6, 1, 752245610431),(5, 3, -19086184426421),(4, 1, -5390738217018),(3, 2, -13696518495044),(2, 1, -6848497533220),(1, 1, -6848497533220),(0, 1, -6848616676069)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,39,[26,38]⟩,⟨3,14,[6]⟩,⟨5,38,[1,2,9,16,20,21,27,33,34]⟩]
def batchB003 : List Choice := [⟨7,18,[1,2,8,13,14]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,9,[8]⟩,⟨19,5,[4]⟩,⟨23,6,[1,2]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R02150

namespace NOTTKernel.R02150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02150

namespace NOTTKernel.R02150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02150

namespace NOTTKernel.R02150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02150

namespace NOTTKernel.R02150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02150

namespace NOTTKernel.R02150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02150

namespace NOTTKernel.R02150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R02150

namespace NOTTKernel.R02150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,11],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02150
