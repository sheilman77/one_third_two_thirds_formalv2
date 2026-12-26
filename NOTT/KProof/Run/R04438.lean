import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,15,79],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007902506065,[],[[30926397895630000,7,4,5],[345368010521900000,4,5,6],[34546679184770000000,1,7],[9878132580000000,1,0],[9878132580000000,1,1],[9878132580000000,1,2],[9878132580000000,1,3],[9878132580000000,1,4],[9878132580000000,1,5],[9878132580000000,1,6]]⟩
def wire : List Int := (([8,2,-29999305341581,26,0,0,0,3461582611280,0,0,1,1,0,3460594798022,0,1,0,987813258,2,1,1,3460594798022,0,1,0,987813258,3,2,1,4479710516120,0,2,2,-2038231436196,1,-2038231436196,5,2,1,3459606984764,0,1,1,1975626516,7,3,1,4478722702862] ++ ([0,2,5,-3057347154294,3,2963439774,9,2,1,3459606984764,0,1,1,1975626516,11,3,1,4478722702862,0,2,9,-3057347154294,3,2963439774,13,3,1,3458619171506,0,2,9,2963439774,5,2963439774,15,4,1,4729162801264,0,3,13,-5082174519032,11,-1001760393608,7,-1001760393608,23,4] ++ [1,616419480346,0,1,7,15449212890064,31,5,1,866859578748,0,2,23,-1252200492010,15,19311516112580,35,3,1,3866254475547,0,1,3,1840368121719,39,4,1,3865266662289,0,2,35,3951253032,7,2453824162292,43,4,1,3865266662289,0,2,35,3951253032,11,2453824162292,47,5,1,4115706760691])) ++ ([0,3,43,-1252200492010,39,-1252200492010,15,3067280202865,55,5,1,2963439773,0,2,39,19311516112580,23,3067280202865,63,6,1,253403538175,0,3,55,-1502640590412,47,23173819335096,31,3680736243438,79,5,1,7930427181566,0,1,15,-16006321901510,95,6,1,4068123959050,0,2,79,23173819335096,31,-19207586281812] ++ ([111,6,1,7316971140993,0,2,79,3680736243438,47,-19207586281812,127,7,1,3454667918477,0,3,111,27036122557612,95,4294192284011,63,-22408850662114,207,6,1,4475759263089,0,1,79,20728007510862,223,7,1,613456040573,0,2,207,27036122557612,95,24182675429339,239,7,1,3862303222516,0,2,207,4294192284011] ++ [111,24182675429339,255,8,1,0,0,3,239,30898425780128,223,4907648324584,127,27637343347816])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,207,223,239,255],26,255,-29999305341581,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3461582611280,0,19187961473699,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3460594798022,0,19186973660441,[(0, 987813258)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,207,223,239,255]⟩] [⟨2,3460594798022,0,20207077191797,[(0, 987813258)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,4479710516120,0,22245308627993,[(2, -2038231436196),(1, -2038231436196)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3459606984764,0,19184998033925,[(1, 1975626516)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4478722702862,0,22242345188219,[(5, -3057347154294),(3, 2963439774)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3459606984764,0,23141533962462,[(1, 1975626516)],[9,11,13,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4478722702862,0,27218984648112,[(9, -3057347154294),(3, 2963439774)],[11,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3458619171506,0,23138570522688,[(9, 2963439774),(5, 2963439774)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4729162801264,0,28220745041720,[(13, -5082174519032),(11, -1001760393608),(7, -1001760393608)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,616419480346,0,6793132298155,[(7, 15449212890064)],[23,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,866859578748,0,8909228929140,[(23, -1252200492010),(15, 19311516112580)],[31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,3866254475547,0,23041319460902,[(3, 1840368121719)],[35,39,43,47,55,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,3865266662289,0,23037368207870,[(35, 3951253032),(7, 2453824162292)],[39,47,55,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,3865266662289,0,27150111528788,[(35, 3951253032),(11, 2453824162292)],[43,47,63,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,4115706760691,0,28402312020798,[(43, -1252200492010),(39, -1252200492010),(15, 3067280202865)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2963439773,0,3725852095290,[(39, 19311516112580),(23, 3067280202865)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,253403538175,0,5228492685702,[(55, -1502640590412),(47, 23173819335096),(31, 3680736243438)],[63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,7930427181566,0,52264143089019,[(15, -16006321901510)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,4068123959050,0,29090323753923,[(79, 23173819335096),(31, -19207586281812)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,7316971140993,0,54673465905428,[(79, 3680736243438),(47, -19207586281812)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,3454667918477,0,27637343347816,[(111, 27036122557612),(95, 4294192284011),(63, -22408850662114)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨22,4475759263089,0,31943770882196,[(79, 20728007510862)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,613456040573,0,4907648324584,[(207, 27036122557612),(95, 24182675429339)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,3862303222516,0,30898425780128,[(207, 4294192284011),(111, 24182675429339)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 30898425780128),(223, 4907648324584),(127, 27637343347816)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(25, 143, 163226927862096),(24, 34, -842946276526036),(23, 27, -151658030753760),(22, 8, -232629903660144),(21, 82, -2291483900667140),(20, 26, -1273419472300794),(19, 19, -594787940711953),(18, 8, -398453963747040),(17, 37, -378677853050296),(16, 8, -95157647062155),(15, 18, -558674845428642),(14, 5, -150143846798251),(13, 5, -150143846798251),(12, 2, -60392361685600),(11, 11, -170441082545749),(10, 3, -50773221435399),(9, 8, -270403388534960),(8, 2, -59986756924066),(7, 3, -97120860105591),(6, 1, -29996341901807),(5, 3, -97120860105591),(4, 1, -29996341901807),(3, 2, -64073097929038),(2, 1, -29998317528323),(1, 1, -29998317528323),(0, 1, -29999305341581)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,46,[]⟩,⟨3,36,[]⟩]
def batchB002 : List Choice := [⟨5,35,[]⟩,⟨7,26,[]⟩,⟨9,10,[]⟩,⟨11,8,[]⟩,⟨13,7,[]⟩]
def batchB007 : List Choice := [⟨15,6,[]⟩,⟨23,24,[23]⟩,⟨31,6,[]⟩,⟨35,8,[]⟩,⟨39,6,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,1,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R04438

namespace NOTTKernel.R04438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04438

namespace NOTTKernel.R04438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04438

namespace NOTTKernel.R04438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04438

namespace NOTTKernel.R04438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04438

namespace NOTTKernel.R04438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04438

namespace NOTTKernel.R04438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04438

namespace NOTTKernel.R04438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R04438

namespace NOTTKernel.R04438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,15,79],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04438
