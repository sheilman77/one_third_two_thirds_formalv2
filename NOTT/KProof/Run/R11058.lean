import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,7,7,7],0)
def packet : Insertion.Rows.Replay.Packet := ⟨5101789430514000000000,51029945270416700352237606,[1,1,1,1,1,1,2,1,2,2,6],[[1208318549332477970081284800000,0,3,4],[2013864248887293223821124200000,0,4,5],[575389785396296609814171000000000,10,0],[2210526315790800000,24,5,1214711769170000,7714446721778647],[20084942119330938011820000000,1,0],[20084942119330938011820000000,1,1],[20084942119330938011820000000,1,2],[20084942119330938011820000000,1,3],[20084942119330938011820000000,1,4],[20084942119330938011820000000,1,5],[1,33,0,1,575389785396296609814171000000000],[1,34,0,1,15535524205700008464982617000000000],[1,33,1,1,575389785396296609814171000000000],[1,34,1,0,575389785396296609814171000000000],[1,33,3,1,575389785396296609814171000000000],[1,34,3,0,575389785396296609814171000000000],[1,33,7,1,575389785396296609814171000000000],[1,34,7,0,575389785396296609814171000000000],[1,33,15,1,575389785396296609814171000000000],[1,34,15,0,575389785396296609814171000000000],[1,33,23,1,575389785396296609814171000000000],[1,34,23,0,575389785396296609814171000000000],[1,33,31,1,1150779570792593219628342000000000],[1,34,31,0,575389785396296609814171000000000],[1,33,39,1,575389785396296609814171000000000],[1,34,39,0,575389785396296609814171000000000],[1,33,47,1,1150779570792593219628342000000000],[1,34,47,0,575389785396296609814171000000000],[1,33,55,1,1150779570792593219628342000000000],[1,34,55,0,575389785396296609814171000000000],[1,33,63,1,3452338712377779658885026000000000],[1,34,63,0,575389785396296609814171000000000]]⟩
def wire : List Int := ([6,0,-5461609031434,11,0,0,1,528677895052,-3045112781955,0,1,1,1,528284210789,112781954887,1,0,393684263,3,2,1,527890526526,112781954887,1,1,787368526,7,3,1,527496842263,112781954887,1,3,1181052789,15,4,1,527103158000,112781954887,1,7,1574737052,23,4,1,527103158000,112781954887,1] ++ ([7,2369995789684,31,5,1,526709473737,112781954887,2,23,1968421315,15,1968421315,39,4,1,787368526,112781954887,1,7,6054206316001,47,5,1,393684263,112781954887,2,39,1968421315,15,6580915789738,55,5,1,393684263,112781954887,2,39,2370389473947,23,2633547368685,63,6,1,0,112781954887,3,55,2362105578] ++ [47,2362105578,31,3160256842422]))
def view : Image := ⟨[0,1,3,7,15,23,31,39,47,55,63],11,63,-5461609031434,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,528677895052,-3045112781955,3166162106367,[],[0,1,3,7,15,23,31,39,47,55,63]⟩] [⟨1,528284210789,112781954887,3165768422104,[(0, 393684263)],[1,3,7,15,23,31,39,47,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨2,527890526526,112781954887,3164981053578,[(1, 787368526)],[3,7,15,23,31,39,47,55,63]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨3,527496842263,112781954887,3163800000789,[(3, 1181052789)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨4,527103158000,112781954887,3162225263737,[(7, 1574737052)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨5,527103158000,112781954887,2635909474263,[(7, 2369995789684)],[23,31,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,526709473737,112781954887,3160256842422,[(23, 1968421315),(15, 1968421315)],[31,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨7,787368526,112781954887,4330526893,[(7, 6054206316001)],[39,47,55,63]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨8,393684263,112781954887,2362105578,[(39, 1968421315),(15, 6580915789738)],[47,63]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨9,393684263,112781954887,2362105578,[(39, 2370389473947),(23, 2633547368685)],[55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,0,112781954887,0,[(55, 2362105578),(47, 2362105578),(31, 3160256842422)],[63]⟩])))))).toArray,[0,1,3,7,15,23,31,39,47,55]⟩
def initial : Sparse.Cells := [(10, 6, 2693483863131),(9, 2, 2735209006379),(8, 2, 1945735322168),(7, 1, 707741345032),(6, 2, -8317422572572),(5, 1, -2976469181285),(4, 1, -5344890233917),(3, 1, -5346464970969),(2, 1, -5347646023758),(1, 1, -5348433392284),(0, 1, -8506721813389)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,94,[1,55,57,76,93]⟩]
def batchB001 : List Choice := [⟨1,15,[]⟩,⟨3,10,[]⟩,⟨7,6,[]⟩,⟨15,3,[2]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R11058

namespace NOTTKernel.R11058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11058

namespace NOTTKernel.R11058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11058

namespace NOTTKernel.R11058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11058

namespace NOTTKernel.R11058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11058

namespace NOTTKernel.R11058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11058

namespace NOTTKernel.R11058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R11058

namespace NOTTKernel.R11058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,7,7,7],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11058
