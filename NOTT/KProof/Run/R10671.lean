import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10671
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,127,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10078240908178,[],[[50000000000000000,8,7,8],[25000000000000000000,32,8,200,1849,9245,3],[86934342420000000,1,0],[86934342420000000,1,1],[86934342420000000,1,2],[86934342420000000,1,3],[86934342420000000,1,4],[86934342420000000,1,5],[86934342420000000,1,6],[86934342420000000,1,7],[86934342420000000,1,8]]⟩
def wire : List Int := (([9,7,-35924112186091,20,0,0,0,5078240908178,0,0,1,1,0,5069547473936,0,1,0,8693434242,2,1,0,5069547473936,0,1,0,8693434242,3,2,1,5060854039694,0,2,2,17386868484,1,17386868484,5,2,1,5060854039694,0,1,1,17386868484,7,3,1,5052160605452] ++ [0,2,5,26080302726,3,26080302726,15,4,1,5043467171210,0,1,7,34773736968,31,5,1,5034773736968,0,1,15,43467171210,47,5,1,5034773736968,0,1,15,43467171210,63,6,1,5026080302726,0,2,47,52160605452,31,52160605452,95,6,1,5026080302726,0,1,31,52160605452]) ++ ([127,7,1,5017386868484,0,2,95,60854039694,63,60854039694,255,8,1,8693434242,0,1,127,40069547473936,271,5,1,5034773736968,0,1,15,43467171210,287,6,1,5026080302726,0,2,271,52160605452,31,52160605452,303,6,1,5026080302726,0,2,271,52160605452,47,52160605452,319,7] ++ [1,5017386868484,0,3,303,60854039694,287,60854039694,63,60854039694,351,7,1,5017386868484,0,2,287,60854039694,95,60854039694,383,8,1,5008693434242,0,3,351,69547473936,319,69547473936,127,69547473936,511,9,1,0,0,2,383,45078240908178,255,78240908178]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,255,271,287,303,319,351,383,511],20,511,-35924112186091,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5078240908178,0,40391204540890,[],[0,1,2,3,5,7,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] [⟨1,5069547473936,0,40382511106648,[(0, 8693434242)],[1,3,5,7,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩]) (HAppend.hAppend [⟨2,5069547473936,0,40382511106648,[(0, 8693434242)],[2,3,7,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] [⟨3,5060854039694,0,40365124238164,[(2, 17386868484),(1, 17386868484)],[3,7,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5060854039694,0,40365124238164,[(1, 17386868484)],[5,7,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5052160605452,0,40339043935438,[(5, 26080302726),(3, 26080302726)],[7,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5043467171210,0,40304270198470,[(7, 34773736968)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5034773736968,0,40260803027260,[(15, 43467171210)],[31,63,95,127,255,287,319,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,5034773736968,0,40260803027260,[(15, 43467171210)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,5026080302726,0,40208642421808,[(47, 52160605452),(31, 52160605452)],[63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,5026080302726,0,40208642421808,[(31, 52160605452)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,5017386868484,0,40147788382114,[(95, 60854039694),(63, 60854039694)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,8693434242,0,78240908178,[(127, 40069547473936)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,5034773736968,0,45260803027260,[(15, 43467171210)],[271,287,303,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,5026080302726,0,45208642421808,[(271, 52160605452),(31, 52160605452)],[287,319,351,383,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5026080302726,0,45208642421808,[(271, 52160605452),(47, 52160605452)],[303,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,5017386868484,0,45147788382114,[(303, 60854039694),(287, 60854039694),(63, 60854039694)],[319,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5017386868484,0,45147788382114,[(287, 60854039694),(95, 60854039694)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,5008693434242,0,45078240908178,[(351, 69547473936),(319, 69547473936),(127, 69547473936)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨19,0,0,0,[(383, 45078240908178),(255, 78240908178)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,255,271,287,303,319,351,383]⟩
def initial : Sparse.Cells := [(19, 45, 381019155965955),(18, 36, -1282001347921644),(17, 9, -321126264245835),(16, 18, -642252528491670),(15, 6, -214449300402054),(14, 6, -214449300402054),(13, 3, -107381132017383),(12, 9, 39499663019589),(11, 9, -321126264245835),(10, 3, -107224650201027),(9, 6, -214449300402054),(8, 3, -107381132017383),(7, 3, -107381132017383),(6, 3, -107511533531013),(5, 3, -107615854741917),(4, 1, -35898031883365),(3, 2, -71796063766730),(2, 1, -35915418751849),(1, 1, -35915418751849),(0, 1, -35924112186091)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10671

namespace NOTTKernel.R10671
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10671

namespace NOTTKernel.R10671
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10671

namespace NOTTKernel.R10671
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10671

namespace NOTTKernel.R10671
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10671

namespace NOTTKernel.R10671
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10671

namespace NOTTKernel.R10671
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,127,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10671
