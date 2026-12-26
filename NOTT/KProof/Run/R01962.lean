import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,5,27],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001344301546,[],[[210242640122300000,0,1,2],[353458578793500000,0,2,3],[415081429783800000,0,3,4],[2123655560820000000,1,6],[1920430780000000,1,0],[1920430780000000,1,1],[1920430780000000,1,2],[1920430780000000,1,3],[1920430780000000,1,4],[1920430780000000,1,5]]⟩
def wire : List Int := (([7,2,-5047173733712,24,0,0,0,213517814550,0,0,1,1,0,213325771472,0,1,0,192043078,2,1,1,213325771472,0,1,0,192043078,3,2,1,213133728394,0,2,2,384086156,1,384086156,5,2,1,213133728394,0,1,1,2102810487379,7,3,1,212941685316] ++ [0,2,5,576129234,3,576129234,9,2,1,213133728394,0,1,1,3534969874091,11,3,1,212941685316,0,2,9,576129234,3,3535161917169,13,3,1,212941685316,0,2,9,2103002530457,5,576129234,15,4,1,212749642238,0,3,13,768172312,11,768172312,7,768172312,18,2]) ++ ([1,213133728394,0,1,2,4151198383994,19,3,1,212941685316,0,2,18,576129234,3,4151390427072,23,4,1,212749642238,0,2,19,768172312,7,4151582470150,27,4,1,212749642238,0,2,19,3535353960247,11,768172312,31,5,1,212557599160,0,3,27,960215390,23,960215390,15,960215390] ++ ([37,3,1,212941685316,0,1,5,576129234,39,4,1,212749642238,0,2,37,768172312,7,768172312,45,4,1,212749642238,0,2,37,768172312,13,768172312,47,5,1,212557599160,0,3,45,960215390,39,960215390,15,960215390,55,5,1,212557599160,0,2,39,4151774513228] ++ [23,960215390,63,6,1,212365556082,0,3,55,1152258468,47,1152258468,31,1152258468,91,5,1,384086156,0,1,27,1061827780410,95,6,1,192043078,0,2,91,1152258468,31,1274193336492,127,7,1,0,0,2,95,1344301546,63,1486558892574])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,91,95,127],24,127,-5047173733712,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,213517814550,0,1278418284208,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,91,95,127]⟩] [⟨1,213325771472,0,1278226241130,[(0, 192043078)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127]⟩]) (HAppend.hAppend [⟨2,213325771472,0,1278226241130,[(0, 192043078)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,91,95,127]⟩] (HAppend.hAppend [⟨3,213133728394,0,1277842154974,[(2, 384086156),(1, 384086156)],[3,7,11,15,19,23,27,31,39,47,55,63,91,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,213133728394,0,1277842154974,[(1, 2102810487379)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,212941685316,0,1277266025740,[(5, 576129234),(3, 576129234)],[7,15,23,31,39,47,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,213133728394,0,1065668641970,[(1, 3534969874091)],[9,11,13,15,27,31,45,47,63,91,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,212941685316,0,1065092512736,[(9, 576129234),(3, 3535161917169)],[11,15,27,31,47,63,91,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,212941685316,0,1277266025740,[(9, 2103002530457),(5, 576129234)],[13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,212749642238,0,1276497853428,[(13, 768172312),(11, 768172312),(7, 768172312)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,213133728394,0,1277842154974,[(2, 4151198383994)],[18,19,23,27,31,55,63,91,95,127]⟩])) (HAppend.hAppend [⟨11,212941685316,0,1277266025740,[(18, 576129234),(3, 4151390427072)],[19,23,27,31,55,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,212749642238,0,1276497853428,[(19, 768172312),(7, 4151582470150)],[23,31,55,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,212749642238,0,1064324340424,[(19, 3535353960247),(11, 768172312)],[27,31,63,91,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,212557599160,0,1275537638038,[(27, 960215390),(23, 960215390),(15, 960215390)],[31,63,95,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,212941685316,0,1489439538744,[(5, 576129234)],[37,39,45,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,212749642238,0,1488671366432,[(37, 768172312),(7, 768172312)],[39,47,55,63,127]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,212749642238,0,1488671366432,[(37, 768172312),(13, 768172312)],[45,47,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,212557599160,0,1487711151042,[(45, 960215390),(39, 960215390),(15, 960215390)],[47,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,212557599160,0,1487711151042,[(39, 4151774513228),(23, 960215390)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,212365556082,0,1486558892574,[(55, 1152258468),(47, 1152258468),(31, 1152258468)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 27 (default : Site)) (HAppend.hAppend [⟨21,384086156,0,2496560014,[(27, 1061827780410)],[91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨22,192043078,0,1344301546,[(91, 1152258468),(31, 1274193336492)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(95, 1344301546),(63, 1486558892574)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,91,95]⟩
def initial : Sparse.Cells := [(23, 71, 18886634374572),(22, 26, 15477215180584),(21, 6, 9759404485992),(20, 45, -63520682812038),(19, 10, -2627508693371),(18, 15, -41172056163671),(17, 3, -5293894917192),(16, 4, -15976160409282),(15, 1, -2943595074021),(14, 20, -19772969586056),(13, 6, 3388437803532),(12, 6, -3264207629341),(11, 3, -2685621532218),(10, 1, -895783306640),(9, 8, -19916404068047),(8, 2, -2352604360107),(7, 3, -4534307061927),(6, 1, -1512011816543),(5, 3, -13035638024509),(4, 1, -2944171203255),(3, 2, -10093195208956),(2, 1, -5046981690634),(1, 1, -5046981690634),(0, 1, -5047173733712)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [72,82]
def hB000P00000_2 : List Nat := [97,105]
def batchB000 : List Choice := [⟨2,106,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,45,[38,44]⟩]
def batchB002 : List Choice := [⟨5,66,[31,32,38,45,46]⟩,⟨7,26,[12,13,14,25]⟩]
def batchB004 : List Choice := [⟨9,6,[]⟩,⟨11,3,[]⟩,⟨13,4,[]⟩,⟨15,6,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,15,[]⟩,⟨39,5,[4]⟩,⟨45,8,[1,5]⟩,⟨47,4,[1]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R01962

namespace NOTTKernel.R01962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01962

namespace NOTTKernel.R01962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01962

namespace NOTTKernel.R01962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01962

namespace NOTTKernel.R01962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 17, 11051415456391235379280168427293461255055293701784111046716998014901210407114016698141321138432697697688949054691831928205412017860188793310805543344038623837955232548725979974819833123233537148222292609785308520300014180877893534978106385215194395634213779343757217419765619706522890688653281622679884126853297019299939389869334063529450844193921984306179052160229772876737206357351297263736553230894876101718754909496853833741806126681162075852220726988808007521505297931981769775179615666523900604398169175833675371202125346375100479683407530469923344407)] 7 3469393272918444611586)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 17, 11051415456391235379280168427293461255055293701784111046716998014901210407114016698141321138432697697688949054691831928205412017860188793310805543344038623837955232548725979974819833123233537148222292609785308520300014180877893534978106385215194395634213779343757217419765619706522890688653281622679884126853297019299939389869334063529450844193921984306179052160229772876737206357351297263736553230894876101718754909496853833741806126681162075852220726988808007521505297931981769775179615666523900604398169175833675371202125346375100479683407530469923344407)] 3 197212175)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 106 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 10 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01962

namespace NOTTKernel.R01962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R01962

namespace NOTTKernel.R01962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01962

namespace NOTTKernel.R01962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01962

namespace NOTTKernel.R01962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01962

namespace NOTTKernel.R01962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R01962

namespace NOTTKernel.R01962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,27],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01962
