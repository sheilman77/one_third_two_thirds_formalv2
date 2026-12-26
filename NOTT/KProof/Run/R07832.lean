import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07832
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10075677969592,[],[[50000000000000000,7,6,7],[250000000000000000000,25,7,20,173],[94597461990000000,1,0],[94597461990000000,1,1],[94597461990000000,1,2],[94597461990000000,1,3],[94597461990000000,1,4],[94597461990000000,1,5],[94597461990000000,1,6],[94597461990000000,1,7]]⟩
def wire : List Int := (([8,1,-38903222911885,20,0,0,0,5075677969592,0,0,1,1,1,5066218223393,0,1,0,9459746199,2,1,1,5066218223393,0,1,0,9459746199,3,2,1,6299508477194,0,2,2,-2466580507602,1,-2466580507602,5,2,1,5056758477194,0,1,1,18919492398,7,3,1,6290048730995] ++ [0,2,5,-3699870761403,3,28379238597,15,4,1,6280588984796,0,1,7,37838984796,23,4,1,6280588984796,0,1,7,37838984796,31,5,1,6271129238597,0,2,23,47298730995,15,47298730995,47,5,1,6271129238597,0,1,15,47298730995,63,6,1,6261669492398,0,2,47,56758477194]) ++ ([31,56758477194,127,7,1,9459746199,0,1,63,43765468223393,131,3,1,6290048730995,0,1,3,28379238597,135,4,1,6280588984796,0,2,131,37838984796,7,37838984796,143,5,1,6271129238597,0,2,135,47298730995,15,47298730995,151,5,1,6271129238597,0,2,135,47298730995,23,47298730995] ++ [159,6,1,6261669492398,0,3,151,56758477194,143,56758477194,31,56758477194,175,6,1,6261669492398,0,2,143,56758477194,47,56758477194,191,7,1,6252209746199,0,3,175,66218223393,159,66218223393,63,66218223393,255,8,1,0,0,2,191,50017677969592,127,75677969592]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,131,135,143,151,159,175,191,255],20,255,-38903222911885,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5075677969592,0,40311550863164,[],[0,1,2,3,5,7,15,23,31,47,63,127,131,135,143,151,159,175,191,255]⟩] [⟨1,5066218223393,0,40302091116965,[(0, 9459746199)],[1,3,5,7,15,23,31,47,63,127,131,135,143,151,159,175,191,255]⟩]) (HAppend.hAppend [⟨2,5066218223393,0,41544841116965,[(0, 9459746199)],[2,3,7,15,23,31,47,63,127,131,135,143,151,159,175,191,255]⟩] [⟨3,6299508477194,0,44011421624567,[(2, -2466580507602),(1, -2466580507602)],[3,7,15,23,31,47,63,127,131,135,143,151,159,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5056758477194,0,40283171624567,[(1, 18919492398)],[5,7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6290048730995,0,43983042385970,[(5, -3699870761403),(3, 28379238597)],[7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6280588984796,0,43945203401174,[(7, 37838984796)],[15,31,47,63,127,143,159,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,6280588984796,0,43945203401174,[(7, 37838984796)],[23,31,63,127,151,159,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,6271129238597,0,43897904670179,[(23, 47298730995),(15, 47298730995)],[31,63,127,159,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,6271129238597,0,43897904670179,[(15, 47298730995)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6261669492398,0,43841146192985,[(47, 56758477194),(31, 56758477194)],[63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,9459746199,0,75677969592,[(63, 43765468223393)],[127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,6290048730995,0,50225792385970,[(3, 28379238597)],[131,135,143,151,159,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,6280588984796,0,50187953401174,[(131, 37838984796),(7, 37838984796)],[135,143,151,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,6271129238597,0,50140654670179,[(135, 47298730995),(15, 47298730995)],[143,159,175,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6271129238597,0,50140654670179,[(135, 47298730995),(23, 47298730995)],[151,159,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,6261669492398,0,50083896192985,[(151, 56758477194),(143, 56758477194),(31, 56758477194)],[159,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,6261669492398,0,50083896192985,[(143, 56758477194),(47, 56758477194)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,6252209746199,0,50017677969592,[(175, 66218223393),(159, 66218223393),(63, 66218223393)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(191, 50017677969592),(127, 75677969592)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,131,135,143,151,159,175,191]⟩
def initial : Sparse.Cells := [(19, 51, 378759225515229),(18, 42, -1742114700769146),(17, 11, -456819000658766),(16, 22, -913638001317532),(15, 8, -332460113751200),(14, 8, -332460113751200),(13, 5, -207713377249475),(12, 2, -82663928869382),(11, 9, 19450349835183),(10, 9, -374438864175354),(9, 3, -124983230156700),(8, 6, -249966460313400),(7, 3, -125125126349685),(6, 3, -125125126349685),(5, 3, -125238643304073),(4, 1, -38874843673288),(3, 2, -82720687346576),(2, 1, -38893763165686),(1, 1, -38893763165686),(0, 1, -38903222911885)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07832

namespace NOTTKernel.R07832
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07832

namespace NOTTKernel.R07832
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07832

namespace NOTTKernel.R07832
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07832

namespace NOTTKernel.R07832
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07832

namespace NOTTKernel.R07832
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07832

namespace NOTTKernel.R07832
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07832
