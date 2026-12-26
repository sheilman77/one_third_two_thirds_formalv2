import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,63,447],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026589332720,[],[[17625479891210000,7,7,8],[1762547989121000000000,5,8,9],[3237452010879000,12,6,8],[3237452010879000000,27,10450],[26589332720000000,1,0],[26589332720000000,1,1],[26589332720000000,1,2],[26589332720000000,1,3],[26589332720000000,1,4],[26589332720000000,1,5],[26589332720000000,1,6],[26589332720000000,1,7],[26589332720000000,1,8],[26589332720000000,1,9]]⟩
def wire : List Int := (([10,6,-29008756469551,24,0,0,0,3264041343598,-19424712065274,0,1,1,0,3261382410326,-19424712065274,1,0,2658933272,2,1,1,3261382410326,0,1,0,2658933272,3,2,1,3258723477054,0,2,2,5317866544,1,5317866544,5,2,1,3258723477054,-19424712065274,1,1,5317866544,7,3,1,3256064543782] ++ [0,2,5,7976799816,3,7976799816,9,2,1,3258723477054,-19424712065274,1,1,5317866544,11,3,1,3256064543782,0,2,9,7976799816,3,7976799816,13,3,1,3256064543782,-19424712065274,2,9,7976799816,5,7976799816,15,4,1,3253405610510,0,3,13,10635733088,11,10635733088,7,10635733088,23,4]) ++ ([1,3253405610510,0,1,7,10635733088,31,5,1,3250746677238,0,2,23,13294666360,15,13294666360,63,6,1,5448717035784,0,1,31,-13187822151276,87,5,1,13294666359,0,1,23,16200554720755,95,6,1,10635733087,0,2,87,15953599632,31,19440665664906,127,7,1,2208606091633,0,2] ++ ([95,-15385792509822,63,22680776609057,191,7,1,3245428810695,0,1,63,15423017575623,255,8,1,5317866544,0,2,191,25920887553208,127,17626305800712,319,7,1,6920962124270,0,1,63,-10305715619402,383,8,1,3680851180119,0,2,319,25920887553208,127,-11777960707888,447,8,1,4717673899181,0,2,319,17626305800712] ++ [191,-11777960707888,511,9,1,1477562955030,0,3,447,29160998497359,383,19829594025801,255,-13250205796374,959,9,1,3240110944151,0,1,447,13298066595270,1023,10,1,0,0,2,959,32401109441510,511,14775629550300])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511,959,1023],24,1023,-29008756469551,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3264041343598,-19424712065274,20009034697923,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511,959,1023]⟩] [⟨1,3261382410326,-19424712065274,20006375764651,[(0, 2658933272)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511,959,1023]⟩]) (HAppend.hAppend [⟨2,3261382410326,0,20006375764651,[(0, 2658933272)],[2,3,7,11,15,23,31,63,87,95,127,191,255,319,383,447,511,959,1023]⟩] (HAppend.hAppend [⟨3,3258723477054,0,20001057898107,[(2, 5317866544),(1, 5317866544)],[3,7,11,15,23,31,63,87,95,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3258723477054,-19424712065274,20001057898107,[(1, 5317866544)],[5,7,13,15,23,31,63,87,95,127,191,255,319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3256064543782,0,19993081098291,[(5, 7976799816),(3, 7976799816)],[7,15,23,31,63,87,95,127,191,255,319,383,447,511,959,1023]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3258723477054,-19424712065274,23238509908986,[(1, 5317866544)],[9,11,13,15,31,63,95,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3256064543782,0,23230533109170,[(9, 7976799816),(3, 7976799816)],[11,15,31,63,95,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3256064543782,-19424712065274,23230533109170,[(9, 7976799816),(5, 7976799816)],[13,15,31,63,95,127,191,255,319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3253405610510,0,23219897376082,[(13, 10635733088),(11, 10635733088),(7, 10635733088)],[15,31,63,95,127,191,255,319,383,447,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,3253405610510,0,19982445365203,[(7, 10635733088)],[23,31,63,87,95,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,3250746677238,0,23206602709722,[(23, 13294666360),(15, 13294666360)],[31,63,95,127,191,255,319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,5448717035784,0,41832506163695,[(31, -13187822151276)],[63,127,191,255,319,383,447,511,959,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,13294666359,0,3781890644448,[(23, 16200554720755)],[87,95,127,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,10635733087,0,3765937044816,[(87, 15953599632),(31, 19440665664906)],[95,127,255,383,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,2208606091633,0,19151729554638,[(95, -15385792509822),(63, 22680776609057)],[127,255,383,511,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,3245428810695,0,27446311307134,[(63, 15423017575623)],[191,255,447,511,959,1023]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,5317866544,0,1525423753926,[(191, 25920887553208),(127, 17626305800712)],[255,511,1023]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,6920962124270,0,60526111129309,[(63, -10305715619402)],[319,383,447,511,959,1023]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,3680851180119,0,34605223576101,[(319, 25920887553208),(127, -11777960707888)],[383,511,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,4717673899181,0,43936628047659,[(319, 17626305800712),(191, -11777960707888)],[447,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨21,1477562955030,0,14775629550300,[(447, 29160998497359),(383, 19829594025801),(255, -13250205796374)],[511,1023]⟩] (List.replicate 447 (default : Site)))) (HAppend.hAppend [⟨22,3240110944151,0,32401109441510,[(447, 13298066595270)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(959, 32401109441510),(511, 14775629550300)],[1023]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511,959]⟩
def initial : Sparse.Cells := [(23, 116, 358864969616635),(22, 22, -514267699042999),(21, 94, -1228600916781786),(20, 22, -806825164138939),(19, 36, -1159149211852196),(18, 11, -577086512652639),(17, 36, -141026483991921),(16, 11, -294070447507364),(15, 25, -572743444587645),(14, 14, -143107251310547),(13, 3, -38344837248228),(12, 11, -463723640839217),(11, 11, -318657597175181),(10, 3, -86946501410493),(9, 8, -231857337094648),(8, 2, -96835029870386),(7, 3, -86978408609757),(6, 1, -48425491735009),(5, 3, -86978408609757),(4, 1, -48425491735009),(3, 2, -58001559339470),(2, 1, -29006097536279),(1, 1, -48430809601553),(0, 1, -48433468534825)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,53,[]⟩,⟨3,41,[]⟩]
def batchB002 : List Choice := [⟨5,103,[]⟩]
def batchB003 : List Choice := [⟨7,29,[]⟩,⟨9,51,[]⟩,⟨11,6,[]⟩]
def batchB006 : List Choice := [⟨13,20,[]⟩,⟨15,8,[]⟩,⟨23,21,[]⟩,⟨31,7,[]⟩,⟨63,0,[]⟩,⟨87,22,[]⟩,⟨95,8,[]⟩,⟨127,2,[]⟩]
def batchB014 : List Choice := [⟨191,2,[]⟩,⟨255,1,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩,⟨511,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB014)))⟩
end NOTTKernel.R06556

namespace NOTTKernel.R06556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06556

namespace NOTTKernel.R06556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06556

namespace NOTTKernel.R06556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06556

namespace NOTTKernel.R06556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06556

namespace NOTTKernel.R06556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 18, 3209814683182710839491904360256542916932403140634350868564032633122615608624937434408090815552699097981666144239021056248486869400440528605640405273036211623164429594610231861724280200206480632581221442767513657407383040982601275189374798289984671255434885562047629388205721989485690836946877426150842593548134727115811383024415818808305114031959990845748906741276353721757039996854197823557429518625817728304587177458393501343420832387884996038929313365086820721613520343207718284963585291958750654897261715159974363646094699397482540280358818838723939192432681175174231230948704599362994962139565284895045901425002242430860811155475546120215)] 12 678154290550529475343783821636056135685)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(36028797018963968, 6, 11879533092164370442158885748160579693428952016977559578436527247456253271687077757720775199090026706969969838862438860653787656357365911781158658918511604864438439399126149444890918100637408420368395390820613308439)] 2 522367),(Sparse.frame 127 [(18014398509481984, 18, 3209814683182710839491904360256542916932403140634350868564032633122615608624937434408090815552699097981666144239021056248486869400440528605640405273036211623164429594610231861724280200206480632581221442767513657407383040982601275189374798289984671255434885562047629388205721989485690836946877426150842593548134727115811383024415818808305114031959990845748906741276353721757039996854197823557429518625817728304587177458393501343420832387884996038929313365086820721613520343207718284963585291958750654897261715159974363646094699397482540280358818838723939192432681175174231230948704599362994962139565284895045901425002242430860811155475546120215)] 3 1069938815)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  Sparse.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 103 :=
  Sparse.segment view sB002P00000_1 96 [] [] 7 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06556

namespace NOTTKernel.R06556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R06556

namespace NOTTKernel.R06556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06556

namespace NOTTKernel.R06556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06556

namespace NOTTKernel.R06556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06556

namespace NOTTKernel.R06556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 (Sparse.both passB006 passB014)))
end NOTTKernel.R06556

namespace NOTTKernel.R06556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,63,447],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06556
