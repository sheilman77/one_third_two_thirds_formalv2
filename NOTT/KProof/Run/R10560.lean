import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,7,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3240000000000,32405198810299200,[1,1,1,2,1,3,3,3,3,6,3,6,9,9,24,6,30],[[598146072026940000000,0,4,5],[814870933781436000000,0,5,6],[546727839415416000000,0,6,7],[8901679889628000000,2,1,2],[5488992122590800000000,1,7],[2356152993972000000,31],[263649218212008000000000,29,7],[6498512874000000000,1,0],[6498512874000000000,1,1],[6498512874000000000,1,2],[6498512874000000000,1,3],[6498512874000000000,1,4],[6498512874000000000,1,5],[6498512874000000000,1,6],[1,34,3,1,106026884728740000000000],[1,34,5,1,212053769457480000000000],[1,33,7,1,790947654636024000000000],[1,34,7,1,3691089054968112000000000],[1,33,15,1,790947654636024000000000],[1,34,15,0,263649218212008000000000],[1,33,31,1,790947654636024000000000],[1,34,31,0,263649218212008000000000],[1,33,47,1,790947654636024000000000],[1,34,47,0,263649218212008000000000],[1,33,63,1,1581895309272048000000000],[1,34,63,0,263649218212008000000000],[1,33,71,1,790947654636024000000000],[1,34,71,0,263649218212008000000000],[1,33,79,1,1581895309272048000000000],[1,34,79,0,263649218212008000000000],[1,33,95,1,2372842963908072000000000],[1,34,95,0,263649218212008000000000],[1,33,111,1,2372842963908072000000000],[1,34,111,0,263649218212008000000000],[1,33,127,1,6327581237088192000000000],[1,34,127,0,263649218212008000000000],[1,33,191,1,1581895309272048000000000],[1,34,191,0,263649218212008000000000],[1,33,255,1,7909476546360240000000000],[1,34,255,0,263649218212008000000000]]⟩
def wire : List Int := (([8,7,-3573698470449,17,0,0,0,170817336812,0,0,1,1,0,170616765427,0,1,0,200571385,2,1,0,115668124133,0,1,0,55149212679,3,2,1,115467552748,-32724347139,2,2,401142770,1,110298425358,5,2,1,225364835336,-65448694277,1,1,-109496139818,7,3,1,170215622657] ++ [-1139225016966,2,5,165447638037,3,-164244209727,15,4,1,170015051272,81373215497,1,7,802285540,31,5,1,169814479887,81373215497,1,15,1002856925,47,5,1,169814479887,81373215497,1,15,1847132708860,63,6,1,169613908502,81373215497,2,47,1203428310,31,1203428310,71,4,1,170015051272,81373215497,1,7,2515836031779]) ++ ([79,5,1,169814479887,81373215497,2,71,1002856925,15,2516036603164,95,6,1,169613908502,81373215497,2,79,1203428310,31,2516237174549,111,6,1,169613908502,81373215497,2,79,1847333280245,47,1203428310,127,7,1,169413337117,81373215497,3,111,1403999695,95,1403999695,63,1403999695,191,7,1,200571385,81373215497,1] ++ [63,2873324962953,255,8,1,0,81373215497,2,191,1604571080,127,1355306696936]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,191,255],17,255,-3573698470449,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,170817336812,0,1251025413128,[],[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,191,255]⟩] (HAppend.hAppend [⟨1,170616765427,0,1305773483037,[(0, 200571385)],[1,3,5,7,15,31,47,63,71,79,95,111,127,191,255]⟩] [⟨2,115668124133,0,1195876200449,[(0, 55149212679)],[2,3,7,15,31,47,63,71,79,95,111,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,115467552748,-32724347139,1195475057679,[(2, 401142770),(1, 110298425358)],[3,7,15,31,47,63,71,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,225364835336,-65448694277,1525166905443,[(1, -109496139818)],[5,7,15,31,47,63,71,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,170215622657,-1139225016966,1359719267406,[(5, 165447638037),(3, -164244209727)],[7,15,31,47,63,71,79,95,111,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,170015051272,81373215497,1358916981866,[(7, 802285540)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,169814479887,81373215497,1357914124941,[(15, 1002856925)],[31,63,95,127,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,169814479887,81373215497,1357914124941,[(15, 1847132708860)],[47,63,111,127,191,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,169613908502,81373215497,1356710696631,[(47, 1203428310),(31, 1203428310)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,170015051272,81373215497,1358916981866,[(7, 2515836031779)],[71,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,169814479887,81373215497,1357914124941,[(71, 1002856925),(15, 2516036603164)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,169613908502,81373215497,1356710696631,[(79, 1203428310),(31, 2516237174549)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,169613908502,81373215497,1356710696631,[(79, 1847333280245),(47, 1203428310)],[111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,169413337117,81373215497,1355306696936,[(111, 1403999695),(95, 1403999695),(63, 1403999695)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,200571385,81373215497,1604571080,[(63, 2873324962953)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,81373215497,0,[(191, 1604571080),(127, 1355306696936)],[255]⟩])))))).toArray,[3,5,7,15,31,47,63,71,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(16, 30, 9485717394062),(15, 6, 1629865233145),(14, 24, -24681135992027),(13, 9, -17340005718),(12, 9, -9087407434416),(11, 6, -6065492192804),(10, 3, -3035754667177),(9, 6, -15610084544573),(8, 3, -5039457779314),(7, 3, -10577847335119),(6, 3, -10580855905894),(5, 3, -14245057459903),(4, 1, -3748442733159),(3, 2, -7046796282984),(2, 1, -3518549257770),(1, 1, -3573497899064),(0, 1, -3573698470449)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [91]
def hB000P00000_2 : List Nat := [97,100]
def batchB000 : List Choice := [⟨3,103,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,78,[67,71,74]⟩]
def batchB002 : List Choice := [⟨7,55,[42,48,51]⟩,⟨15,14,[]⟩,⟨31,7,[4]⟩,⟨47,2,[]⟩,⟨63,3,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R10560

namespace NOTTKernel.R10560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10560

namespace NOTTKernel.R10560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10560

namespace NOTTKernel.R10560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10560

namespace NOTTKernel.R10560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 13, 87818254423224168321150618216302642824033300706960067769284807104487239967092752069992871489500680940978842760502295955440486133934394777309288356270440982169327727138355141201376642884779144793104804870564840776032341705346618630769988519904326191815949830346676725163130837851977655756807260016136394326072934967545782408185325338240809810823394651778563828741416457056728055602636972776411957466664687007987941566548049936)] 6 2270641311289718787)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 6, 21286572868675615705870005241894692756694745418709083036519767755475391935173103050199628547692150446569422799675358261884281556000985101032876824799782352232270549985639121741648795209941983845896208)] 1 63),(Sparse.frame 127 [(562949953421312, 13, 87818254423224168321150618216302642824033300706960067769284807104487239967092752069992871489500680940978842760502295955440486133934394777309288356270440982169327727138355141201376642884779144793104804870564840776032341705346618630769988519904326191815949830346676725163130837851977655756807260016136394326072934967545782408185325338240809810823394651778563828741416457056728055602636972776411957466664687007987941566548049936)] 2 129071)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 103 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 7 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10560

namespace NOTTKernel.R10560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10560

namespace NOTTKernel.R10560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10560

namespace NOTTKernel.R10560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10560

namespace NOTTKernel.R10560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R10560

namespace NOTTKernel.R10560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,7,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10560
