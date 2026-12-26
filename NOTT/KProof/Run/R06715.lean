import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,1,11,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006828301816,[],[[552397560450800000,0,2,3],[23313354592000000,0,3,4],[250825209659100000,0,5,6],[19575844927100000,4,4,5],[7188149282920000,7,5,6],[82006537541800000,6,6],[9754716880000000,1,0],[9754716880000000,1,1],[9754716880000000,1,2],[9754716880000000,1,3],[9754716880000000,1,4],[9754716880000000,1,5],[9754716880000000,1,6]]⟩
def wire : List Int := ((([7,3,-9643088996154,34,0,0,0,826893677231,0,0,1,1,1,1095096950991,0,1,0,-268203273760,2,1,1,825918205543,0,1,0,975471688,3,2,1,1094121479303,0,2,2,-536406547520,1,1950943376,5,2,1,1094121479303,0,1,1,1950943376,7,3,1,1093146007615] ++ [0,2,5,2926415064,3,2926415064,11,3,1,1107397222722,0,1,3,5484148374251,15,4,1,1106421751034,0,2,11,3901886752,7,-53102973676,17,2,1,884111814926,0,1,1,655103818050,19,3,1,883136343238,0,2,17,2926415064,3,866088954115,21,3,1,883136343238,0,2]) ++ ([17,2926415064,5,866088954115,23,4,1,882160871550,0,3,21,3901886752,19,3901886752,7,1077074090180,27,4,1,896412086657,0,2,19,5470872630832,11,843940544260,31,5,1,895436614969,0,3,27,4877358440,23,-66378717095,15,1054925680325,43,4,1,390452606480,0,1,11,2867778464968,47,5] ++ [1,389477134792,0,2,43,4877358440,15,3584723081210,59,5,1,179467470415,0,2,43,1054925680325,27,3584723081210,63,6,1,178491998727,0,3,59,5852830128,47,1265910816390,31,4301667697452,65,2,1,916604952264,0,1,1,2865236094045,67,3,1,915629480576,0,2,65,2926415064,3,3043728092772])) ++ (([69,3,1,915629480576,0,2,65,2926415064,5,3043728092772,71,4,1,914654008888,0,3,69,3901886752,67,3901886752,7,3222220091499,75,4,1,928905223995,0,2,67,5470872630832,11,3222220091499,79,5,1,927929752307,0,3,75,4877358440,71,-66378717095,15,3400712090226,81,3,1,705619816199] ++ [0,2,65,866088954115,17,3043728092772,83,4,1,704644344511,0,3,81,3901886752,67,1077074090180,19,3222220091499,85,4,1,704644344511,0,3,81,3901886752,69,1077074090180,21,3222220091499,87,5,1,703668872823,0,4,85,4877358440,83,4877358440,71,1288059226245,23,3400712090226,91,5,1,717920087930]) ++ ([0,3,83,5457596887413,75,1054925680325,27,3400712090226,95,6,1,716944616242,0,4,91,5852830128,87,-79654460514,79,1265910816390,31,3579204088953,107,5,1,211960607753,0,2,75,3584723081210,43,892459993635,111,6,1,210985136065,0,3,107,5852830128,79,4301667697452,47,1070951992362,123,6,1,975471688] ++ [0,3,107,1265910816390,91,4301667697452,59,1070951992362,127,7,1,0,0,4,123,6828301816,111,1476895952455,95,5018612313694,63,1249443991089])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,17,19,21,23,27,31,43,47,59,63,65,67,69,71,75,79,81,83,85,87,91,95,107,111,123,127],34,127,-9643088996154,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,826893677231,0,5514470254245,[],[0,1,2,3,5,7,11,15,17,19,21,23,27,31,43,47,59,63,65,67,69,71,75,79,81,83,85,87,91,95,107,111,123,127]⟩] [⟨1,1095096950991,0,6051852273453,[(0, -268203273760)],[1,3,5,7,11,15,17,19,21,23,27,31,43,47,59,63,65,67,69,71,75,79,81,83,85,87,91,95,107,111,123,127]⟩]) (HAppend.hAppend [⟨2,825918205543,0,5513494782557,[(0, 975471688)],[2,3,7,11,15,19,23,27,31,43,47,59,63,67,71,75,79,83,87,91,95,107,111,123,127]⟩] [⟨3,1094121479303,0,6049901330077,[(2, -536406547520),(1, 1950943376)],[3,7,11,15,19,23,27,31,43,47,59,63,67,71,75,79,83,87,91,95,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1094121479303,0,6049901330077,[(1, 1950943376)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1093146007615,0,6046974915013,[(5, 2926415064),(3, 2926415064)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1107397222722,0,5000484439471,[(3, 5484148374251)],[11,15,27,31,43,47,59,63,75,79,91,95,107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1106421751034,0,6100077888689,[(11, 3901886752),(7, -53102973676)],[15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,884111814926,0,5491561273262,[(1, 655103818050)],[17,19,21,23,27,31,59,63,81,83,85,87,91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,883136343238,0,5488634858198,[(17, 2926415064),(3, 866088954115)],[19,23,27,31,59,63,83,87,91,95,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,883136343238,0,5488634858198,[(17, 2926415064),(5, 866088954115)],[21,23,31,63,85,87,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,882160871550,0,5484732971446,[(21, 3901886752),(19, 3901886752),(7, 1077074090180)],[23,31,63,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,896412086657,0,4662503375388,[(19, 5470872630832),(11, 843940544260)],[27,31,59,63,91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,895436614969,0,5551111688541,[(27, 4877358440),(23, -66378717095),(15, 1054925680325)],[31,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨14,390452606480,0,2132705974503,[(11, 2867778464968)],[43,47,59,63,107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,389477134792,0,2515354807479,[(43, 4877358440),(15, 3584723081210)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨16,179467470415,0,1077780294178,[(43, 1054925680325),(27, 3584723081210)],[59,63,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,178491998727,0,1249443991089,[(59, 5852830128),(47, 1265910816390),(31, 4301667697452)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,916604952264,0,5719013234628,[(1, 2865236094045)],[65,67,69,71,75,79,81,83,85,87,91,95,107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,915629480576,0,5716086819564,[(65, 2926415064),(3, 3043728092772)],[67,71,75,79,83,87,91,95,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,915629480576,0,5716086819564,[(65, 2926415064),(5, 3043728092772)],[69,71,79,85,87,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,914654008888,0,5712184932812,[(69, 3901886752),(67, 3901886752),(7, 3222220091499)],[71,79,87,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,928905223995,0,4857462199416,[(67, 5470872630832),(11, 3222220091499)],[75,79,91,95,107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,927929752307,0,5778563649907,[(75, 4877358440),(71, -66378717095),(15, 3400712090226)],[79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,705619816199,0,4947737098372,[(65, 866088954115),(17, 3043728092772)],[81,83,85,87,91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,704644344511,0,4943835211620,[(81, 3901886752),(67, 1077074090180),(19, 3222220091499)],[83,87,91,95,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,704644344511,0,4943835211620,[(81, 3901886752),(69, 1077074090180),(21, 3222220091499)],[85,87,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,703668872823,0,4938957853180,[(85, 4877358440),(83, 4877358440),(71, 1288059226245),(23, 3400712090226)],[87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,717920087930,0,4308495999268,[(83, 5457596887413),(75, 1054925680325),(27, 3400712090226)],[91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,716944616242,0,5018612313694,[(91, 5852830128),(87, -79654460514),(79, 1265910816390),(31, 3579204088953)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨30,211960607753,0,1272739118206,[(75, 3584723081210),(43, 892459993635)],[107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨31,210985136065,0,1476895952455,[(107, 5852830128),(79, 4301667697452),(47, 1070951992362)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨32,975471688,0,6828301816,[(107, 1265910816390),(91, 4301667697452),(59, 1070951992362)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨33,0,0,0,[(123, 6828301816),(111, 1476895952455),(95, 5018612313694),(63, 1249443991089)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,17,19,21,23,27,31,43,47,59,63,65,67,69,71,75,79,81,83,85,87,91,95,107,111,123]⟩
def initial : Sparse.Cells := [(33, 180, 210810279234430),(32, 32, 92693681635297),(31, 32, -16047141497213),(30, 7, 9018486124921),(29, 84, -308742089432836),(28, 18, -8134310555538),(27, 30, -174449744512890),(26, 6, -35991292847778),(25, 8, -48139221763184),(24, 2, -12392427580846),(23, 18, -85323149059128),(22, 5, -7306041548313),(21, 8, -55254531739969),(20, 2, -13908742994571),(19, 3, -21043534973785),(18, 1, -7046056175869),(17, 32, -66118989672634),(16, 7, -1978552149486),(15, 7, -24710130874572),(14, 2, -3384007720086),(13, 18, -125762670728338),(12, 5, -18628011196100),(11, 8, -72643151711887),(10, 2, -18296514409223),(9, 3, -27608945527094),(8, 1, -9256188451864),(7, 5, -39259493277416),(6, 2, -9119564650022),(5, 3, -29988423479870),(4, 1, -9909341326538),(3, 2, -20087861398524),(2, 1, -9642113524466),(1, 1, -9911292269914),(0, 1, -9643088996154)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,47,[]⟩,⟨2,23,[]⟩,⟨3,17,[]⟩]
def batchB003 : List Choice := [⟨5,72,[1,9,10,11,12,14,20,21,22,23,25,29,30,31,32,34,38,39,40,41,42,44,47,48,49,50,55,57,58,59,60,61,63,64,65,66,67,68]⟩]
def batchB004 : List Choice := [⟨7,39,[1,7,8,9,10,17,20,21,22,23,26,28,29,30,31,33,34,35,36,37]⟩,⟨11,0,[]⟩,⟨15,7,[4,5,6]⟩,⟨17,24,[19]⟩,⟨19,8,[]⟩]
def batchB009 : List Choice := [⟨21,28,[1,5,6,7,8,10,13,14,15,16,21,22,23,24,25]⟩,⟨23,15,[1,4,5,6,9,10,11,12,13]⟩,⟨27,0,[]⟩,⟨31,5,[2,3,4]⟩,⟨43,5,[4]⟩,⟨47,5,[2,3,4]⟩,⟨59,3,[2]⟩,⟨63,4,[1,2,3]⟩,⟨65,8,[]⟩,⟨67,4,[]⟩,⟨69,4,[]⟩,⟨71,2,[]⟩,⟨75,0,[]⟩]
def batchB022 : List Choice := [⟨79,0,[]⟩,⟨81,4,[]⟩,⟨83,2,[]⟩,⟨85,2,[]⟩,⟨87,1,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB003) (HAppend.hAppend batchB004 (HAppend.hAppend batchB009 batchB022)))⟩
end NOTTKernel.R06715

namespace NOTTKernel.R06715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06715

namespace NOTTKernel.R06715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06715

namespace NOTTKernel.R06715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06715

namespace NOTTKernel.R06715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06715

namespace NOTTKernel.R06715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06715

namespace NOTTKernel.R06715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06715

namespace NOTTKernel.R06715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06715

namespace NOTTKernel.R06715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB022 : batchB022.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06715

namespace NOTTKernel.R06715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB003) (Sparse.both passB004 (Sparse.both passB009 passB022)))
end NOTTKernel.R06715

namespace NOTTKernel.R06715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,1,11,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06715
