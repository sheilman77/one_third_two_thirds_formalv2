import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09648
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,31,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046359105921,[],[[50000000000000000,7,6,7],[1344161897191000000000,5,7,8],[36558381028090000000,32,8,100,953,9530,5],[51510117690000000,1,0],[51510117690000000,1,1],[51510117690000000,1,2],[51510117690000000,1,3],[51510117690000000,1,4],[51510117690000000,1,5],[51510117690000000,1,6],[51510117690000000,1,7],[51510117690000000,1,8]]⟩
def wire : List Int := (([9,7,-33469231043474,18,0,0,0,3702197208730,0,0,1,1,0,3697046196961,0,1,0,5151011769,2,1,0,3697046196961,0,1,0,5151011769,3,2,1,3691895185192,0,2,2,10302023538,1,10302023538,5,2,1,3691895185192,0,1,1,10302023538,7,3,1,3686744173423] ++ [0,2,5,15453035307,3,15453035307,11,3,1,3686744173423,0,1,3,15453035307,15,4,1,3681593161654,0,2,11,20604047076,7,20604047076,21,3,1,3686744173423,0,1,5,15453035307,23,4,1,3681593161654,0,2,21,20604047076,7,20604047076,31,5,1,6263354047076,0,2]) ++ ([23,-12908804427110,15,-12908804427110,47,5,1,3676442149885,0,1,15,25755058845,63,6,1,6258203035307,0,2,47,-15490565312532,31,30906070614,127,7,1,10302023538,0,1,63,43735307082383,159,6,1,8569879240925,0,1,31,-13839151163094,191,7,1,8564728229156,0,2,159,36057082383,63,-16145676356943] ++ [255,8,1,2316827217387,0,2,191,49983208094152,127,-18452201550792,511,9,1,0,0,1,255,20851444956483]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,159,191,255,511],18,511,-33469231043474,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3702197208730,0,30721250352077,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,159,191,255,511]⟩] [⟨1,3697046196961,0,30716099340308,[(0, 5151011769)],[1,3,5,7,11,15,21,23,31,47,63,127,159,191,255,511]⟩]) (HAppend.hAppend [⟨2,3697046196961,0,30716099340308,[(0, 5151011769)],[2,3,7,11,15,23,31,47,63,127,159,191,255,511]⟩] [⟨3,3691895185192,0,30705797316770,[(2, 10302023538),(1, 10302023538)],[3,7,11,15,23,31,47,63,127,159,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3691895185192,0,30705797316770,[(1, 10302023538)],[5,7,15,21,23,31,47,63,127,159,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3686744173423,0,30690344281463,[(5, 15453035307),(3, 15453035307)],[7,15,23,31,47,63,127,159,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3686744173423,0,30690344281463,[(3, 15453035307)],[11,15,31,47,63,127,159,191,255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3681593161654,0,30669740234387,[(11, 20604047076),(7, 20604047076)],[15,31,47,63,127,159,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,3686744173423,0,33277256178654,[(5, 15453035307)],[21,23,31,63,127,159,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3681593161654,0,33256652131578,[(21, 20604047076),(7, 20604047076)],[23,31,63,127,159,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6263354047076,0,46165456558688,[(23, -12908804427110),(15, -12908804427110)],[31,63,127,159,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,3676442149885,0,30643985175542,[(15, 25755058845)],[47,63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,6258203035307,0,46134550488074,[(47, -15490565312532),(31, 30906070614)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,10302023538,0,2399243405691,[(63, 43735307082383)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,8569879240925,0,70870710133018,[(31, -13839151163094)],[159,191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,8564728229156,0,70834653050635,[(159, 36057082383),(63, -16145676356943)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,2316827217387,0,20851444956483,[(191, 49983208094152),(127, -18452201550792)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨17,0,0,0,[(255, 20851444956483)],[511]⟩])))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,159,191,255]⟩
def initial : Sparse.Cells := [(17, 37, 185728224222244),(16, 37, -585775239167627),(15, 23, -1428279273337522),(14, 9, -541491088643892),(13, 14, -48778930284513),(12, 14, -661073229437875),(11, 5, -166959829334695),(10, 9, -416938728176046),(9, 4, -133670883703136),(8, 1, -33438324972860),(7, 5, -167088604628920),(6, 2, -66876649945720),(5, 3, -100314974918580),(4, 1, -33453778008167),(3, 2, -66907556016334),(2, 1, -33464080031705),(1, 1, -33464080031705),(0, 1, -33469231043474)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09648

namespace NOTTKernel.R09648
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09648

namespace NOTTKernel.R09648
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09648

namespace NOTTKernel.R09648
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09648

namespace NOTTKernel.R09648
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09648

namespace NOTTKernel.R09648
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09648

namespace NOTTKernel.R09648
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,31,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09648
