import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,23,119],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010121709799,[],[[309339748162800000,0,3,4],[156528007177200000,4,1,2],[11504808527500000,3,3,4,3],[26131371806620000,7,4,5],[1047857108890000000000,5,5,7],[1565280071772000000,27,8688],[12652137250000000,1,0],[12652137250000000,1,1],[12652137250000000,1,2],[12652137250000000,1,3],[12652137250000000,1,4],[12652137250000000,1,5],[12652137250000000,1,6],[12652137250000000,1,7]]⟩
def wire : List Int := (([8,6,-13160623926506,24,0,0,0,1689354170794,-9391680430632,0,1,1,0,1812740818226,-9391680430632,1,0,-123386647432,2,1,1,8856496072,0,1,0,1680497674722,3,2,1,132243143504,0,2,2,-246773294864,1,3360995349444,5,2,1,4960155642192,-9391680430632,1,1,-6294829647932,7,3,1,3279657967470] ++ [0,2,5,5041493024166,3,-9442244471898,9,2,1,1685728047296,-9391680430632,1,1,254025541860,11,3,1,5230372574,0,2,9,5041493024166,3,381038312790,13,3,1,4833142871262,-9391680430632,2,9,-9442244471898,5,381038312790,15,4,1,3152645196540,0,3,13,6721990698888,11,-12589659295864,7,508051083720,23,4]) ++ ([1,130808412105,0,1,7,15688795703088,31,5,1,3795641175,0,2,23,635063854650,15,15744247776825,37,3,1,5476313391349,-9391680430632,1,5,-1548473247471,39,4,1,3795815716627,0,2,37,6721990698888,7,-2064630996628,45,4,1,5349300620419,-9391680430632,2,37,508051083720,13,-2064630996628,47,5,1,3668802945697] ++ ([0,3,45,8402488373610,39,635063854650,15,-2580788745785,55,5,1,646966161262,0,2,39,18837645258453,23,-2580788745785,63,6,1,519953390332,0,3,55,762076625580,47,18893097332190,31,-3096946494942,87,5,1,129543198380,0,1,23,6326068625,95,6,1,2530427450,0,2,87,762076625580,31,7591282350] ++ [119,6,1,645700947537,0,2,87,-3096946494942,55,7591282350,127,7,1,518688176607,0,3,119,889089396510,95,-3613104244099,63,8856496075,247,7,1,127012770930,0,1,119,3630817236249,255,8,1,0,0,2,247,1016102167440,127,4149505412856])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,87,95,119,127,247,255],24,255,-13160623926506,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1689354170794,-9391680430632,5513343624716,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,87,95,119,127,247,255]⟩] [⟨1,1812740818226,-9391680430632,7440614594302,[(0, -123386647432)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,87,95,119,127,247,255]⟩]) (HAppend.hAppend [⟨2,8856496072,0,3832845949994,[(0, 1680497674722)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend [⟨3,132243143504,0,4079619244858,[(2, -246773294864),(1, 3360995349444)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4960155642192,-9391680430632,21837784335818,[(1, -6294829647932)],[5,7,13,15,23,31,37,39,45,47,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3279657967470,0,16796291311652,[(5, 5041493024166),(3, -9442244471898)],[7,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1685728047296,-9391680430632,8740073956234,[(1, 254025541860)],[9,11,13,15,31,45,47,63,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5230372574,0,3698580932068,[(9, 5041493024166),(3, 381038312790)],[11,15,31,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,4833142871262,-9391680430632,23010230926820,[(9, -9442244471898),(5, 381038312790)],[13,15,31,45,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3152645196540,0,16288240227932,[(13, 6721990698888),(11, -12589659295864),(7, 508051083720)],[15,31,47,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,130808412105,0,1179056305757,[(7, 15688795703088)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,3795641175,0,543992451107,[(23, 635063854650),(15, 15744247776825)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,5476313391349,-9391680430632,30214146643380,[(5, -1548473247471)],[37,39,45,47,55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,3795815716627,0,23492155944492,[(37, 6721990698888),(7, -2064630996628)],[39,47,55,63,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,5349300620419,-9391680430632,31453947614731,[(37, 508051083720),(13, -2064630996628)],[45,47,63,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3668802945697,0,23051459241121,[(45, 8402488373610),(39, 635063854650),(15, -2580788745785)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,646966161262,0,4654510686039,[(39, 18837645258453),(23, -2580788745785)],[55,63,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,519953390332,0,4158361908931,[(55, 762076625580),(47, 18893097332190),(31, -3096946494942)],[63,127,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,129543198380,0,1298477794337,[(23, 6326068625)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,2530427450,0,536401168757,[(87, 762076625580),(31, 7591282350)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,645700947537,0,4646919403689,[(87, -3096946494942),(55, 7591282350)],[119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,518688176607,0,4149505412856,[(119, 889089396510),(95, -3613104244099),(63, 8856496075)],[127,255]⟩] (List.replicate 119 (default : Site)))) (HAppend.hAppend [⟨22,127012770930,0,1016102167440,[(119, 3630817236249)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,0,0,[(247, 1016102167440),(127, 4149505412856)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,87,95,119,127,247]⟩
def initial : Sparse.Cells := [(23, 67, 67448756444146),(22, 10, 3015970576711),(21, 57, -182250044339757),(20, 10, -33292201785779),(19, 14, -34181797357569),(18, 3, -7986385597503),(17, 33, -73375744114598),(16, 7, -16068115679900),(15, 15, -283407067609590),(14, 3, -94593597083829),(13, 4, -75670966672979),(12, 1, -30518993899973),(11, 11, -28565145742656),(10, 3, -8005363803378),(9, 8, -148418955717828),(8, 2, -60453392274320),(7, 3, -28876330153474),(6, 1, -22421665462710),(5, 3, -55071750912642),(4, 1, -28970520652502),(3, 2, -21649914771142),(2, 1, -11480126251784),(1, 1, -22675691004570),(0, 1, -22552304357138)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,80,[]⟩]
def batchB001 : List Choice := [⟨3,39,[]⟩,⟨5,16,[]⟩,⟨7,14,[]⟩]
def batchB004 : List Choice := [⟨9,33,[]⟩,⟨11,13,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB016 : List Choice := [⟨87,4,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 batchB016))⟩
end NOTTKernel.R05547

namespace NOTTKernel.R05547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05547

namespace NOTTKernel.R05547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05547

namespace NOTTKernel.R05547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05547

namespace NOTTKernel.R05547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05547

namespace NOTTKernel.R05547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05547

namespace NOTTKernel.R05547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05547

namespace NOTTKernel.R05547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05547

namespace NOTTKernel.R05547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 passB016))
end NOTTKernel.R05547

namespace NOTTKernel.R05547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,23,119],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05547
