import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,31,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[13854672567340000,7,6,7],[36145327432660000,8,6,7],[896131519763000000000,5,7,8],[20519342401185000000,32,8,200,1849,9245,3],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := ([9,7,-33564583101487,16,0,0,0,4194777571145,0,0,1,1,0,4184676561044,0,1,0,10101010101,2,1,0,4184676561044,0,1,0,10101010101,3,2,1,4174575550943,0,2,2,20202020202,1,20202020202,5,2,1,4174575550943,0,1,1,20202020202,7,3,1,4164474540842] ++ ([0,2,5,30303030303,3,30303030303,15,4,1,4154373530741,0,1,7,40404040404,31,5,1,5384761927065,0,1,15,-6151941981620,63,6,1,5374660916964,0,1,31,60606060606,127,7,1,20202020202,0,1,63,37481212277334,159,6,1,8582397877438,0,1,31,-19185815702238,191,7] ++ [1,8572296867337,0,2,159,70707070707,63,-22383451652611,255,8,1,3217837970575,0,2,191,42835671174096,127,-25581087602984,415,7,1,5364559906863,0,1,159,22524865794025,447,8,1,5354458896762,0,2,415,80808080808,191,25742703764600,511,9,1,0,0,2,447,48190130070858,255,28960541735175]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,159,191,255,415,447,511],16,511,-33564583101487,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4194777571145,0,34870340589521,[],[0,1,2,3,5,7,15,31,63,127,159,191,255,415,447,511]⟩] (HAppend.hAppend [⟨1,4184676561044,0,34860239579420,[(0, 10101010101)],[1,3,5,7,15,31,63,127,159,191,255,415,447,511]⟩] [⟨2,4184676561044,0,34860239579420,[(0, 10101010101)],[2,3,7,15,31,63,127,159,191,255,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4174575550943,0,34840037559218,[(2, 20202020202),(1, 20202020202)],[3,7,15,31,63,127,159,191,255,415,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4174575550943,0,34840037559218,[(1, 20202020202)],[5,7,15,31,63,127,159,191,255,415,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4164474540842,0,34809734528915,[(5, 30303030303),(3, 30303030303)],[7,15,31,63,127,159,191,255,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4154373530741,0,34769330488511,[(7, 40404040404)],[15,31,63,127,159,191,255,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5384761927065,0,40921272470131,[(15, -6151941981620)],[31,63,127,159,191,255,415,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,5374660916964,0,40860666409525,[(31, 60606060606)],[63,127,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨9,20202020202,0,3379454132191,[(63, 37481212277334)],[127,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,8582397877438,0,70795803945691,[(31, -19185815702238)],[159,191,255,415,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,8572296867337,0,71796212909271,[(159, 70707070707),(63, -22383451652611)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,3217837970575,0,28960541735175,[(191, 42835671174096),(127, -25581087602984)],[255,511]⟩] (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨13,5364559906863,0,48270938151666,[(159, 22524865794025)],[415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,5354458896762,0,48190130070858,[(415, 80808080808),(191, 25742703764600)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,0,0,0,[(447, 48190130070858),(255, 28960541735175)],[511]⟩])))))).toArray,[3,5,7,15,31,63,127,159,191,255,415,447]⟩
def initial : Sparse.Cells := [(15, 18, 190261067590164),(14, 9, -316137700404096),(13, 3, -108829394670930),(12, 9, -187957278260037),(11, 6, -362006952563190),(10, 3, -176403992053005),(9, 3, -6221089932471),(8, 3, -118664726764473),(7, 3, -118846544946291),(6, 3, -100390719001431),(5, 3, -100511931122643),(4, 1, -33534280071184),(3, 2, -67068560142368),(2, 1, -33554482091386),(1, 1, -33554482091386),(0, 1, -33564583101487)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10762

namespace NOTTKernel.R10762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10762

namespace NOTTKernel.R10762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10762

namespace NOTTKernel.R10762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10762

namespace NOTTKernel.R10762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10762

namespace NOTTKernel.R10762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10762

namespace NOTTKernel.R10762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,31,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10762
