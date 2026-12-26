import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07313
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,31,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016568589024,[],[[186390452045450000,2,3,4],[29824858315940000,7,5,6],[164485256374900000000,25,6,20,157],[23669412890000000,1,0],[23669412890000000,1,1],[23669412890000000,1,2],[23669412890000000,1,3],[23669412890000000,1,4],[23669412890000000,1,5],[23669412890000000,1,6]]⟩
def wire : List Int := (([7,1,-21820437665483,19,0,0,0,3306273716520,0,0,1,1,1,3303906775231,0,1,0,2366941289,2,1,1,3303906775231,0,1,0,2366941289,3,2,1,4042836687385,0,2,2,-1477859824308,1,-1477859824308,5,2,1,3301539833942,0,1,1,4733882578,7,3,1,4040469746096] ++ [0,2,5,-2216789736462,3,7100823867,11,3,1,312660705187,0,1,3,11190527946594,15,4,1,310293763898,0,2,11,9467765156,7,14920703928792,21,3,1,7026981933562,0,1,5,-11176326298860,23,4,1,7765911845716,0,2,21,-2955719648616,7,-14901768398480,31,5,1,4035735863518,0,2]) ++ ([23,18650879910990,15,-18627210498100,63,6,1,309586237193,0,1,31,22356897757950,67,3,1,3733250450192,0,1,3,928758711579,71,4,1,3730883508903,0,2,67,9467765156,7,1238344948772,75,4,1,3074467994,0,2,67,14920703928792,11,1238344948772,79,5,1,707526705,0,3,75,11834706445] ++ [71,18650879910990,15,1547931185965,87,5,1,7456325608523,0,2,71,-18627210498100,23,1547931185965,95,6,1,3726149626325,0,3,87,22381055893188,79,-22352652597720,31,1857517423158,127,7,1,0,0,2,95,26083047384275,63,2167103660351]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,63,67,71,75,79,87,95,127],19,127,-21820437665483,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3306273716520,0,14695609505347,[],[0,1,2,3,5,7,11,15,21,23,31,63,67,71,75,79,87,95,127]⟩] [⟨1,3303906775231,0,14693242564058,[(0, 2366941289)],[1,3,5,7,11,15,21,23,31,63,67,71,75,79,87,95,127]⟩]) (HAppend.hAppend [⟨2,3303906775231,0,14693242564058,[(0, 2366941289)],[2,3,7,11,15,23,31,63,67,71,75,79,87,95,127]⟩] [⟨3,4042836687385,0,16171102388366,[(2, -1477859824308),(1, -1477859824308)],[3,7,11,15,23,31,63,67,71,75,79,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3301539833942,0,17982240164850,[(1, 4733882578)],[5,7,15,21,23,31,63,71,79,87,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4040469746096,0,20199029901312,[(5, -2216789736462),(3, 7100823867)],[7,15,23,31,63,71,79,87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,312660705187,0,4980574441772,[(3, 11190527946594)],[11,15,31,63,75,79,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,310293763898,0,5278325972520,[(11, 9467765156),(7, 14920703928792)],[15,31,63,79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,7026981933562,0,40219161680675,[(5, -11176326298860)],[21,23,31,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,7765911845716,0,43174881329291,[(21, -2955719648616),(7, -14901768398480)],[23,31,63,87,95,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,4035735863518,0,24524001418301,[(23, 18650879910990),(15, -18627210498100)],[31,63,95,127]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,309586237193,0,2167103660351,[(31, 22356897757950)],[63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3733250450192,0,18662933421792,[(3, 928758711579)],[67,71,75,79,87,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,3730883508903,0,22381274697545,[(67, 9467765156),(7, 1238344948772)],[71,79,87,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3074467994,0,3742229493000,[(67, 14920703928792),(11, 1238344948772)],[75,79,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,707526705,0,3730394786555,[(75, 11834706445),(71, 18650879910990),(15, 1547931185965)],[79,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,7456325608523,0,48464103277463,[(71, -18627210498100),(23, 1547931185965)],[87,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,3726149626325,0,26083047384275,[(87, 22381055893188),(79, -22352652597720),(31, 1857517423158)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(95, 26083047384275),(63, 2167103660351)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,63,67,71,75,79,87,95]⟩
def initial : Sparse.Cells := [(18, 41, 73884129860644),(17, 32, -761660848427969),(16, 9, -349810961083086),(15, 14, -97231360051021),(14, 4, -36627051122534),(13, 5, -111608159324566),(12, 2, -44734343673846),(11, 9, -18616470951346),(10, 9, -219828550772896),(9, 4, -151258474011880),(8, 1, -32989663140476),(7, 5, -50037543914476),(6, 2, -24210805203816),(5, 3, -70607786027348),(4, 1, -21813336841616),(3, 2, -46591861097004),(2, 1, -21818070724194),(1, 1, -21818070724194),(0, 1, -21820437665483)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,26,[]⟩,⟨2,25,[]⟩,⟨3,24,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩]
def batchB005 : List Choice := [⟨11,20,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨67,6,[]⟩,⟨71,2,[]⟩,⟨75,4,[]⟩,⟨79,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R07313

namespace NOTTKernel.R07313
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07313

namespace NOTTKernel.R07313
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07313

namespace NOTTKernel.R07313
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07313

namespace NOTTKernel.R07313
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07313

namespace NOTTKernel.R07313
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07313

namespace NOTTKernel.R07313
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R07313

namespace NOTTKernel.R07313
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,31,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07313
