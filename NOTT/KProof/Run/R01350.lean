import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,127],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035902052392,[],[[50000000000000000,7,5,6],[2422331291513000000000,5,6,7],[128883435424350000000,25,7,20,173],[44877565490000000,1,0],[44877565490000000,1,1],[44877565490000000,1,2],[44877565490000000,1,3],[44877565490000000,1,4],[44877565490000000,1,5],[44877565490000000,1,6],[44877565490000000,1,7]]⟩
def wire : List Int := (([8,4,-20841470365466,17,0,0,0,2613570760879,0,0,1,1,1,2609083004330,0,1,0,4487756549,2,1,1,2609083004330,0,1,0,4487756549,3,2,1,2604595247781,0,2,2,8975513098,1,8975513098,5,2,1,2604595247781,0,1,1,8975513098,7,3,1,2600107491232] ++ [0,2,5,13463269647,3,13463269647,9,2,1,2604595247781,0,1,1,8975513098,11,3,1,2600107491232,0,2,9,13463269647,3,13463269647,13,3,1,2600107491232,0,2,9,13463269647,5,13463269647,15,4,1,2595619734683,0,3,13,17951026196,11,17951026196,7,17951026196,23,4]) ++ ([1,6260701026196,0,1,7,-14642374139856,31,5,1,6256213269647,0,2,23,22438782745,15,-18302967674820,63,6,1,8975513098,0,1,31,37483426539294,87,5,1,6411550686621,0,1,23,-754248302125,95,6,1,6407062930072,0,2,87,26926539294,31,-905097962550,127,7,1,159825173523,0,2] ++ [95,43730664295843,63,-1055947622975,255,8,1,0,0,1,127,1278601388184]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,255],17,255,-20841470365466,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2613570760879,0,19447990195173,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,255]⟩] (HAppend.hAppend [⟨1,2609083004330,0,19443502438624,[(0, 4487756549)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,255]⟩] [⟨2,2609083004330,0,19443502438624,[(0, 4487756549)],[2,3,7,11,15,23,31,63,87,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2604595247781,0,19434526925526,[(2, 8975513098),(1, 8975513098)],[3,7,11,15,23,31,63,87,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2604595247781,0,19434526925526,[(1, 8975513098)],[5,7,13,15,23,31,63,87,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2600107491232,0,19421063655879,[(5, 13463269647),(3, 13463269647)],[7,15,23,31,63,87,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,2604595247781,0,19434526925526,[(1, 8975513098)],[9,11,13,15,31,63,95,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2600107491232,0,19421063655879,[(9, 13463269647),(3, 13463269647)],[11,15,31,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2600107491232,0,19421063655879,[(9, 13463269647),(5, 13463269647)],[13,15,31,63,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,2595619734683,0,19403112629683,[(13, 17951026196),(11, 17951026196),(7, 17951026196)],[15,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6260701026196,0,37728519087248,[(7, -14642374139856)],[23,31,63,87,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6256213269647,0,37706080304503,[(23, 22438782745),(15, -18302967674820)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,8975513098,0,222653765209,[(31, 37483426539294)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,6411550686621,0,45036192223321,[(23, -754248302125)],[87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6407062930072,0,45009265684027,[(87, 26926539294),(31, -905097962550)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,159825173523,0,1278601388184,[(95, 43730664295843),(63, -1055947622975)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,0,0,0,[(127, 1278601388184)],[255]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127]⟩
def initial : Sparse.Cells := [(16, 25, 88187963454850),(15, 25, 56222928750250),(14, 14, -537608718122844),(13, 3, -108633498804459),(12, 11, -6782229415983),(11, 11, -419099921348217),(10, 3, -106370753898084),(9, 8, -166372742399808),(8, 2, -41629087652344),(7, 3, -62443631478516),(6, 1, -20828007095819),(5, 3, -62443631478516),(4, 1, -20828007095819),(3, 2, -41656014191638),(2, 1, -20836982608917),(1, 1, -20836982608917),(0, 1, -20841470365466)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01350

namespace NOTTKernel.R01350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01350

namespace NOTTKernel.R01350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01350

namespace NOTTKernel.R01350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01350

namespace NOTTKernel.R01350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01350

namespace NOTTKernel.R01350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01350

namespace NOTTKernel.R01350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,127],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01350
