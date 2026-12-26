import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10656
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,63,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007670006290,[],[[45225857934530000,7,4,5],[2738707103274000000000,5,5,7],[954828413095000000000,5,7,8],[8919393450895000000,32,8,200,1849,9245,3],[8522229210000000,1,0],[8522229210000000,1,1],[8522229210000000,1,2],[8522229210000000,1,3],[8522229210000000,1,4],[8522229210000000,1,5],[8522229210000000,1,6],[8522229210000000,1,7],[8522229210000000,1,8]]⟩
def wire : List Int := ([9,7,-15034040283622,15,0,0,0,1791548696467,0,0,1,1,0,1790696473546,0,1,0,852222921,2,1,0,1790696473546,0,1,0,852222921,3,2,1,1789844250625,0,2,2,1704445842,1,1704445842,5,2,1,1789844250625,0,1,1,1704445842,7,3,1,1788992027704] ++ ([0,2,5,2556668763,3,2556668763,15,4,1,5650935607020,0,1,7,-15447774317264,31,5,1,3408891684,0,1,15,28237633576680,47,5,1,4695254971004,0,1,15,4778403180080,63,6,1,2556668763,0,2,47,28156189813446,31,5113337526,95,6,1,2556668763,0,1,31,5113337526] ++ [127,7,1,1704445842,0,2,95,5965560447,63,5965560447,191,7,1,830754722926,0,1,63,-5797386379141,255,8,1,829902500005,0,2,191,6817783368,127,-6625584433304,511,9,1,0,0,1,255,7469122500045]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,191,255,511],15,511,-15034040283622,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1791548696467,0,13649589561656,[],[0,1,2,3,5,7,15,31,47,63,95,127,191,255,511]⟩] (HAppend.hAppend [⟨1,1790696473546,0,13648737338735,[(0, 852222921)],[1,3,5,7,15,31,47,63,95,127,191,255,511]⟩] [⟨2,1790696473546,0,13648737338735,[(0, 852222921)],[2,3,7,15,31,47,63,95,127,191,255,511]⟩])) (HAppend.hAppend [⟨3,1789844250625,0,13647032892893,[(2, 1704445842),(1, 1704445842)],[3,7,15,31,47,63,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1789844250625,0,13647032892893,[(1, 1704445842)],[5,7,15,31,47,63,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1788992027704,0,13644476224130,[(5, 2556668763),(3, 2556668763)],[7,15,31,47,63,95,127,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5650935607020,0,29092250541394,[(7, -15447774317264)],[15,31,47,63,95,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,3408891684,0,854616964714,[(15, 28237633576680)],[31,63,95,127,191,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4695254971004,0,29005693440634,[(15, 4778403180080)],[47,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,2556668763,0,849503627188,[(47, 28156189813446),(31, 5113337526)],[63,127,191,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,2556668763,0,849503627188,[(31, 5113337526)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1704445842,0,843538066741,[(95, 5965560447),(63, 5965560447)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,830754722926,0,7475940283413,[(63, -5797386379141)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,829902500005,0,7469122500045,[(191, 6817783368),(127, -6625584433304)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨14,0,0,0,[(255, 7469122500045)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,95,127,191,255]⟩
def initial : Sparse.Cells := [(14, 15, 12358617308934),(13, 15, -99678220191741),(12, 6, -34112506131810),(11, 9, -5976360860403),(10, 3, -6701863047462),(9, 6, 671812143036),(8, 3, -77094894249840),(7, 3, -6717203060040),(6, 3, -91430103790080),(5, 3, -45086780838288),(4, 1, -15031483614859),(3, 2, -30062967229718),(2, 1, -15033188060701),(1, 1, -15033188060701),(0, 1, -15034040283622)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,18,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10656

namespace NOTTKernel.R10656
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10656

namespace NOTTKernel.R10656
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10656

namespace NOTTKernel.R10656
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10656

namespace NOTTKernel.R10656
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10656

namespace NOTTKernel.R10656
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10656

namespace NOTTKernel.R10656
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,63,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10656
