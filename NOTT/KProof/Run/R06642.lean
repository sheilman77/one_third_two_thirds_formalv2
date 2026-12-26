import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,2,5,7,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002943539600,[],[[630599559706600000,0,0,1],[341144115124100000,0,3,4],[14128162584700000000,25,6,20,157],[4205056570000000,1,0],[4205056570000000,1,1],[4205056570000000,1,2],[4205056570000000,1,3],[4205056570000000,1,4],[4205056570000000,1,5],[4205056570000000,1,6]]⟩
def wire : List Int := (([7,1,-5476607550962,18,0,0,0,285506791293,0,0,1,1,1,285086285636,0,1,0,420505657,2,1,1,285086285636,0,1,0,6306416102723,3,2,1,284665779979,0,2,2,841011314,1,841011314,5,2,1,284665779979,0,1,1,841011314,7,3,1,284245274322] ++ [0,2,5,1261516971,3,1261516971,10,2,1,284665779979,0,1,2,841011314,11,3,1,284245274322,0,2,10,1261516971,3,1261516971,15,4,1,283824768665,0,2,11,1682022628,7,1682022628,21,3,1,284245274322,0,1,5,3412702668212,23,4,1,283824768665,0,2]) ++ ([21,1682022628,7,3413123173869,31,5,1,283404263008,0,2,23,2102528285,15,2102528285,39,4,1,283824768665,0,1,7,1682022628,47,5,1,283404263008,0,2,39,2102528285,15,2102528285,55,5,1,283404263008,0,2,39,3413543679526,23,2102528285,63,6,1,282983757351,0,3] ++ [55,2523033942,47,2523033942,31,2523033942,95,6,1,420505657,0,1,31,1697902544106,127,7,1,0,0,2,95,2943539599,63,1980886301457]))
def view : Image := ⟨[0,1,2,3,5,7,10,11,15,21,23,31,39,47,55,63,95,127],18,127,-5476607550962,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,285506791293,0,1707153668560,[],[0,1,2,3,5,7,10,11,15,21,23,31,39,47,55,63,95,127]⟩] (HAppend.hAppend [⟨1,285086285636,0,1706733162903,[(0, 420505657)],[1,3,5,7,11,15,21,23,31,39,47,55,63,95,127]⟩] [⟨2,285086285636,0,1706733162903,[(0, 6306416102723)],[2,3,7,10,11,15,23,31,39,47,55,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,284665779979,0,1705892151589,[(2, 841011314),(1, 841011314)],[3,7,11,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,284665779979,0,1705892151589,[(1, 841011314)],[5,7,15,21,23,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,284245274322,0,1704630634618,[(5, 1261516971),(3, 1261516971)],[7,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨6,284665779979,0,1705892151589,[(2, 841011314)],[10,11,15,31,47,63,95,127]⟩] [⟨7,284245274322,0,1704630634618,[(10, 1261516971),(3, 1261516971)],[11,15,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,283824768665,0,1702948611990,[(11, 1682022628),(7, 1682022628)],[15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨9,284245274322,0,1704630634618,[(5, 3412702668212)],[21,23,31,55,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,283824768665,0,1702948611990,[(21, 1682022628),(7, 3413123173869)],[23,31,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,283404263008,0,1700846083705,[(23, 2102528285),(15, 2102528285)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,283824768665,0,1985511863684,[(7, 1682022628)],[39,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,283404263008,0,1983409335399,[(39, 2102528285),(15, 2102528285)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,283404263008,0,1983409335399,[(39, 3413543679526),(23, 2102528285)],[55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,282983757351,0,1980886301457,[(55, 2523033942),(47, 2523033942),(31, 2523033942)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,420505657,0,2943539599,[(31, 1697902544106)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(95, 2943539599),(63, 1980886301457)],[127]⟩])))))).toArray,[1,2,3,5,7,10,11,15,21,23,31,39,47,55,63,95]⟩
def initial : Sparse.Cells := [(17, 36, 11101860405111),(16, 10, 1145772773218),(15, 26, -41576391601979),(14, 7, -1800020509930),(13, 9, -24008717306699),(12, 3, -10111211886110),(11, 10, -15833252667842),(10, 4, -1937849775538),(9, 1, -2062643365779),(8, 6, -13916428175154),(7, 3, -3810262356928),(6, 1, 830649563075),(5, 3, -10116257953994),(4, 1, -5475346033991),(3, 2, -4644696470916),(2, 1, 829808551761),(1, 1, -5476187045305),(0, 1, -5476607550962)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,76,[]⟩,⟨2,4,[]⟩,⟨3,6,[]⟩]
def batchB003 : List Choice := [⟨5,26,[]⟩,⟨7,8,[]⟩,⟨10,0,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R06642

namespace NOTTKernel.R06642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06642

namespace NOTTKernel.R06642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06642

namespace NOTTKernel.R06642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06642

namespace NOTTKernel.R06642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06642

namespace NOTTKernel.R06642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06642

namespace NOTTKernel.R06642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R06642

namespace NOTTKernel.R06642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,2,5,7,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06642
