import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07861
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,127,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046577120301,[],[[50000000000000000,7,7,8],[250000000000000000000,26,8,20,177],[51752355890000000,1,0],[51752355890000000,1,1],[51752355890000000,1,2],[51752355890000000,1,3],[51752355890000000,1,4],[51752355890000000,1,5],[51752355890000000,1,6],[51752355890000000,1,7],[51752355890000000,1,8]]⟩
def wire : List Int := ([9,1,-41838980495161,16,0,0,0,5046577120301,0,0,1,1,1,5041401884712,0,1,0,5175235589,2,1,1,5041401884712,0,1,0,5175235589,3,2,1,5036226649123,0,2,2,10350471178,1,10350471178,5,2,1,5036226649123,0,1,1,10350471178,7,3,1,5031051413534] ++ ([0,2,5,15525706767,3,15525706767,15,4,1,5025876177945,0,1,7,20700942356,23,4,1,5025876177945,0,1,7,20700942356,31,5,1,5020700942356,0,2,23,25876177945,15,25876177945,47,5,1,5020700942356,0,1,15,25876177945,63,6,1,6258275706767,0,2,47,-7425448586466] ++ [31,-7425448586466,127,7,1,6253100471178,0,1,63,36226649123,255,8,1,5175235589,0,1,127,49983401884712,319,7,1,6253100471178,0,1,63,36226649123,383,8,1,6247925235589,0,2,319,41401884712,127,41401884712,511,9,1,0,0,2,383,56231327120301,255,46577120301]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,255,319,383,511],16,511,-41838980495161,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5046577120301,0,42718385601505,[],[0,1,2,3,5,7,15,23,31,47,63,127,255,319,383,511]⟩] (HAppend.hAppend [⟨1,5041401884712,0,42713210365916,[(0, 5175235589)],[1,3,5,7,15,23,31,47,63,127,255,319,383,511]⟩] [⟨2,5041401884712,0,42713210365916,[(0, 5175235589)],[2,3,7,15,23,31,47,63,127,255,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5036226649123,0,42702859894738,[(2, 10350471178),(1, 10350471178)],[3,7,15,23,31,47,63,127,255,319,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5036226649123,0,42702859894738,[(1, 10350471178)],[5,7,15,23,31,47,63,127,255,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5031051413534,0,42687334187971,[(5, 15525706767),(3, 15525706767)],[7,15,23,31,47,63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5025876177945,0,42666633245615,[(7, 20700942356)],[15,31,47,63,127,255,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5025876177945,0,42666633245615,[(7, 20700942356)],[23,31,63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5020700942356,0,42640757067670,[(23, 25876177945),(15, 25876177945)],[31,63,127,255,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,5020700942356,0,42640757067670,[(15, 25876177945)],[47,63,127,255,319,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6258275706767,0,50066205654136,[(47, -7425448586466),(31, -7425448586466)],[63,127,255,319,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,6253100471178,0,50029979005013,[(63, 36226649123)],[127,255,383,511]⟩] (List.replicate 127 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,5175235589,0,46577120301,[(127, 49983401884712)],[255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,6253100471178,0,56272729005013,[(63, 36226649123)],[319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,6247925235589,0,56231327120301,[(319, 41401884712),(127, 41401884712)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,0,0,[(383, 56231327120301),(255, 46577120301)],[511]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,255,319,383]⟩
def initial : Sparse.Cells := [(15, 27, 136113437871288),(14, 18, -883965096251226),(13, 9, -442355165088021),(12, 9, 7495451874387),(11, 9, -442355165088021),(10, 9, -442681204930128),(9, 3, -125284055883978),(8, 6, -250568111767956),(7, 3, -125361684417813),(6, 3, -125361684417813),(5, 3, -125423787244881),(4, 1, -41823454788394),(3, 2, -83646909576788),(2, 1, -41833805259572),(1, 1, -41833805259572),(0, 1, -41838980495161)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07861

namespace NOTTKernel.R07861
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07861

namespace NOTTKernel.R07861
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07861

namespace NOTTKernel.R07861
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07861

namespace NOTTKernel.R07861
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07861

namespace NOTTKernel.R07861
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07861

namespace NOTTKernel.R07861
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,127,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07861
