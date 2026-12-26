import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,63,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨162000000000,1620133517081916,[1,1,1,2,1,3,3,3,3,3,6,3,9,9],[[621483375959100000,2,1,2],[16987212276215400000,31],[393606138107160000000,32,8,200,1849,9245,3],[148352313240000000,1,0],[148352313240000000,1,1],[148352313240000000,1,2],[148352313240000000,1,3],[148352313240000000,1,4],[148352313240000000,1,5],[148352313240000000,1,6],[148352313240000000,1,7],[148352313240000000,1,8],[1,34,3,1,764424552429693000000000],[1,34,5,1,1528849104859386000000000]]⟩
def wire : List Int := ([9,7,-4240442558996,14,0,0,0,486757683354,0,0,1,1,0,486666107852,0,1,0,91575502,2,1,0,409939765141,0,1,0,76817918213,3,2,1,409848189639,-4718670076727,2,2,183151004,1,153635836426,5,2,1,563300875061,-9437340153453,1,1,-153269534418,7,3,1,486482956848] ++ ([0,2,5,230453754639,3,-229904301627,15,4,1,486391381346,0,1,7,366302008,31,5,1,486299805844,0,1,15,457877510,63,6,1,486208230342,0,1,31,549453012,95,6,1,486208230342,0,1,31,549453012,127,7,1,486116654840,0,2,95,641028514,63,641028514] ++ [191,7,1,486116654840,0,1,63,641028514,255,8,1,486025079338,0,2,191,732604016,127,732604016,511,9,1,0,0,1,255,4374225714042]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,191,255,511],14,511,-4240442558996,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,486757683354,0,4224069746692,[],[0,1,2,3,5,7,15,31,63,95,127,191,255,511]⟩] (HAppend.hAppend [⟨1,486666107852,0,4300704513901,[(0, 91575502)],[1,3,5,7,15,31,63,95,127,191,255,511]⟩] [⟨2,409939765141,0,4147251828479,[(0, 76817918213)],[2,3,7,15,31,63,95,127,191,255,511]⟩])) (HAppend.hAppend [⟨3,409848189639,-4718670076727,4147068677475,[(2, 183151004),(1, 153635836426)],[3,7,15,31,63,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,563300875061,-9437340153453,4607426733741,[(1, -153269534418)],[5,7,15,31,63,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,486482956848,0,4376972979102,[(5, 230453754639),(3, -229904301627)],[7,15,31,63,95,127,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,486391381346,0,4376606677094,[(7, 366302008)],[15,31,63,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,486299805844,0,4376148799584,[(15, 457877510)],[31,63,95,127,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,486208230342,0,4375599346572,[(31, 549453012)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨9,486208230342,0,4375599346572,[(31, 549453012)],[95,127,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,486116654840,0,4374958318058,[(95, 641028514),(63, 641028514)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨11,486116654840,0,4374958318058,[(63, 641028514)],[191,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨12,486025079338,0,4374225714042,[(191, 732604016),(127, 732604016)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨13,0,0,0,[(255, 4374225714042)],[511]⟩])))))).toArray,[3,5,7,15,31,63,95,127,191,255]⟩
def initial : Sparse.Cells := [(13, 9, 773360801796),(12, 9, -38594670624582),(11, 3, -12867088020242),(10, 6, -25734176040484),(9, 3, -12869011105784),(8, 3, -12869011105784),(7, 3, -12870659464820),(6, 3, -12872033097350),(5, 3, -12873132003374),(4, 1, -13830960671365),(3, 2, -17687496790301),(2, 1, -4163624640783),(1, 1, -4240350983494),(0, 1, -4240442558996)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,22,[]⟩,⟨5,34,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10748

namespace NOTTKernel.R10748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10748

namespace NOTTKernel.R10748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10748

namespace NOTTKernel.R10748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10748

namespace NOTTKernel.R10748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10748

namespace NOTTKernel.R10748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10748

namespace NOTTKernel.R10748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,63,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10748
