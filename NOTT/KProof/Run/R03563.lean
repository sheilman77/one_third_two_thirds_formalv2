import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,13,9],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012861752646,[],[[666143144811500000,0,2,3],[98004027623800000,4,1,2],[7644616213320000,7,2,3],[1267161300100000000,1,4],[7662990145670000000,1,6],[6140263780770000,7,5,6],[90699918132000000,21],[18373932350000000,1,0],[18373932350000000,1,1],[18373932350000000,1,2],[18373932350000000,1,3],[18373932350000000,1,5]]⟩
def wire : List Int := (([7,6,-9021626810689,28,0,0,0,1154948879123,0,0,1,1,0,1323765435850,0,1,0,-168816556727,2,1,1,11024359408,0,1,0,1143924519715,3,2,1,179840916135,0,2,2,-337633113454,1,2287849039430,5,2,1,1276152829429,0,1,1,95225212842,7,3,1,132228309714] ++ ([0,2,5,3431773559145,3,142837819263,9,2,1,2239005920219,0,1,1,4830950479377,11,3,1,1095081400504,0,2,9,3431773559145,3,3915709995008,13,3,1,2191393313798,0,2,9,142837819263,5,-2745721453107,15,4,1,1047468794083,0,3,13,4575698078860,11,190450425684,7,-3660961937476,21,3] ++ [1,1149436699419,0,1,5,380148390030,23,4,1,5512179704,0,2,21,4575698078860,7,506864520040,29,4,1,2064677183788,0,2,21,-3660961937476,13,506864520040,31,5,1,920752664073,0,3,29,5719622598575,23,-4576202421845,15,633580650050,45,4,1,1422913286215,0,1,13,3073920110332,47,5])) ++ ([1,278988766500,0,2,45,5719622598575,15,3842400137915,61,5,1,1296197156205,0,2,45,633580650050,29,3842400137915,63,6,1,152272636490,0,3,61,6863547118290,47,760296780060,31,4610880165498,73,3,1,2086733283729,0,1,9,456817909470,75,4,1,942808764014,0,2,73,4575698078860,11,609090545960] ++ ([77,4,1,2039120677308,0,2,73,190450425684,13,609090545960,79,5,1,895196157593,0,3,77,5719622598575,75,238063032105,15,761363182450,93,5,1,1912404547298,0,2,77,633580650050,29,761363182450,95,6,1,768480027583,0,3,93,6863547118290,79,760296780060,31,913635818940,109,5,1,1270640649725] ++ [0,2,77,3842400137915,45,761363182450,111,6,1,126716130010,0,3,109,6863547118290,79,4610880165498,47,913635818940,125,6,1,1143924519715,0,3,109,760296780060,93,4610880165498,61,913635818940,127,7,1,0,0,4,125,8007471638005,111,887012910070,95,5379360193081,63,1065908455430])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,73,75,77,79,93,95,109,111,125,127],28,127,-9021626810689,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1154948879123,0,2556579944647,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,73,75,77,79,93,95,109,111,125,127]⟩] (HAppend.hAppend [⟨1,1323765435850,0,4038137577816,[(0, -168816556727)],[1,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,73,75,77,79,93,95,109,111,125,127]⟩] [⟨2,11024359408,0,1412655424932,[(0, 1143924519715)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127]⟩])) (HAppend.hAppend [⟨3,179840916135,0,1750288538386,[(2, -337633113454),(1, 2287849039430)],[3,7,11,15,23,31,47,63,75,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1276152829429,0,5039224278268,[(1, 95225212842)],[5,7,13,15,21,23,29,31,45,47,61,63,77,79,93,95,109,111,125,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,132228309714,0,1607450719123,[(5, 3431773559145),(3, 142837819263)],[7,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2239005920219,0,9265272851754,[(1, 4830950479377)],[9,11,13,15,29,31,45,47,61,63,73,75,77,79,93,95,109,111,125,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1095081400504,0,5833499292609,[(9, 3431773559145),(3, 3915709995008)],[11,15,31,47,63,75,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2191393313798,0,10218746945785,[(9, 142837819263),(5, -2745721453107)],[13,15,29,31,45,47,61,63,77,79,93,95,109,111,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1047468794083,0,5643048866925,[(13, 4575698078860),(11, 190450425684),(7, -3660961937476)],[15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,1149436699419,0,5676284277943,[(5, 380148390030)],[21,23,29,31,61,63,93,95,125,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5512179704,0,1100586199083,[(21, 4575698078860),(7, 506864520040)],[23,31,63,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,2064677183788,0,11396411219503,[(21, -3660961937476),(13, 506864520040)],[29,31,61,63,93,95,125,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,920752664073,0,5676788620928,[(29, 5719622598575),(23, -4576202421845),(15, 633580650050)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨14,1422913286215,0,7520271327585,[(13, 3073920110332)],[45,47,61,63,109,111,125,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,278988766500,0,1800648729010,[(45, 5719622598575),(15, 3842400137915)],[47,63,111,127]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend [⟨16,1296197156205,0,7929455573720,[(45, 633580650050),(29, 3842400137915)],[61,63,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,152272636490,0,1065908455430,[(61, 6863547118290),(47, 760296780060),(31, 4610880165498)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨18,2086733283729,0,10311654186533,[(9, 456817909470)],[73,75,77,79,93,95,109,111,125,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,942808764014,0,5735956107673,[(73, 4575698078860),(11, 609090545960)],[75,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,2039120677308,0,11217515674143,[(73, 190450425684),(13, 609090545960)],[77,79,93,95,109,111,125,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,895196157593,0,5497893075568,[(77, 5719622598575),(75, 238063032105),(15, 761363182450)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨22,1912404547298,0,12242907311371,[(77, 633580650050),(29, 761363182450)],[93,95,125,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,768480027583,0,5379360193081,[(93, 6863547118290),(79, 760296780060),(31, 913635818940)],[95,127]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1270640649725,0,7750560028360,[(77, 3842400137915),(45, 761363182450)],[109,111,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,126716130010,0,887012910070,[(109, 6863547118290),(79, 4610880165498),(47, 913635818940)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨26,1143924519715,0,8007471638005,[(109, 760296780060),(93, 4610880165498),(61, 913635818940)],[125,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,0,0,0,[(125, 8007471638005),(111, 887012910070),(95, 5379360193081),(63, 1065908455430)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,73,75,77,79,93,95,109,111,125]⟩
def initial : Sparse.Cells := [(27, 112, 237944635136456),(26, 16, -45698515885246),(25, 30, 37355653577185),(24, 5, -15411465814570),(23, 36, -114226971844354),(22, 6, -41786703978319),(21, 15, -46091207901520),(20, 3, -18551638137422),(19, 4, -5713934333121),(18, 1, -3902674978569),(17, 30, -19849684835125),(16, 5, -24535290080345),(15, 10, -13758968970045),(14, 2, -9909754455793),(13, 15, -92639331659255),(12, 3, -27419897338397),(11, 4, -23114476814881),(10, 1, -8715069764544),(9, 8, -46027660814722),(8, 2, -16057594676457),(7, 3, -8214229071292),(6, 1, -4359492888039),(5, 3, -20495698689317),(4, 1, -9095218154574),(3, 2, -15117929732414),(2, 1, -7877702290974),(1, 1, -9190443367416),(0, 1, -9021626810689)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,49,62,66,72,76,78]
def hB000P00000_2 : List Nat := [97,103,107,109,110,125,128,134,135,139,140,144,145,151,152,155,159]
def batchB000 : List Choice := [⟨2,160,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,40,[13,31]⟩,⟨5,18,[]⟩,⟨7,34,[1,2,10,13,16,20,23,24,27,30]⟩,⟨9,0,[]⟩]
def batchB005 : List Choice := [⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,6,[]⟩,⟨23,8,[1]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨125,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB005))⟩
end NOTTKernel.R03563

namespace NOTTKernel.R03563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03563

namespace NOTTKernel.R03563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03563

namespace NOTTKernel.R03563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03563

namespace NOTTKernel.R03563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 14, 1185071973564860563858678116247658616122753786664457247652924164729136038963245250744718709284662481856543583201287075493923060878443299533667750575915278852445036053154856080449295919265363792468774149528633416880644496058102098397193541234208492904235719751386294367638473575821265668654209058314474080159847634813680634680703979752050115442214698625761155343272990961485365741772888330369662007833197713548671905096195599797228238687565528634280999659536194089082108510235)] 9 19504660346160166724792489986)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 13, 10914608357272763840540909690765519634583511733835350331894190442740826974748038014765360523581565286594046739852823681882555741453963469200261262466393588636319619113583069080131396829760519093065873258217755736272583127725498582403131427543809967932979316824332178473434212430601545641683055443371449082306519913232607850311919646090250118644410543468950680418867186706819463438229030763554407119247874854248647113547648456051722147854712055201819)] 4 541363075095),(Sparse.frame 127 [(2251799813685248, 14, 1185071973564860563858678116247658616122753786664457247652924164729136038963245250744718709284662481856543583201287075493923060878443299533667750575915278852445036053154856080449295919265363792468774149528633416880644496058102098397193541234208492904235719751386294367638473575821265668654209058314474080159847634813680634680703979752050115442214698625761155343272990961485365741772888330369662007833197713548671905096195599797228238687565528634280999659536194089082108510235)] 7 4650273405590097123335)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 160 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 64 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03563

namespace NOTTKernel.R03563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03563

namespace NOTTKernel.R03563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03563

namespace NOTTKernel.R03563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03563

namespace NOTTKernel.R03563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB005))
end NOTTKernel.R03563

namespace NOTTKernel.R03563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,13,9],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03563
