import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,7,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨5148000000000,51994800000000000,[1,1,1,2,1,3,3,3,3,3,6,9,12,12],[[256253237561641320000,7,5,6],[176813757025088040000000,1,7],[8008298053660476000000000,5,6,7],[400965887529000000000,9,0,1],[643500000000000000000,1,0],[643500000000000000000,1,1],[643500000000000000000,1,2],[643500000000000000000,1,3],[643500000000000000000,1,4],[643500000000000000000,1,5],[643500000000000000000,1,6],[1,34,0,0,40096588752900000000000],[1,34,2,1,229352487666588000000000]]⟩
def wire : List Int := ([8,7,-28884907175854,14,0,0,0,3522110664822,7788770154,0,1,1,0,3509610664822,0,1,0,12500000000,2,1,0,3509610664822,-44551765281,1,0,12500000000,3,2,1,3497110664822,0,2,2,25000000000,1,25000000000,5,2,1,3497110664822,0,1,1,25000000000,7,3,1,6277437446729] ++ ([0,2,5,-8340980345721,3,-8340980345721,15,4,1,6264937446729,0,1,7,50000000000,31,5,1,6252437446729,0,1,15,62500000000,63,6,1,25000000001,0,1,31,37364624680368,71,4,1,8131434659014,0,1,7,-7415988849140,79,5,1,8118934659014,0,2,71,62500000000,15,-9269986061425] ++ [95,6,1,8106434659014,0,2,79,75000000000,31,-11123983273710,127,7,1,1878997212286,0,2,95,43592062127096,63,-12977980485995,255,8,1,0,0,1,127,15031977698288]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,71,79,95,127,255],14,255,-28884907175854,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3522110664822,7788770154,31227641546940,[],[0,1,2,3,5,7,15,31,63,71,79,95,127,255]⟩] (HAppend.hAppend [⟨1,3509610664822,0,31215141546940,[(0, 12500000000)],[1,3,5,7,15,31,63,71,79,95,127,255]⟩] [⟨2,3509610664822,-44551765281,31215141546940,[(0, 12500000000)],[2,3,7,15,31,63,71,79,95,127,255]⟩])) (HAppend.hAppend [⟨3,3497110664822,0,31190141546940,[(2, 25000000000),(1, 25000000000)],[3,7,15,31,63,71,79,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3497110664822,0,31190141546940,[(1, 25000000000)],[5,7,15,31,63,71,79,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6277437446729,0,39531121892661,[(5, -8340980345721),(3, -8340980345721)],[7,15,31,63,71,79,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,6264937446729,0,39481121892661,[(7, 50000000000)],[15,31,63,79,95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6252437446729,0,39418621892661,[(15, 62500000000)],[31,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,25000000001,0,2053997212293,[(31, 37364624680368)],[63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨9,8131434659014,0,58761539825384,[(7, -7415988849140)],[71,79,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,8118934659014,0,58699039825384,[(71, 62500000000),(15, -9269986061425)],[79,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,8106434659014,0,58624039825384,[(79, 75000000000),(31, -11123983273710)],[95,127,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,1878997212286,0,15031977698288,[(95, 43592062127096),(63, -12977980485995)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨13,0,0,0,[(127, 15031977698288)],[255]⟩])))))).toArray,[3,5,7,15,31,63,71,79,95,127]⟩
def initial : Sparse.Cells := [(13, 12, 117644199294714),(12, 12, -62739533084742),(11, 9, -417000362247000),(10, 6, -272850749861145),(9, 3, -133813129112145),(8, 3, 866211476379),(7, 3, -111227662564725),(6, 3, -111415162564725),(5, 3, -111565162564725),(4, 1, -28847407175854),(3, 2, -57694814351708),(2, 1, -28916958941135),(1, 1, -28872407175854),(0, 1, -28877118405700)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10691

namespace NOTTKernel.R10691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10691

namespace NOTTKernel.R10691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10691

namespace NOTTKernel.R10691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10691

namespace NOTTKernel.R10691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10691

namespace NOTTKernel.R10691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10691

namespace NOTTKernel.R10691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,7,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10691
