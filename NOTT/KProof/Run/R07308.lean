import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000301639256,[],[[887406171809800000,0,0,1],[81734778982500000,0,4,5],[15429524603850000000,25,7,20,173],[377049070000000,1,0],[377049070000000,1,1],[377049070000000,1,2],[377049070000000,1,3],[377049070000000,1,4],[377049070000000,1,5],[377049070000000,1,6],[377049070000000,1,7]]⟩
def wire : List Int := ([8,1,-5905098725301,15,0,0,0,308892131333,0,0,1,1,1,308854426426,0,1,0,37704907,2,1,1,308854426426,0,1,0,8874099423005,3,2,1,308816721519,0,2,2,75409814,1,75409814,5,2,1,308816721519,0,1,1,75409814,7,3,1,308779016612] ++ ([0,2,5,113114721,3,113114721,11,3,1,308779016612,0,1,3,113114721,15,4,1,308741311705,0,2,11,150819628,7,150819628,21,3,1,308779016612,0,1,5,113114721,23,4,1,308741311705,0,2,21,150819628,7,150819628,31,5,1,308703606798,0,2] ++ [23,188524535,15,188524535,47,5,1,308703606798,0,1,15,817536314360,63,6,1,308665901891,0,2,47,226229442,31,226229442,127,7,1,308628196984,0,1,63,263934349,255,8,1,0,0,1,127,2469025575872]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,255],15,255,-5905098725301,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,308892131333,0,2470081313268,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,255]⟩] (HAppend.hAppend [⟨1,308854426426,0,2470043608361,[(0, 37704907)],[1,3,5,7,11,15,21,23,31,47,63,127,255]⟩] [⟨2,308854426426,0,2470043608361,[(0, 8874099423005)],[2,3,7,11,15,23,31,47,63,127,255]⟩])) (HAppend.hAppend [⟨3,308816721519,0,2469968198547,[(2, 75409814),(1, 75409814)],[3,7,11,15,23,31,47,63,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,308816721519,0,2469968198547,[(1, 75409814)],[5,7,15,21,23,31,47,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,308779016612,0,2469855083826,[(5, 113114721),(3, 113114721)],[7,15,23,31,47,63,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,308779016612,0,2469855083826,[(3, 113114721)],[11,15,31,47,63,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,308741311705,0,2469704264198,[(11, 150819628),(7, 150819628)],[15,31,47,63,127,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,308779016612,0,2469855083826,[(5, 113114721)],[21,23,31,63,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,308741311705,0,2469704264198,[(21, 150819628),(7, 150819628)],[23,31,63,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,308703606798,0,2469515739663,[(23, 188524535),(15, 188524535)],[31,63,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,308703606798,0,2469515739663,[(15, 817536314360)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,308665901891,0,2469289510221,[(47, 226229442),(31, 226229442)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,308628196984,0,2469025575872,[(63, 263934349)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,0,0,0,[(127, 2469025575872)],[255]⟩])))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,127]⟩
def initial : Sparse.Cells := [(14, 14, 366803771153),(13, 14, -34199554291055),(12, 14, -34203249371941),(11, 5, -7687803373159),(10, 9, -26518613210970),(9, 4, -14744824986826),(8, 1, -5904872495859),(7, 5, -11775484944959),(6, 2, -2935683273620),(5, 3, -8840555769479),(4, 1, -5904985610580),(3, 2, -2935909503062),(2, 1, 2969000697704),(1, 1, -5905061020394),(0, 1, -5905098725301)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,86,[]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩]
def batchB003 : List Choice := [⟨5,36,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,11,[]⟩,⟨23,3,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R07308

namespace NOTTKernel.R07308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07308

namespace NOTTKernel.R07308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07308

namespace NOTTKernel.R07308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07308

namespace NOTTKernel.R07308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07308

namespace NOTTKernel.R07308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07308

namespace NOTTKernel.R07308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R07308

namespace NOTTKernel.R07308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07308
