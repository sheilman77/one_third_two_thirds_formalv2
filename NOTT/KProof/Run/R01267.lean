import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,15,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005276543782,[],[[496496877021900000,0,2,3],[100700624595600000,4,1,2],[20140124919120000,7,2,3],[1007006245956000000000,5,3,5],[50350312297800000000,25,6,20,157],[7537919690000000,1,0],[7537919690000000,1,1],[7537919690000000,1,2],[7537919690000000,1,3],[7537919690000000,1,4],[7537919690000000,1,5],[7537919690000000,1,6]]⟩
def wire : List Int := (([7,4,-8527498403327,16,0,0,0,1085592844443,0,0,1,1,1,2665738158001,0,1,0,-1580145313558,2,1,1,4522751813,0,1,0,1081070092630,3,2,1,1584668065371,0,2,2,-3160290627116,1,2162140185260,5,2,1,1084085260506,0,1,1,3163305794990,7,3,1,3015167876] ++ [0,2,5,3243210277890,3,4744958692485,9,2,1,2664984366032,0,1,1,4966476354157,11,3,1,1583914273402,0,2,9,3243210277890,3,4967230146126,13,3,1,1083331468537,0,2,9,4744958692485,5,2261375907,15,4,1,2261375907,0,3,13,4324280370520,11,6326611589980,7,3015167876,23,4]) ++ ([1,2261375907,0,1,7,3015167876,31,5,1,1507583938,0,2,23,3768959845,15,3768959845,47,5,1,1008513829894,0,1,15,-5031262269935,63,6,1,1007760037925,0,2,47,4522751814,31,-6037514723922,111,6,1,753791969,0,1,47,6046560227550,127,7,1,0,0,2] ++ [111,5276543783,63,7054320265475]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,47,63,111,127],16,127,-8527498403327,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1085592844443,0,3689327827273,[],[0,1,2,3,5,7,9,11,13,15,23,31,47,63,111,127]⟩] (HAppend.hAppend [⟨1,2665738158001,0,7430105742154,[(0, -1580145313558)],[1,3,5,7,9,11,13,15,23,31,47,63,111,127]⟩] [⟨2,4522751813,0,2608257734643,[(0, 1081070092630)],[2,3,7,11,15,23,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1584668065371,0,5768548361759,[(2, -3160290627116),(1, 2162140185260)],[3,7,11,15,23,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1084085260506,0,4266799947164,[(1, 3163305794990)],[5,7,13,15,23,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3015167876,0,1023589669274,[(5, 3243210277890),(3, 4744958692485)],[7,15,23,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2664984366032,0,10089813564403,[(1, 4966476354157)],[9,11,13,15,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1583914273402,0,7347186091378,[(9, 3243210277890),(3, 4967230146126)],[11,15,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1083331468537,0,5344854871918,[(9, 4744958692485),(5, 2261375907)],[13,15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2261375907,0,1020574501398,[(13, 4324280370520),(11, 6326611589980),(7, 3015167876)],[15,31,47,63,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2261375907,0,1020574501398,[(7, 3015167876)],[23,31,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,1507583938,0,1016805541553,[(23, 3768959845),(15, 3768959845)],[31,63,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1008513829894,0,6051836771333,[(15, -5031262269935)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1007760037925,0,7054320265475,[(47, 4522751814),(31, -6037514723922)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨14,753791969,0,5276543783,[(47, 6046560227550)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,0,0,0,[(111, 5276543783),(63, 7054320265475)],[127]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,47,63,111]⟩
def initial : Sparse.Cells := [(15, 27, 13917185704189),(14, 8, 5142387468800),(13, 19, -125299499158900),(12, 8, -43230094351600),(11, 11, -15692924858670),(10, 3, -12754387224845),(9, 8, -2979996192120),(8, 2, -7338285216231),(7, 3, -10515719262024),(6, 1, -5141167362728),(5, 3, -12763432728473),(4, 1, -6944337921895),(3, 2, -18552222469438),(2, 1, -7446428310697),(1, 1, -10107643716885),(0, 1, -8527498403327)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,35,[]⟩]
def batchB001 : List Choice := [⟨2,72,[]⟩]
def batchB002 : List Choice := [⟨3,36,[]⟩,⟨5,50,[]⟩]
def batchB004 : List Choice := [⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R01267

namespace NOTTKernel.R01267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01267

namespace NOTTKernel.R01267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01267

namespace NOTTKernel.R01267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01267

namespace NOTTKernel.R01267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01267

namespace NOTTKernel.R01267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01267

namespace NOTTKernel.R01267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01267

namespace NOTTKernel.R01267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01267

namespace NOTTKernel.R01267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R01267

namespace NOTTKernel.R01267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,15,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01267
