import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,15,15,31,127],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217317858305546227734952,[],[[1000000000000000000,24,7,1214711769170000,9492800247880647],[3257611419432784668690000000,1,0],[3257611419432784668690000000,1,1],[3257611419432784668690000000,1,2],[3257611419432784668690000000,1,3],[3257611419432784668690000000,1,4],[3257611419432784668690000000,1,5],[3257611419432784668690000000,1,6],[3257611419432784668690000000,1,7]]⟩
def wire : List Int := ([8,0,-78274304841297,13,0,0,1,10021454382856,0,0,1,1,1,10018772584999,0,1,0,2681797857,3,2,1,10016090787142,0,1,1,5363595714,5,2,1,10016090787142,0,1,1,5363595714,7,3,1,10013408989285,0,2,5,8045393571,3,8045393571,11,3,1,10013408989285] ++ ([0,1,3,8045393571,15,4,1,10010727191428,0,2,11,10727191428,7,10727191428,31,5,1,10008045393571,0,1,15,13408989285,47,5,1,10008045393571,0,1,15,13408989285,63,6,1,10005363595714,0,2,47,16090787142,31,16090787142,95,6,1,10005363595714,0,1,31,16090787142] ++ [127,7,1,10002681797857,0,2,95,18772584999,63,18772584999,255,8,1,0,0,1,127,80021454382856]))
def view : Image := ⟨[0,1,3,5,7,11,15,31,47,63,95,127,255],13,255,-78274304841297,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,10021454382856,0,80096544722852,[],[0,1,3,5,7,11,15,31,47,63,95,127,255]⟩] (HAppend.hAppend [⟨1,10018772584999,0,80093862924995,[(0, 2681797857)],[1,3,5,7,11,15,31,47,63,95,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨2,10016090787142,0,80088499329281,[(1, 5363595714)],[3,7,11,15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨3,10016090787142,0,80088499329281,[(1, 5363595714)],[5,7,15,31,47,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨4,10013408989285,0,80080453935710,[(5, 8045393571),(3, 8045393571)],[7,15,31,47,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨5,10013408989285,0,80080453935710,[(3, 8045393571)],[11,15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,10010727191428,0,80069726744282,[(11, 10727191428),(7, 10727191428)],[15,31,47,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨7,10008045393571,0,80056317754997,[(15, 13408989285)],[31,63,95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨8,10008045393571,0,80056317754997,[(15, 13408989285)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,10005363595714,0,80040226967855,[(47, 16090787142),(31, 16090787142)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,10005363595714,0,80040226967855,[(31, 16090787142)],[95,127,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨11,10002681797857,0,80021454382856,[(95, 18772584999),(63, 18772584999)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,0,0,0,[(127, 80021454382856)],[255]⟩])))))).toArray,[0,1,3,5,7,11,15,31,47,63,95,127]⟩
def initial : Sparse.Cells := [(12, 9, 16400158933995),(11, 9, -703792930511709),(10, 3, -234653961258900),(9, 6, -469307922517800),(8, 3, -234702233620326),(7, 3, -234702233620326),(6, 3, -234742460588181),(5, 1, -78258214054155),(4, 2, -156516428108310),(3, 1, -78266259447726),(2, 1, -78266259447726),(1, 1, -78271623043440),(0, 1, -78274304841297)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10969

namespace NOTTKernel.R10969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10969

namespace NOTTKernel.R10969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10969

namespace NOTTKernel.R10969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10969

namespace NOTTKernel.R10969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10969

namespace NOTTKernel.R10969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10969

namespace NOTTKernel.R10969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,15,15,31,127],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10969
