import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,95],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10066695327576,[],[[50000000000000000,7,5,6],[2208651371329000000000,5,6,7],[139567431433550000000,25,7,20,173],[83369159470000000,1,0],[83369159470000000,1,1],[83369159470000000,1,2],[83369159470000000,1,3],[83369159470000000,1,4],[83369159470000000,1,5],[83369159470000000,1,6],[83369159470000000,1,7]]⟩
def wire : List Int := (([8,4,-22870250267667,18,0,0,0,2858043956247,0,0,1,1,1,2849707040300,0,1,0,8336915947,2,1,1,2849707040300,0,1,0,8336915947,3,2,1,2841370124353,0,2,2,16673831894,1,16673831894,5,2,1,2841370124353,0,1,1,16673831894,7,3,1,2833033208406] ++ [0,2,5,25010747841,3,25010747841,9,2,1,2841370124353,0,1,1,16673831894,11,3,1,2833033208406,0,2,9,25010747841,3,25010747841,13,3,1,2833033208406,0,2,9,25010747841,5,25010747841,15,4,1,2824696292459,0,3,13,33347663788,11,33347663788,7,33347663788,23,4]) ++ ([1,6276097663788,0,1,7,-13772257821528,31,5,1,6267760747841,0,2,23,41684579735,15,-17215322276910,63,6,1,16673831894,0,1,31,37506521495682,87,5,1,6850458005183,0,1,23,-2871801706975,95,6,1,6842121089236,0,2,87,50021495682,31,-3446162048370,127,7,1,591034173289,0,2] ++ [95,43757608411629,63,-4020522389765,223,7,1,6251086915947,0,1,95,4137239213023,255,8,1,0,0,2,223,50008695327576,127,4728273386312]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,223,255],18,255,-22870250267667,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2858043956247,0,21082319374789,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,223,255]⟩] [⟨1,2849707040300,0,21073982458842,[(0, 8336915947)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,2849707040300,0,21073982458842,[(0, 8336915947)],[2,3,7,11,15,23,31,63,87,95,127,223,255]⟩] [⟨3,2841370124353,0,21057308626948,[(2, 16673831894),(1, 16673831894)],[3,7,11,15,23,31,63,87,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2841370124353,0,21057308626948,[(1, 16673831894)],[5,7,13,15,23,31,63,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2833033208406,0,21032297879107,[(5, 25010747841),(3, 25010747841)],[7,15,23,31,63,87,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2841370124353,0,21057308626948,[(1, 16673831894)],[9,11,13,15,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2833033208406,0,21032297879107,[(9, 25010747841),(3, 25010747841)],[11,15,31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2833033208406,0,21032297879107,[(9, 25010747841),(5, 25010747841)],[13,15,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2824696292459,0,20998950215319,[(13, 33347663788),(11, 33347663788),(7, 33347663788)],[15,31,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6276097663788,0,38255957071964,[(7, -13772257821528)],[23,31,63,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6267760747841,0,38214272492229,[(23, 41684579735),(15, -17215322276910)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,16673831894,0,707750996547,[(31, 37506521495682)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,6850458005183,0,48535903293623,[(23, -2871801706975)],[87,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6842121089236,0,48485881797941,[(87, 50021495682),(31, -3446162048370)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,591034173289,0,4728273386312,[(95, 43757608411629),(63, -4020522389765)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨16,6251086915947,0,50008695327576,[(95, 4137239213023)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(223, 50008695327576),(127, 4728273386312)],[255]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,223]⟩
def initial : Sparse.Cells := [(17, 39, 255891160894533),(16, 14, -527899267086356),(15, 25, -34538141262975),(14, 14, -585820616068678),(13, 3, -118392864901464),(12, 11, -17098296669688),(11, 11, -429670033122190),(10, 3, -109777459780539),(9, 8, -182295048865576),(8, 2, -45640457543970),(7, 3, -68460686315955),(6, 1, -22845239519826),(5, 3, -68460686315955),(4, 1, -22845239519826),(3, 2, -45690479039652),(2, 1, -22861913351720),(1, 1, -22861913351720),(0, 1, -22870250267667)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01349

namespace NOTTKernel.R01349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01349

namespace NOTTKernel.R01349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01349

namespace NOTTKernel.R01349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01349

namespace NOTTKernel.R01349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01349

namespace NOTTKernel.R01349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01349

namespace NOTTKernel.R01349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,95],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01349
