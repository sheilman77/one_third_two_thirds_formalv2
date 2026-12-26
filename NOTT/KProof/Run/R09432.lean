import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,63,21],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002890044134,[],[[611741042115300000,0,3,4],[156526969117600000,0,6,7],[159054776503000000,0,7,8],[2346830940090000,7,7,8],[4920890286310000000,32,8,100,997,9970,5],[3211160150000000,1,0],[3211160150000000,1,1],[3211160150000000,1,2],[3211160150000000,1,3],[3211160150000000,1,4],[3211160150000000,1,5],[3211160150000000,1,6],[3211160150000000,1,7],[3211160150000000,1,8]]⟩
def wire : List Int := (([9,7,-7940799776059,27,0,0,0,494979072765,0,0,1,1,0,494657956750,0,1,0,321116015,2,1,0,494657956750,0,1,0,321116015,3,2,1,494336840735,0,2,2,642232030,1,642232030,5,2,1,494336840735,0,1,1,642232030,7,3,1,494015724720] ++ ([0,2,5,963348045,3,963348045,11,3,1,494015724720,0,1,3,963348045,15,4,1,493694608705,0,2,11,1284464060,7,1284464060,21,3,1,552346207736,0,1,5,5943382320150,23,4,1,552025091721,0,2,21,1284464060,7,5885372953149,31,5,1,551703975706,0,2] ++ [23,1605580075,15,-290046835005,47,5,1,493373492690,0,1,15,1605580075,63,6,1,551382859691,0,2,47,-348056202006,31,1926696090,87,5,1,551703975706,0,1,23,1605580075,95,6,1,551382859691,0,2,87,1926696090,31,1926696090,127,7,1,551061743676,0,2,95,2247812105])) ++ ([63,2247812105,191,7,1,258048166652,0,1,63,3618612542449,255,8,1,257727050637,0,2,191,2568928120,127,2346677544312,277,4,1,294619157099,0,1,21,2621455967578,279,5,1,294298041084,0,2,277,1605580075,23,2879183018215,287,6,1,293976925069,0,2,279,1926696090,31,3136910068852] ++ ([319,7,1,293655809054,0,2,287,2247812105,63,3394637119489,343,6,1,293976925069,0,2,279,1926696090,87,3136910068852,351,7,1,293655809054,0,3,343,2247812105,287,2247812105,95,3394637119489,383,8,1,293334693039,0,3,351,2568928120,319,2568928120,127,3652364170126,447,8,1,321116015] ++ [0,2,319,3911947235488,191,2061816405096,511,9,1,0,0,3,447,2890044135,383,2640012237351,255,2319543455733])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,191,255,277,279,287,319,343,351,383,447,511],27,511,-7940799776059,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,494979072765,0,4325229350369,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,191,255,277,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend [⟨1,494657956750,0,4324908234354,[(0, 321116015)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,191,255,277,279,287,319,343,351,383,447,511]⟩] [⟨2,494657956750,0,4324908234354,[(0, 321116015)],[2,3,7,11,15,23,31,47,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,494336840735,0,4324266002324,[(2, 642232030),(1, 642232030)],[3,7,11,15,23,31,47,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,494336840735,0,4324266002324,[(1, 642232030)],[5,7,15,21,23,31,47,63,87,95,127,191,255,277,279,287,319,343,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,494015724720,0,4323302654279,[(5, 963348045),(3, 963348045)],[7,15,23,31,47,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,494015724720,0,4323302654279,[(3, 963348045)],[11,15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,493694608705,0,4322018190219,[(11, 1284464060),(7, 1284464060)],[15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,552346207736,0,4673285552375,[(5, 5943382320150)],[21,23,31,63,87,95,127,191,255,277,279,287,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,552025091721,0,4672001088315,[(21, 1284464060),(7, 5885372953149)],[23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,551703975706,0,4670395508240,[(23, 1605580075),(15, -290046835005)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,493373492690,0,4320412610144,[(15, 1605580075)],[47,63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,551382859691,0,4668468812150,[(47, -348056202006),(31, 1926696090)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨13,551703975706,0,4670395508240,[(23, 1605580075)],[87,95,127,255,343,351,383,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,551382859691,0,4668468812150,[(87, 1926696090),(31, 1926696090)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,551061743676,0,4666221000045,[(95, 2247812105),(63, 2247812105)],[127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,258048166652,0,2064706449231,[(63, 3618612542449)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,257727050637,0,2319543455733,[(191, 2568928120),(127, 2346677544312)],[255,511]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨18,294619157099,0,2648361253741,[(21, 2621455967578)],[277,279,287,319,343,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,294298041084,0,2646755673666,[(277, 1605580075),(23, 2879183018215)],[279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,293976925069,0,2644828977576,[(279, 1926696090),(31, 3136910068852)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,293655809054,0,2642581165471,[(287, 2247812105),(63, 3394637119489)],[319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨22,293976925069,0,2644828977576,[(279, 1926696090),(87, 3136910068852)],[343,351,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,293655809054,0,2642581165471,[(343, 2247812105),(287, 2247812105),(95, 3394637119489)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,293334693039,0,2640012237351,[(351, 2568928120),(319, 2568928120),(127, 3652364170126)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,321116015,0,2890044135,[(319, 3911947235488),(191, 2061816405096)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 2890044135),(383, 2640012237351),(255, 2319543455733)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,87,95,127,191,255,277,279,287,319,343,351,383,447]⟩
def initial : Sparse.Cells := [(26, 174, 117620864737162),(25, 42, 38178423765731),(24, 91, -131346673998282),(23, 36, -21891879211308),(22, 9, 8395695540279),(21, 28, -60191823210639),(20, 14, -17057931370031),(19, 5, 3987669488385),(18, 1, 625001859714),(17, 41, -124674662167951),(16, 14, -40029705288638),(15, 27, -148041215569417),(14, 13, -57411625613328),(13, 4, -8149247703964),(12, 14, -90690280882924),(11, 5, -39679915179170),(10, 9, -49287424958534),(9, 4, -8155670024264),(8, 1, -1996454107864),(7, 5, -39687943079545),(6, 2, -15877746159938),(5, 3, -23816619239907),(4, 1, -7939836428014),(3, 2, -15879672856028),(2, 1, -7940478660044),(1, 1, -7940478660044),(0, 1, -7940799776059)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,69,[65,68]⟩]
def batchB001 : List Choice := [⟨5,29,[]⟩,⟨7,24,[22]⟩]
def hB003P00000_1 : List Nat := [1,2,23,26,28,39,42,64,65,68,70,71,73]
def hB003P00000_2 : List Nat := [103,104,107,109,110,112,117,120,122,131,132,134,136,137,139,142,145,149,150,151,154,156,157]
def batchB003 : List Choice := [⟨11,158,(HAppend.hAppend hB003P00000_1 hB003P00000_2)⟩]
def batchB004 : List Choice := [⟨15,52,[1,16,19,28,32,35,44,45,48,50,51]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,6,[]⟩,⟨47,21,[13,14,17,19,20]⟩]
def batchB009 : List Choice := [⟨63,7,[3,6]⟩,⟨87,4,[]⟩,⟨95,3,[]⟩,⟨127,3,[2]⟩,⟨191,6,[1,2,5]⟩,⟨255,2,[1]⟩,⟨277,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB009)))⟩
end NOTTKernel.R09432

namespace NOTTKernel.R09432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09432

namespace NOTTKernel.R09432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09432

namespace NOTTKernel.R09432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09432

namespace NOTTKernel.R09432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09432

namespace NOTTKernel.R09432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09432

namespace NOTTKernel.R09432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 15, 23293204735076450274408355388792053764715262746248635083560511450859272338636067332510769033473456263819801028604205096486419085411437085005696548867879458836217098728725051533831052602153844772203923459413103460797397392640217351958447216395237671870806913353075044752843383386968741816936311505538576147526859570940570487647808198620161222138429596374545646656250186819416323125904295175421405371818456217487921420367594935882010166254154071258315128858292227820657259016108625194931568403759147027187593242)] 9 78947549982756125669196855307)]
theorem rootB003 : Sparse.beginGate view 11 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 8, 182305083753784953645592315813895574934667672591366664867403893582282784599686221744458575083234129386716452110902380035795804363149172273618996723042937188801362409545304204083761314619640037816913705458582147072344040727237867813533052416868346051368087357208268379098796058)] 4 2191234693183),(Sparse.frame 126 [(4503599627370496, 14, 983677667407556495136966862448234596658983123447015578726377691573066531973870808861778819959611895519664972905021254856479160831586143012826667118415326494182845037372754361209828439959631031245953431874140176737745376069188879255069606090624783424207433583152222931301733654788310848678893680968516271796952223406136481274641047744532419578762292811669378060443620683148054904417045592631132391257979398838096617686502973167122491079996611532421350723680696373136134984693136547866)] 4 2191234693215),(Sparse.frame 127 [(2251799813685248, 15, 23293204735076450274408355388792053764715262746248635083560511450859272338636067332510769033473456263819801028604205096486419085411437085005696548867879458836217098728725051533831052602153844772203923459413103460797397392640217351958447216395237671870806913353075044752843383386968741816936311505538576147526859570940570487647808198620161222138429596374545646656250186819416323125904295175421405371818456217487921420367594935882010166254154071258315128858292227820657259016108625194931568403759147027187593242)] 7 18822562690438300530719)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  FilterStep.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 hB003P00000_2 [] 158 :=
  FilterStep.segment view sB003P00000_1 96 hB003P00000_2 [] 62 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09432

namespace NOTTKernel.R09432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R09432

namespace NOTTKernel.R09432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09432

namespace NOTTKernel.R09432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09432

namespace NOTTKernel.R09432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB004 passB009)))
end NOTTKernel.R09432

namespace NOTTKernel.R09432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,63,21],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09432
