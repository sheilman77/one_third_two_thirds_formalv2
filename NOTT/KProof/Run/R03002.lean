import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,13,13],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006181845454,[],[[728669519231100000,0,2,3],[16305525916800000,0,4,5],[198242925342000000,0,5,6],[20724567687600000,4,1,2],[85898310400000000,1,4],[2972103003160000000,1,6],[565407284280000,7,5,6],[8831207790000000,1,0],[8831207790000000,1,1],[8831207790000000,1,2],[8831207790000000,1,3],[8831207790000000,1,5]]⟩
def wire : List Int := (([7,2,-5607528579936,23,0,0,0,325303220525,0,0,1,1,0,339507585023,0,1,0,-14204364498,2,1,1,102086937594,0,1,0,223216282931,3,2,1,116291302092,0,2,2,-28408728996,1,446432565862,5,2,1,530782655844,0,1,1,-382550141642,7,3,1,307566372913] ++ [0,2,5,669648848793,3,-573825212463,9,2,1,338624464244,0,1,1,7288461433869,11,3,1,115408181313,0,2,9,669648848793,3,7289344554648,13,3,1,543952733116,0,2,9,-615984806616,5,-39510231816,15,4,1,320736450185,0,3,13,892865131724,11,-821313075488,7,-52680309088,19,3]) ++ ([1,107701471052,0,1,3,25769493120,23,4,1,298976541873,0,2,19,-765100283284,7,34359324160,27,4,1,106818350273,0,2,19,7290227675427,11,34359324160,31,5,1,312146619145,0,3,27,-1026641344360,23,-65850386360,15,42949155200,45,4,1,472475685859,0,1,13,448963448196,47,5] ++ ([1,249259402928,0,2,45,1116081414655,15,520440495453,63,6,1,240669571888,0,2,47,51538986240,31,428862283542,77,4,1,303283161228,0,1,13,2945107540972,79,5,1,80066878297,0,2,77,1116081414655,15,3185777112860,95,6,1,71477047257,0,2,79,51538986240,31,3426446684748,109,5] ++ [1,231806113971,0,2,77,520440495453,45,1203347859440,111,6,1,8589831040,0,3,109,1339297697586,79,591917542710,47,1444017431328,127,7,1,0,0,3,111,60128817280,95,500339330799,63,1684687003216])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,77,79,95,109,111,127],23,127,-5607528579936,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,325303220525,0,1503175664169,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,77,79,95,109,111,127]⟩] [⟨1,339507585023,0,1754800676096,[(0, -14204364498)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,77,79,95,109,111,127]⟩]) (HAppend.hAppend [⟨2,102086937594,0,1279959381238,[(0, 223216282931)],[2,3,7,11,15,19,23,27,31,47,63,79,95,111,127]⟩] (HAppend.hAppend [⟨3,116291302092,0,1308368110234,[(2, -28408728996),(1, 446432565862)],[3,7,11,15,19,23,27,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,530782655844,0,2641555283766,[(1, -382550141642)],[5,7,13,15,23,31,45,47,63,77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,307566372913,0,1971906434973,[(5, 669648848793),(3, -573825212463)],[7,15,23,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,338624464244,0,1790916115351,[(1, 7288461433869)],[9,11,13,15,27,31,45,47,63,77,79,95,109,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,115408181313,0,1121267266558,[(9, 669648848793),(3, 7289344554648)],[11,15,27,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,543952733116,0,2917451875785,[(9, -615984806616),(5, -39510231816)],[13,15,31,45,47,63,77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,320736450185,0,2024586744061,[(13, 892865131724),(11, -821313075488),(7, -52680309088)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,107701471052,0,1282598617114,[(3, 25769493120)],[19,23,27,31,63,95,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,298976541873,0,2047698900398,[(19, -765100283284),(7, 34359324160)],[23,31,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,106818350273,0,1086907942398,[(19, 7290227675427),(11, 34359324160)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,312146619145,0,2113549286758,[(27, -1026641344360),(23, -65850386360),(15, 42949155200)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨14,472475685859,0,2602774374306,[(13, 448963448196)],[45,47,63,109,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,249259402928,0,1504146248608,[(45, 1116081414655),(15, 520440495453)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,240669571888,0,1684687003216,[(47, 51538986240),(31, 428862283542)],[63,127]⟩] (List.replicate 13 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,303283161228,0,1667959731694,[(13, 2945107540972)],[77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,80066878297,0,551878317039,[(77, 1116081414655),(15, 3185777112860)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,71477047257,0,500339330799,[(79, 51538986240),(31, 3426446684748)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨20,231806113971,0,1399426514866,[(77, 520440495453),(45, 1203347859440)],[109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,8589831040,0,60128817280,[(109, 1339297697586),(79, 591917542710),(47, 1444017431328)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(111, 60128817280),(95, 500339330799),(63, 1684687003216)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,77,79,95,109,111]⟩
def initial : Sparse.Cells := [(22, 80, 74055824154882),(21, 24, 23737148083646),(20, 4, 249619417976),(19, 28, 33983173725306),(18, 10, 12042984629877),(17, 2, 897165446871),(16, 28, -46288326621210),(15, 10, -14271996494931),(14, 2, -4095122738681),(13, 18, -40251241092435),(12, 5, 10474095947952),(11, 5, -29033911079203),(10, 2, -10536482418333),(9, 8, -16572560549184),(8, 2, -4993049635073),(7, 3, 6327045042951),(6, 1, 1666728489435),(5, 3, -17070306066782),(4, 1, -6004283086076),(3, 2, -10588021404573),(2, 1, -5384312297005),(1, 1, -5621732944434),(0, 1, -5607528579936)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,77,[54,72]⟩]
def batchB001 : List Choice := [⟨3,39,[18]⟩]
def hB002P00000_1 : List Nat := [1,2,29,31,45,48,56,62,67,69,70,71,82,85]
def hB002P00000_2 : List Nat := [97,100,107,113,118,121,125,126,132,135,140]
def batchB002 : List Choice := [⟨5,141,(HAppend.hAppend hB002P00000_1 hB002P00000_2)⟩]
def batchB003 : List Choice := [⟨7,71,[1,2,3,14,17,29,32,39,45,50,53,56,57,63,66,70]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,8,[]⟩]
def batchB009 : List Choice := [⟨23,12,[1,2]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB009)))⟩
end NOTTKernel.R03002

namespace NOTTKernel.R03002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03002

namespace NOTTKernel.R03002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03002

namespace NOTTKernel.R03002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03002

namespace NOTTKernel.R03002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03002

namespace NOTTKernel.R03002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03002

namespace NOTTKernel.R03002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 15, 29707648402893846166082579321708119762954758204249721776869420159685762388102558196977888623335980301768064020372723561345172221622421537331618941269860842536846061998111946469475790629679488692694226066998525779752905459091421936278774657454486781060695683571203076838331150375272642280574572221785866765579111404278625939403504138669182743013959952401059679082077046225315716935233839211754878618736767069416166363093651757625800790746598698621689098442359270702989945336431299966572929046)] 9 19504661379466206000552359941)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 10, 239526745669666938626207806694327448510897294411646299743156406376200290491655941900572015418641757428368640854064613641517083081735032503475095306957353878123355683181819820546790790107455376130574851538693984458689724997012198844823982534179185504670211232044947850272577739436010524092830445180563181912606484113314960144726082888146966)] 2 129071),(Sparse.frame 126 [(1125899906842624, 10, 487257557222306769649390844962244729873183796194710701861397019202793855415835586181763364027783283674838081627597666809568387368167413269162770243676904554209629058775000126178333169947733121831910998490212268898725374530440661973024793764386558566298968982092221178040572324961938521190480983233841403481551700886208212986864058390)] 5 1108711577794575),(Sparse.frame 127 [(562949953421312, 15, 29707648402893846166082579321708119762954758204249721776869420159685762388102558196977888623335980301768064020372723561345172221622421537331618941269860842536846061998111946469475790629679488692694226066998525779752905459091421936278774657454486781060695683571203076838331150375272642280574572221785866765579111404278625939403504138669182743013959952401059679082077046225315716935233839211754878618736767069416166363093651757625800790746598698621689098442359270702989945336431299966572929046)] 7 4650273651949454784525)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 hB002P00000_2 [] 141 :=
  FilterStep.segment view sB002P00000_1 96 hB002P00000_2 [] 45 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03002

namespace NOTTKernel.R03002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R03002

namespace NOTTKernel.R03002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03002

namespace NOTTKernel.R03002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03002

namespace NOTTKernel.R03002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB009)))
end NOTTKernel.R03002

namespace NOTTKernel.R03002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,13,13],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03002
