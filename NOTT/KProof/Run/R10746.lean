import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,63,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨810000000000,8100980005707900,[1,1,1,2,1,3,3,3,3,3,6,3,9,6,15],[[263301967493595000000,0,5,6],[2227178296471500000,2,1,2],[57114750091653000000,31],[1410546254429250000000,32,8,200,1849,9245,3],[1088895231000000000,1,0],[1088895231000000000,1,1],[1088895231000000000,1,2],[1088895231000000000,1,3],[1088895231000000000,1,4],[1088895231000000000,1,5],[1088895231000000000,1,6],[1088895231000000000,1,7],[1088895231000000000,1,8],[1,34,3,1,2570163754124385000000000],[1,34,5,1,5140327508248770000000000]]⟩
def wire : List Int := ([9,7,-4137062888696,15,0,0,0,349492909375,0,0,1,1,0,349358477865,0,1,0,134431510,2,1,0,294366421162,0,1,0,55126488213,3,2,1,294231989652,-3173041671759,2,2,268863020,1,110252976426,5,2,1,404216103058,-6346083343517,1,1,-109715250386,7,3,1,349089614845] ++ ([0,2,5,165379464639,3,-164572875579,15,4,1,348955183335,0,1,7,537726040,31,5,1,348820751825,0,1,15,672157550,63,6,1,348686320315,0,1,31,806589060,95,6,1,348686320315,0,1,31,3251448163055,127,7,1,348551888805,0,2,95,941020570,63,941020570] ++ [191,7,1,348551888805,0,1,63,941020570,255,8,1,348417457295,0,2,191,1075452080,127,1075452080,383,8,1,134431510,0,1,127,2787339658360,511,9,1,0,0,2,383,1209883590,255,3135757115655]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,191,255,383,511],15,511,-4137062888696,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,349492909375,0,2682329510824,[],[0,1,2,3,5,7,15,31,63,95,127,191,255,383,511]⟩] (HAppend.hAppend [⟨1,349358477865,0,2737187136017,[(0, 134431510)],[1,3,5,7,15,31,63,95,127,191,255,383,511]⟩] [⟨2,294366421162,0,2627203022611,[(0, 55126488213)],[2,3,7,15,31,63,95,127,191,255,383,511]⟩])) (HAppend.hAppend [⟨3,294231989652,-3173041671759,2626934159591,[(2, 268863020),(1, 110252976426)],[3,7,15,31,63,95,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,404216103058,-6346083343517,2956886499809,[(1, -109715250386)],[5,7,15,31,63,95,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,349089614845,0,2791507035170,[(5, 165379464639),(3, -164572875579)],[7,15,31,63,95,127,191,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,348955183335,0,2790969309130,[(7, 537726040)],[15,31,63,95,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,348820751825,0,2790297151580,[(15, 672157550)],[31,63,95,127,191,255,383,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,348686320315,0,2789490562520,[(31, 806589060)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,348686320315,0,2789490562520,[(31, 3251448163055)],[95,127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,348551888805,0,2788549541950,[(95, 941020570),(63, 941020570)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,348551888805,0,3136832567735,[(63, 941020570)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,348417457295,0,3135757115655,[(191, 1075452080),(127, 1075452080)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨13,134431510,0,1209883590,[(127, 2787339658360)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,0,0,0,[(383, 1209883590),(255, 3135757115655)],[511]⟩])))))).toArray,[3,5,7,15,31,63,95,127,191,255,383]⟩
def initial : Sparse.Cells := [(14, 15, 1917237142015),(13, 6, 1456201606837),(12, 9, -27768037807257),(11, 3, -12509880532654),(10, 6, -15267836343323),(9, 3, -2760778872379),(8, 3, -12512703594364),(7, 3, -12515123361544),(6, 3, -12517139834194),(5, 3, -12518753012314),(4, 1, -10592727051089),(3, 2, -14454426361741),(2, 1, -4081936400483),(1, 1, -4136928457186),(0, 1, -4137062888696)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,92,[]⟩]
def batchB001 : List Choice := [⟨5,99,[]⟩]
def batchB002 : List Choice := [⟨7,17,[]⟩,⟨15,11,[]⟩,⟨31,3,[]⟩,⟨63,2,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R10746

namespace NOTTKernel.R10746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10746

namespace NOTTKernel.R10746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10746

namespace NOTTKernel.R10746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10746

namespace NOTTKernel.R10746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10746

namespace NOTTKernel.R10746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 11, 311627464188689757497025229473221499375441802873623059056619090242857294633868675706387424672813332738997185132467767683253676476783536020474580276161514425761056174681478437266291173009890243025601850030071543259772802258014847272680798833266996755946067043095231781756806516917771112634139141609040400038547696825944474832322047791396309583765123394594856974)] 6 6882608804693817349)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(562949953421312, 6, 1203803589916027240896801305946040795471582529297845122149542482341809298253192039471165796974195911306804967020413010245077460625971636894472825330404096463490867863976784993092062919887864815630)] 2 391295),(Sparse.frame 127 [(562949953421312, 11, 311627464188689757497025229473221499375441802873623059056619090242857294633868675706387424672813332738997185132467767683253676476783536020474580276161514425761056174681478437266291173009890243025601850030071543259772802258014847272680798833266996755946067043095231781756806516917771112634139141609040400038547696825944474832322047791396309583765123394594856974)] 1 191)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 99 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 3 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10746

namespace NOTTKernel.R10746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10746

namespace NOTTKernel.R10746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10746

namespace NOTTKernel.R10746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R10746

namespace NOTTKernel.R10746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,63,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10746
