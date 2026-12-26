import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,15,159],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041285664657,[],[[440617076144400000,4,6,7],[161926775483000000000,5,3,7],[593829238556000,12,5,7],[4838073224517000000,27,9418],[45872960730000000,1,0],[45872960730000000,1,1],[45872960730000000,1,2],[45872960730000000,1,3],[45872960730000000,1,4],[45872960730000000,1,5],[45872960730000000,1,6],[45872960730000000,1,7],[45872960730000000,1,8]]⟩
def wire : List Int := (([9,6,-43303651277702,30,0,0,0,4879358889172,-29028439347102,0,1,1,0,5036698368582,-29028439347102,1,0,-157339479410,2,1,1,4874771593099,0,1,0,4587296073,3,2,1,5032111072509,0,2,2,-314678958820,1,9174592146,5,2,1,5032111072509,-29028439347102,1,1,9174592146,7,3,1,5027523776436] ++ ([0,2,5,13761888219,3,13761888219,9,2,1,4708257521543,-29028439347102,1,1,656881694078,11,3,1,4703670225470,0,2,9,13761888219,3,985322541117,13,3,1,4703670225470,-29028439347102,2,9,13761888219,5,985322541117,15,4,1,5019852160831,0,3,13,-1264727741444,11,-1264727741444,7,30686462420,23,4] ++ [1,5343705711797,0,1,7,-1264727741444,31,5,1,5336034096192,0,2,23,38358078025,15,-1580909676805,39,4,1,4429107241807,0,1,7,2393666138516,47,5,1,4421435626202,0,2,39,38358078025,15,2992082673145,55,5,1,4745289177168,0,2,39,-1580909676805,23,2992082673145,63,6,1,4737617561563])) ++ (([0,3,55,46029693630,47,-1897091612166,31,3590499207774,87,5,1,612178422847,0,1,23,23657636444750,95,6,1,604506807242,0,2,87,46029693630,31,28389163733700,119,6,1,13761888218,0,2,87,3590499207774,55,28389163733700,127,7,1,6090272613,0,3,119,53701309235,95,4188915742403,63,33120691022650] ++ [143,5,1,9856422408808,0,1,15,-24182851239885,159,6,1,10172604344169,0,2,143,-1897091612166,31,-29019421487862,175,6,1,9258005874179,0,2,143,3590499207774,47,-29019421487862,191,7,1,9574187809540,0,3,175,-2213273547527,159,4188915742403,63,-33855991735839,223,7,1,5441077055219,0,2,159,33120691022650]) ++ ([95,-33855991735839,255,8,1,4842660520590,0,3,223,4787332277032,191,37852218311600,127,-38692561983816,415,7,1,5329943823579,0,1,159,33898623644130,447,8,1,4731527288950,0,2,415,4787332277032,191,38741284164720,479,8,1,598416534629,0,2,415,37852218311600,223,38741284164720,511,9,1,0,0,3] ++ [479,5385748811661,447,42583745600550,255,43583944685310])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,415,447,479,511],30,511,-43303651277702,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4879358889172,-29028439347102,30632162147281,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,5036698368582,-29028439347102,30951428402174,[(0, -157339479410)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,415,447,479,511]⟩] [⟨2,4874771593099,0,30627574851208,[(0, 4587296073)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5032111072509,0,30942253810028,[(2, -314678958820),(1, 9174592146)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5032111072509,-29028439347102,30942253810028,[(1, 9174592146)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5027523776436,0,30928491921809,[(5, 13761888219),(3, 13761888219)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4708257521543,-29028439347102,34637586647567,[(1, 656881694078)],[9,11,13,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4703670225470,0,34623824759348,[(9, 13761888219),(3, 985322541117)],[11,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4703670225470,-29028439347102,34623824759348,[(9, 13761888219),(5, 985322541117)],[13,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5019852160831,0,35888552500792,[(13, -1264727741444),(11, -1264727741444),(7, 30686462420)],[15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5343705711797,0,32193219663253,[(7, -1264727741444)],[23,31,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,5336034096192,0,37469462177597,[(23, 38358078025),(15, -1580909676805)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4429107241807,0,31753338067624,[(7, 2393666138516)],[39,47,55,63,119,127,175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4421435626202,0,36114982111978,[(39, 38358078025),(15, 2992082673145)],[47,63,127,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,4745289177168,0,33334247744429,[(39, -1580909676805),(23, 2992082673145)],[55,63,119,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,4737617561563,0,38012073724144,[(55, 46029693630),(47, -1897091612166),(31, 3590499207774)],[63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨16,612178422847,0,8535583218503,[(23, 23657636444750)],[87,95,119,127,223,255,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,604506807242,0,9080298443897,[(87, 46029693630),(31, 28389163733700)],[95,127,223,255,479,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,13761888218,0,4945084010729,[(87, 3590499207774),(55, 28389163733700)],[119,127,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6090272613,0,4891382701494,[(119, 53701309235),(95, 4188915742403),(63, 33120691022650)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,9856422408808,0,75239499155225,[(15, -24182851239885)],[143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,10172604344169,0,77136590767391,[(143, -1897091612166),(31, -29019421487862)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,9258005874179,0,79111756217743,[(143, 3590499207774),(47, -29019421487862)],[175,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,9574187809540,0,81325029765270,[(175, -2213273547527),(159, 4188915742403),(63, -33855991735839)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5441077055219,0,44127032976381,[(159, 33120691022650),(95, -33855991735839)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,4842660520590,0,43583944685310,[(223, 4787332277032),(191, 37852218311600),(127, -38692561983816)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,5329943823579,0,43237967123261,[(159, 33898623644130)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,4731527288950,0,42583745600550,[(415, 4787332277032),(191, 38741284164720)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,598416534629,0,5385748811661,[(415, 37852218311600),(223, 38741284164720)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 5385748811661),(447, 42583745600550),(255, 43583944685310)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(29, 287, 1299570416947546),(28, 52, -199203494629745),(27, 85, -2830251950386041),(26, 19, -730281347799529),(25, 150, -6108243155086290),(24, 33, -1466576672186376),(23, 66, -4747854670721640),(22, 19, -1282895350038999),(21, 19, -1374355197037999),(20, 8, -543312580841424),(19, 51, -576719524711314),(18, 9, -135522728501496),(17, 14, -247530720276981),(16, 3, -63297363495806),(15, 28, -1180173556743794),(14, 6, -253331845031212),(13, 11, -449093126493285),(12, 3, -123295091190176),(11, 11, -496652246932765),(10, 3, -134270272830056),(9, 8, -349849770922344),(8, 2, -143313719492868),(7, 3, -127885261197996),(6, 1, -71832548410136),(5, 3, -130476089605724),(4, 1, -72480255512068),(3, 2, -87065559105415),(2, 1, -43299063981629),(1, 1, -72489430104214),(0, 1, -72332090624804)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,80,[]⟩]
def batchB001 : List Choice := [⟨3,65,[]⟩]
def batchB002 : List Choice := [⟨5,172,[]⟩]
def batchB003 : List Choice := [⟨7,50,[]⟩]
def batchB004 : List Choice := [⟨9,58,[]⟩,⟨11,9,[]⟩,⟨13,21,[]⟩]
def batchB007 : List Choice := [⟨15,8,[]⟩,⟨23,34,[]⟩,⟨31,6,[]⟩,⟨39,8,[]⟩,⟨47,3,[]⟩,⟨55,6,[]⟩,⟨63,2,[]⟩,⟨87,20,[]⟩]
def batchB015 : List Choice := [⟨95,4,[]⟩,⟨119,4,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB007 batchB015)))⟩
end NOTTKernel.R05927

namespace NOTTKernel.R05927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05927

namespace NOTTKernel.R05927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05927

namespace NOTTKernel.R05927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05927

namespace NOTTKernel.R05927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05927

namespace NOTTKernel.R05927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05927

namespace NOTTKernel.R05927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(72057594037927936, 24, 8182150148978301183322010460057754236843376903652675607250262645759365870817279329853647237462101015179709412574333660941063162435424647409023548858856440149816874491050426580892317314805052345874383333953632387220625985933572762835000566459125336472199662912236969499058677902676820055546609693626931772272488155767053439897022050593797011994898914289200247485885205601693351079735021292029889117457358519172801221304627680777820702495164683227114196223016780663637614446429950851142785866992434713873888604170975798796255909550043557100561638789884149828666811302439765356521348465188827441496977858272944477852466465956832555211044913826250186390954133086632945622709644426941086312430373253032779305872508687183025509732479961189049219967758807418312917545773483938843453623331681085237636842630161410755912885025982300280365262958389847143746132105337649671959859618791911109546013)] 14 1416745470399603640151788775609335618606217221)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(144115188075855872, 17, 956355036214725525007895794295271604325455865302864525915291397060428812954782626553418468377734418103188034044080544084006061145093535630284619212426574309818775919536311343167591859728307229273044603523017200092011107166234446056701224302389084447647255119906386554871323723825037709573069953285651345576783334676791642151354649463530373526014808210884683637670307569571809230328534557350959977731107783992920551950094550106850372480306829533510470630750776524373683018950711792468571208768295185452188424687675393132404325202031599533743055616996717686858299129454510388662302054768882468491807877872518327108554214126400082374168605)] 1 127),(Sparse.frame 127 [(72057594037927936, 24, 8182150148978301183322010460057754236843376903652675607250262645759365870817279329853647237462101015179709412574333660941063162435424647409023548858856440149816874491050426580892317314805052345874383333953632387220625985933572762835000566459125336472199662912236969499058677902676820055546609693626931772272488155767053439897022050593797011994898914289200247485885205601693351079735021292029889117457358519172801221304627680777820702495164683227114196223016780663637614446429950851142785866992434713873888604170975798796255909550043557100561638789884149828666811302439765356521348465188827441496977858272944477852466465956832555211044913826250186390954133086632945622709644426941086312430373253032779305872508687183025509732479961189049219967758807418312917545773483938843453623331681085237636842630161410755912885025982300280365262958389847143746132105337649671959859618791911109546013)] 11 164930879883422008733240512154220559)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 172 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 76 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05927

namespace NOTTKernel.R05927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R05927

namespace NOTTKernel.R05927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05927

namespace NOTTKernel.R05927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05927

namespace NOTTKernel.R05927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05927

namespace NOTTKernel.R05927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05927

namespace NOTTKernel.R05927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB007 passB015)))
end NOTTKernel.R05927

namespace NOTTKernel.R05927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,15,159],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05927
