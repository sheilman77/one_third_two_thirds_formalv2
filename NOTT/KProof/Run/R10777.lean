import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,127,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10067851297792,[],[[50000000000000000,8,7,8],[25000000000000000000,32,8,200,1849,9245,3],[75390330880000000,1,0],[75390330880000000,1,1],[75390330880000000,1,2],[75390330880000000,1,3],[75390330880000000,1,4],[75390330880000000,1,5],[75390330880000000,1,6],[75390330880000000,1,7],[75390330880000000,1,8]]⟩
def wire : List Int := ([9,7,-35858034264025,16,0,0,0,5067851297792,0,0,1,1,0,5060312264704,0,1,0,7539033088,2,1,0,5060312264704,0,1,0,7539033088,3,2,1,5052773231616,0,2,2,15078066176,1,15078066176,5,2,1,5052773231616,0,1,1,15078066176,7,3,1,5045234198528] ++ ([0,2,5,22617099264,3,22617099264,15,4,1,5037695165440,0,1,7,30156132352,31,5,1,5030156132352,0,1,15,37695165440,63,6,1,5022617099264,0,1,31,45234198528,127,7,1,5015078066176,0,1,63,52773231616,255,8,1,7539033088,0,1,127,40060312264704,271,5] ++ [1,5030156132352,0,1,15,37695165440,287,6,1,5022617099264,0,2,271,45234198528,31,45234198528,319,7,1,5015078066176,0,2,287,52773231616,63,52773231616,383,8,1,5007539033088,0,2,319,60312264704,127,60312264704,511,9,1,0,0,2,383,45067851297792,255,67851297792]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,255,271,287,319,383,511],16,511,-35858034264025,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5067851297792,0,40339256488960,[],[0,1,2,3,5,7,15,31,63,127,255,271,287,319,383,511]⟩] (HAppend.hAppend [⟨1,5060312264704,0,40331717455872,[(0, 7539033088)],[1,3,5,7,15,31,63,127,255,271,287,319,383,511]⟩] [⟨2,5060312264704,0,40331717455872,[(0, 7539033088)],[2,3,7,15,31,63,127,255,271,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5052773231616,0,40316639389696,[(2, 15078066176),(1, 15078066176)],[3,7,15,31,63,127,255,271,287,319,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5052773231616,0,40316639389696,[(1, 15078066176)],[5,7,15,31,63,127,255,271,287,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5045234198528,0,40294022290432,[(5, 22617099264),(3, 22617099264)],[7,15,31,63,127,255,271,287,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5037695165440,0,40263866158080,[(7, 30156132352)],[15,31,63,127,255,271,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5030156132352,0,40226170992640,[(15, 37695165440)],[31,63,127,255,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,5022617099264,0,40180936794112,[(31, 45234198528)],[63,127,255,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨9,5015078066176,0,40128163562496,[(63, 52773231616)],[127,255,383,511]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,7539033088,0,67851297792,[(127, 40060312264704)],[255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,5030156132352,0,45226170992640,[(15, 37695165440)],[271,287,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,5022617099264,0,45180936794112,[(271, 45234198528),(31, 45234198528)],[287,319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,5015078066176,0,45128163562496,[(287, 52773231616),(63, 52773231616)],[319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,5007539033088,0,45067851297792,[(319, 60312264704),(127, 60312264704)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,0,0,[(383, 45067851297792),(255, 67851297792)],[511]⟩])))))).toArray,[3,5,7,15,31,63,127,255,271,287,319,383]⟩
def initial : Sparse.Cells := [(15, 15, 127218333374025),(14, 12, -427039548874284),(13, 9, -320822472038049),(12, 6, -214198287415062),(11, 3, -107234846303115),(10, 3, 13240112781429),(9, 3, -106940824012683),(8, 3, -107099143707531),(7, 3, -107234846303115),(6, 3, -107347931799435),(5, 3, -107438400196491),(4, 1, -35835417164761),(3, 2, -71670834329522),(2, 1, -35850495230937),(1, 1, -35850495230937),(0, 1, -35858034264025)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10777

namespace NOTTKernel.R10777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10777

namespace NOTTKernel.R10777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10777

namespace NOTTKernel.R10777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10777

namespace NOTTKernel.R10777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10777

namespace NOTTKernel.R10777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10777

namespace NOTTKernel.R10777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,127,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10777
