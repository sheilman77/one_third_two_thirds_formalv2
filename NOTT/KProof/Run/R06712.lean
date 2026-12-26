import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,1,5,55],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034571756618,[],[[50000000000000000,7,3,4],[40197922484530000000,1,6],[985146573921000000000,5,4,6],[49388223740000000,1,0],[49388223740000000,1,1],[49388223740000000,1,2],[49388223740000000,1,3],[49388223740000000,1,4],[49388223740000000,1,5]]⟩
def wire : List Int := (([7,3,-32083729267528,22,0,0,0,4049425182697,0,0,1,1,1,6272382934244,0,1,0,-2222957751547,2,1,1,4044486360323,0,1,0,4938822374,3,2,1,6267444111870,0,2,2,-4445915503094,1,9877644748,5,2,1,6267444111870,0,1,1,9877644748,7,3,1,6262505289496] ++ [0,2,5,14816467122,3,14816467122,11,3,1,19755289496,0,1,3,18743066467122,15,4,1,14816467122,0,2,11,19755289496,7,24990755289496,17,2,1,9297150964028,0,1,1,-6049536059568,19,3,1,9292212141654,0,2,17,14816467122,3,-9074304089352,21,3,1,9292212141654,0,2]) ++ ([17,14816467122,5,-9074304089352,23,4,1,9287273319280,0,3,21,19755289496,19,19755289496,7,-12099072119136,27,4,1,3044523319280,0,2,19,24990755289496,11,-12099072119136,31,5,1,3039584496906,0,3,27,24694111870,23,31238444111870,15,-15123840148920,37,3,1,6262505289496,0,1,5,14816467122,39,4] ++ ([1,6257566467122,0,2,37,19755289496,7,19755289496,47,5,1,9877644748,0,2,39,31238444111870,15,24694111870,53,4,1,9287273319280,0,2,37,-12099072119136,21,19755289496,55,5,1,9282334496906,0,3,53,24694111870,39,-15123840148920,23,24694111870,63,6,1,3034645674532,0,3,55,37486132934244] ++ [47,-18148608178704,31,29632934244,119,6,1,6247688822374,0,1,55,18207874047192,127,7,1,0,0,2,119,43733821756618,63,21242519721724])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,119,127],22,127,-32083729267528,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4049425182697,0,17440450730788,[],[0,1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,119,127]⟩] [⟨1,6272382934244,0,21891305056256,[(0, -2222957751547)],[1,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,119,127]⟩]) (HAppend.hAppend [⟨2,4044486360323,0,17435511908414,[(0, 4938822374)],[2,3,7,11,15,19,23,27,31,39,47,55,63,119,127]⟩] (HAppend.hAppend [⟨3,6267444111870,0,21881427411508,[(2, -4445915503094),(1, 9877644748)],[3,7,11,15,19,23,27,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6267444111870,0,28124177411508,[(1, 9877644748)],[5,7,15,21,23,31,37,39,47,53,55,63,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6262505289496,0,28109360944386,[(5, 14816467122),(3, 14816467122)],[7,15,23,31,39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,19755289496,0,3138360944386,[(3, 18743066467122)],[11,15,27,31,47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,14816467122,0,3118605654890,[(11, 19755289496),(7, 24990755289496)],[15,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,9297150964028,0,46302418524456,[(1, -6049536059568)],[17,19,21,23,27,31,53,55,63,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,9292212141654,0,46287602057334,[(17, 14816467122),(3, -9074304089352)],[19,23,27,31,55,63,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨10,9292212141654,0,52530352057334,[(17, 14816467122),(5, -9074304089352)],[21,23,31,53,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,9287273319280,0,52510596767838,[(21, 19755289496),(19, 19755289496),(7, -12099072119136)],[23,31,55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3044523319280,0,21296846767838,[(19, 24990755289496),(11, -12099072119136)],[27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,3039584496906,0,21272152655968,[(27, 24694111870),(23, 31238444111870),(15, -15123840148920)],[31,63,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,6262505289496,0,34352110944386,[(5, 14816467122)],[37,39,47,53,55,63,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,6257566467122,0,34332355654890,[(37, 19755289496),(7, 19755289496)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,9877644748,0,3093911543020,[(39, 31238444111870),(15, 24694111870)],[47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨17,9287273319280,0,58753346767838,[(37, -12099072119136),(21, 19755289496)],[53,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,9282334496906,0,58728652655968,[(53, 24694111870),(39, -15123840148920),(23, 24694111870)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3034645674532,0,21242519721724,[(55, 37486132934244),(47, -18148608178704),(31, 29632934244)],[63,127]⟩] (List.replicate 55 (default : Site))) (HAppend.hAppend [⟨20,6247688822374,0,43733821756618,[(55, 18207874047192)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,0,0,0,[(119, 43733821756618),(63, 21242519721724)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,119]⟩
def initial : Sparse.Cells := [(21, 57, 420345257874144),(20, 15, -410732901618000),(19, 42, -717114995169534),(18, 15, -683851012325880),(17, 3, -130054074522549),(16, 9, -77597081274314),(15, 4, -139276847044757),(14, 1, -34281992907205),(13, 18, -355154814791056),(12, 5, -111872790870915),(11, 8, -354296365393464),(10, 2, -83712520075200),(9, 3, -129311530112800),(8, 1, -40356223078643),(7, 5, -63397481236387),(6, 2, -33335382388331),(5, 3, -105073875295536),(4, 1, -34296809374327),(3, 2, -70821515322575),(2, 1, -32078790445154),(1, 1, -34306687019075),(0, 1, -32083729267528)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,38,[]⟩,⟨2,46,[]⟩]
def batchB002 : List Choice := [⟨3,30,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨11,14,[]⟩,⟨15,4,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,3,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R06712

namespace NOTTKernel.R06712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06712

namespace NOTTKernel.R06712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06712

namespace NOTTKernel.R06712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06712

namespace NOTTKernel.R06712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06712

namespace NOTTKernel.R06712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06712

namespace NOTTKernel.R06712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R06712

namespace NOTTKernel.R06712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,1,5,55],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06712
