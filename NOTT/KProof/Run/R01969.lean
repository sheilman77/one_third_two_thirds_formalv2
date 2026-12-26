import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,5,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003754039675,[],[[211941637313500000,0,2,3],[313405614974800000,0,3,4],[455058563482800000,0,4,5],[381297008320000,7,2,3],[1583484328400000000,1,6],[5362913820000000,1,0],[5362913820000000,1,1],[5362913820000000,1,2],[5362913820000000,1,3],[5362913820000000,1,4],[5362913820000000,1,5]]⟩
def wire : List Int := (([7,2,-4598342462642,22,0,0,0,161566181131,0,0,1,1,0,170507026891,0,1,0,-8940845760,2,1,1,161029889749,0,1,0,536291382,3,2,1,169970735509,0,2,2,-17881691520,1,1072582764,5,2,1,122363897536,0,1,1,96286258710,7,3,1,121827606154] ++ [0,2,5,1608874146,3,144429388065,9,2,1,208100436341,0,1,1,2044229554235,11,3,1,207564144959,0,2,9,1608874146,3,2006636144785,13,3,1,159957306986,0,2,9,144429388065,5,-112780228350,15,4,1,159421015604,0,3,13,2145165528,11,192572517420,7,-150373637800,18,2]) ++ ([1,160493598367,0,1,2,3135128732512,19,3,1,169434444127,0,2,18,-26822537280,3,3135665023894,23,4,1,121291314772,0,2,19,192572517420,7,3136201315276,27,4,1,207027853577,0,2,19,1969042735335,11,2145165528,31,5,1,158884724222,0,3,27,240715646775,23,-187967047250,15,2681456910] ++ ([37,3,1,121827606154,0,1,5,4552194508974,39,4,1,121291314772,0,2,37,2145165528,7,4552730800356,45,4,1,159421015604,0,2,37,-150373637800,13,4552730800356,47,5,1,158884724222,0,3,45,2681456910,39,-187967047250,15,4553267091738,55,5,1,120755023390,0,2,39,3136737606658] ++ [23,2681456910,63,6,1,158348432840,0,3,55,-225560456700,47,3217748292,31,3217748292,127,7,1,0,0,1,63,1108439029880])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,127],22,127,-4598342462642,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,161566181131,0,1052918884378,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,127]⟩] [⟨1,170507026891,0,1061859730138,[(0, -8940845760)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,127]⟩]) (HAppend.hAppend [⟨2,161029889749,0,1090512293827,[(0, 536291382)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,127]⟩] [⟨3,169970735509,0,1108393985347,[(2, -17881691520),(1, 1072582764)],[3,7,11,15,19,23,27,31,39,47,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,122363897536,0,965573471428,[(1, 96286258710)],[5,7,13,15,23,31,37,39,45,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,121827606154,0,963964597282,[(5, 1608874146),(3, 144429388065)],[7,15,23,31,39,47,55,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,208100436341,0,1260912788675,[(1, 2044229554235)],[9,11,13,15,27,31,45,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,207564144959,0,1306910752502,[(9, 1608874146),(3, 2006636144785)],[11,15,27,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,159957306986,0,1116483400610,[(9, 144429388065),(5, -112780228350)],[13,15,31,45,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,159421015604,0,1114338235082,[(13, 2145165528),(11, 192572517420),(7, -150373637800)],[15,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,160493598367,0,1051310010230,[(2, 3135128732512)],[18,19,23,27,31,55,63,127]⟩] [⟨11,169434444127,0,1078132547510,[(18, -26822537280),(3, 3135665023894)],[19,23,27,31,55,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,121291314772,0,885560030090,[(19, 192572517420),(7, 3136201315276)],[23,31,55,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,207027853577,0,1352372424947,[(19, 1969042735335),(11, 2145165528)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,158884724222,0,1111656778172,[(27, 240715646775),(23, -187967047250),(15, 2681456910)],[31,63,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨15,121827606154,0,925834896450,[(5, 4552194508974)],[37,39,45,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,121291314772,0,923689730922,[(37, 2145165528),(7, 4552730800356)],[39,47,55,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨17,159421015604,0,1114338235082,[(37, -150373637800),(13, 4552730800356)],[45,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,158884724222,0,1111656778172,[(45, 2681456910),(39, -187967047250),(15, 4553267091738)],[47,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,120755023390,0,882878573180,[(39, 3136737606658),(23, 2681456910)],[55,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,158348432840,0,1108439029880,[(55, -225560456700),(47, 3217748292),(31, 3217748292)],[63,127]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(63, 1108439029880)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63]⟩
def initial : Sparse.Cells := [(21, 45, 20455212470506),(20, 45, -29424543874094),(19, 10, 4925971199732),(18, 15, 9771289890797),(17, 3, 1953883778050),(16, 4, 259107038044),(15, 1, 41197459282),(14, 20, -41978821587843),(13, 6, -6296575992938),(12, 6, -7896175006404),(11, 3, -4440068516658),(10, 1, -1462677438748),(9, 8, -28124013840931),(8, 2, -7042401644144),(7, 3, -7770071178869),(6, 1, -2563053754167),(5, 3, -13442427987834),(4, 1, -4510997049692),(3, 2, -9221898588418),(2, 1, -4597806171260),(1, 1, -4607283308402),(0, 1, -4598342462642)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,75,[]⟩]
def batchB001 : List Choice := [⟨3,46,[45]⟩]
def hB002P00000_1 : List Nat := [1,37,45,49,53,58,62,76,80,81,89,90]
def hB002P00000_2 : List Nat := [97,98,100,104,105,108,109]
def batchB002 : List Choice := [⟨5,110,(HAppend.hAppend hB002P00000_1 hB002P00000_2)⟩]
def batchB003 : List Choice := [⟨7,26,[14,18,23]⟩,⟨9,48,[42,45]⟩,⟨11,15,[9,12]⟩]
def batchB006 : List Choice := [⟨13,21,[1,9,10,12,16,17,19,20]⟩,⟨15,8,[6,7]⟩,⟨18,5,[]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,3,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB006)))⟩
end NOTTKernel.R01969

namespace NOTTKernel.R01969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01969

namespace NOTTKernel.R01969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01969

namespace NOTTKernel.R01969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01969

namespace NOTTKernel.R01969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01969

namespace NOTTKernel.R01969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01969

namespace NOTTKernel.R01969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 13, 1685168963282128812715028900506357524995858014555613506884917051357078715001673695263305148073048734116378061236157941749192937644797239005322500227664326029574490264212207475149788529069763416836888724024581207576667741236337988604873352871450427398210672438591285640834284006287588473488279380258520766618500868315250044012013087346088992056003146665972436169973009593540100200622596813885261960962224169503159046165)] 6 1117297456770463749)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 7, 15170643213863318234460029240196432464524744040219731769999551014031331163354746036852800713791275224990239437719480583677688549410423856096373500730258813874976063760683452308145867482009111466788942559496402814158448494360974626837)] 1 31),(Sparse.frame 127 [(281474976710656, 13, 1685168963282128812715028900506357524995858014555613506884917051357078715001673695263305148073048734116378061236157941749192937644797239005322500227664326029574490264212207475149788529069763416836888724024581207576667741236337988604873352871450427398210672438591285640834284006287588473488279380258520766618500868315250044012013087346088992056003146665972436169973009593540100200622596813885261960962224169503159046165)] 3 130070543)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 :=
  Sparse.segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 hB002P00000_2 [] 110 :=
  Sparse.segment view sB002P00000_1 96 hB002P00000_2 [] 14 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01969

namespace NOTTKernel.R01969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R01969

namespace NOTTKernel.R01969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01969

namespace NOTTKernel.R01969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01969

namespace NOTTKernel.R01969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB006)))
end NOTTKernel.R01969

namespace NOTTKernel.R01969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01969
