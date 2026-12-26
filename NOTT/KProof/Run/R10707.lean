import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10707
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,63,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046340908182,[],[[50000000000000000,8,5,6],[2000000000000000000000,5,6,8],[15000000000000000000,32,8,200,1849,9245,3],[51489897980000000,1,0],[51489897980000000,1,1],[51489897980000000,1,2],[51489897980000000,1,3],[51489897980000000,1,4],[51489897980000000,1,5],[51489897980000000,1,6],[51489897980000000,1,7],[51489897980000000,1,8]]⟩
def wire : List Int := ([9,7,-22214728186084,15,0,0,0,3046340908182,0,0,1,1,0,3041191918384,0,1,0,5148989798,2,1,0,3041191918384,0,1,0,5148989798,3,2,1,3036042928586,0,2,2,10297979596,1,10297979596,5,2,1,3036042928586,0,1,1,10297979596,7,3,1,3030893938788] ++ ([0,2,5,15446969394,3,15446969394,15,4,1,5025744948990,0,1,7,-7979404040808,31,5,1,5020595959192,0,1,15,25744948990,63,6,1,15446969394,0,1,31,30030893938788,79,5,1,6020595959192,0,1,15,-4974255051010,95,6,1,6015446969394,0,2,79,30893938788,31,-5969106061212] ++ [127,7,1,1010297979596,0,2,95,35036042928586,63,-6963957071414,191,7,1,10297979596,0,1,63,36042928586,255,8,1,1005148989798,0,2,191,-7958808081616,127,41191918384,511,9,1,0,0,1,255,9046340908182]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,191,255,511],15,511,-22214728186084,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3046340908182,0,23231704540910,[],[0,1,2,3,5,7,15,31,63,79,95,127,191,255,511]⟩] (HAppend.hAppend [⟨1,3041191918384,0,23226555551112,[(0, 5148989798)],[1,3,5,7,15,31,63,79,95,127,191,255,511]⟩] [⟨2,3041191918384,0,23226555551112,[(0, 5148989798)],[2,3,7,15,31,63,79,95,127,191,255,511]⟩])) (HAppend.hAppend [⟨3,3036042928586,0,23216257571516,[(2, 10297979596),(1, 10297979596)],[3,7,15,31,63,79,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3036042928586,0,23216257571516,[(1, 10297979596)],[5,7,15,31,63,79,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3030893938788,0,23200810602122,[(5, 15446969394),(3, 15446969394)],[7,15,31,63,79,95,127,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5025744948990,0,31180214642930,[(7, -7979404040808)],[15,31,63,79,95,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5020595959192,0,31154469693940,[(15, 25744948990)],[31,63,95,127,191,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,15446969394,0,1123575755152,[(31, 30030893938788)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,6020595959192,0,44154469693940,[(15, -4974255051010)],[79,95,127,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,6015446969394,0,44123575755152,[(79, 30893938788),(31, -5969106061212)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1010297979596,0,9087532826566,[(95, 35036042928586),(63, -6963957071414)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,10297979596,0,1087532826566,[(63, 36042928586)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,1005148989798,0,9046340908182,[(191, -7958808081616),(127, 41191918384)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨14,0,0,0,[(255, 9046340908182)],[511]⟩])))))).toArray,[3,5,7,15,31,63,79,95,127,191,255]⟩
def initial : Sparse.Cells := [(14, 12, 60203716257912),(13, 12, -48352374640272),(12, 3, -211669415220),(11, 9, -24635008245660),(10, 6, -213639596401956),(9, 3, -105412480017342),(8, 3, -319798200978),(7, 3, -90412480017342),(6, 3, -90489714864312),(5, 3, -66551502741888),(4, 1, -22199281216690),(3, 2, -44398562433380),(2, 1, -22209579196286),(1, 1, -22209579196286),(0, 1, -22214728186084)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10707

namespace NOTTKernel.R10707
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10707

namespace NOTTKernel.R10707
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10707

namespace NOTTKernel.R10707
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10707

namespace NOTTKernel.R10707
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10707

namespace NOTTKernel.R10707
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10707

namespace NOTTKernel.R10707
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,63,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10707
