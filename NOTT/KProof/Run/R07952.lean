import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,63,255],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019690453638,[],[[50000000000000000,7,4,5],[250000000000000000000,26,8,20,177],[21878281820000000,1,0],[21878281820000000,1,1],[21878281820000000,1,2],[21878281820000000,1,3],[21878281820000000,1,4],[21878281820000000,1,5],[21878281820000000,1,6],[21878281820000000,1,7],[21878281820000000,1,8]]⟩
def wire : List Int := ([9,1,-42709481295158,15,0,0,0,5019690453638,0,0,1,1,1,5017502625456,0,1,0,2187828182,2,1,1,5017502625456,0,1,0,2187828182,3,2,1,5015314797274,0,2,2,4375656364,1,4375656364,5,2,1,5015314797274,0,1,1,4375656364,7,3,1,5013126969092] ++ ([0,2,5,6563484546,3,6563484546,15,4,1,6253689140910,0,1,7,-4962248687272,31,5,1,8751312728,0,1,15,31224689140910,47,5,1,11251501312728,0,1,15,-24989060859090,63,6,1,5006563484546,0,2,47,37469626969092,31,-29986873030908,95,6,1,6563484546,0,1,31,13126969092] ++ [127,7,1,5004375656364,0,2,95,-34984685202726,63,15314797274,191,7,1,5004375656364,0,1,63,15314797274,255,8,1,5002187828182,0,2,191,17502625456,127,17502625456,511,9,1,0,0,1,255,45019690453638]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,191,255,511],15,511,-42709481295158,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5019690453638,0,36341202268190,[],[0,1,2,3,5,7,15,31,47,63,95,127,191,255,511]⟩] (HAppend.hAppend [⟨1,5017502625456,0,36339014440008,[(0, 2187828182)],[1,3,5,7,15,31,47,63,95,127,191,255,511]⟩] [⟨2,5017502625456,0,36339014440008,[(0, 2187828182)],[2,3,7,15,31,47,63,95,127,191,255,511]⟩])) (HAppend.hAppend [⟨3,5015314797274,0,36334638783644,[(2, 4375656364),(1, 4375656364)],[3,7,15,31,47,63,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5015314797274,0,36334638783644,[(1, 4375656364)],[5,7,15,31,47,63,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5013126969092,0,36328075299098,[(5, 6563484546),(3, 6563484546)],[7,15,31,47,63,95,127,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,6253689140910,0,41290323986370,[(7, -4962248687272)],[15,31,47,63,95,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,8751312728,0,10065634845460,[(15, 31224689140910)],[31,63,95,127,191,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,11251501312728,0,82522134845460,[(15, -24989060859090)],[47,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,5006563484546,0,45052507876368,[(47, 37469626969092),(31, -29986873030908)],[63,127,191,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,6563484546,0,10052507876368,[(31, 13126969092)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5004375656364,0,45037193079094,[(95, -34984685202726),(63, 15314797274)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,5004375656364,0,45037193079094,[(63, 15314797274)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,5002187828182,0,45019690453638,[(191, 17502625456),(127, 17502625456)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨14,0,0,0,[(255, 45019690453638)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,191,255]⟩
def initial : Sparse.Cells := [(14, 15, 31932314595480),(13, 15, -643363042209090),(12, 6, -244704582636372),(11, 9, -398920998954558),(10, 3, -49262360710008),(9, 6, -244796471420016),(8, 3, -217942991617284),(7, 3, -49301741617284),(6, 3, -142975809040014),(5, 3, -128089062978198),(4, 1, -42702917810612),(3, 2, -85405835621224),(2, 1, -42707293466976),(1, 1, -42707293466976),(0, 1, -42709481295158)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,9,[]⟩,⟨2,8,[]⟩,⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,8,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07952

namespace NOTTKernel.R07952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07952

namespace NOTTKernel.R07952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07952

namespace NOTTKernel.R07952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07952

namespace NOTTKernel.R07952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07952

namespace NOTTKernel.R07952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07952

namespace NOTTKernel.R07952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,63,255],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07952
