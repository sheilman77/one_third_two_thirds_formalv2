import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006199894384,[],[[409589412498800000,0,3,4],[257795371757500000,0,5,6],[118016263363000000,4,3,4],[9658268901770000,7,6,7],[59008131681500000000,25,7,20,173],[7749867980000000,1,0],[7749867980000000,1,1],[7749867980000000,1,2],[7749867980000000,1,3],[7749867980000000,1,4],[7749867980000000,1,5],[7749867980000000,1,6],[7749867980000000,1,7]]⟩
def wire : List Int := (([8,1,-11691070720379,25,0,0,0,1186362528011,0,0,1,1,1,1185587541213,0,1,0,774986798,2,1,1,1185587541213,0,1,0,774986798,3,2,1,1270728394144,0,2,2,-170281705862,1,-170281705862,5,2,1,1270728394144,0,1,1,-170281705862,7,3,1,1355869247075] ++ ([0,2,5,-255422558793,3,-255422558793,11,3,1,3874933988,0,1,3,3800560380468,15,4,1,89015786919,0,2,11,-340563411724,7,5067413840624,21,3,1,2364200201248,0,1,5,815478703676,23,4,1,2689397327733,0,2,21,-1300788505940,7,-1238218197644,31,5,1,1422543867577,0,2] ++ [23,6334267300780,15,-6667640403290,37,3,1,1269953407346,0,1,5,2324960394,39,4,1,1355094260277,0,2,37,-340563411724,7,3099947192,47,5,1,88240800121,0,2,39,6334267300780,15,3874933990,53,4,1,2363425214450,0,2,37,-277993103428,21,3099947192,55,5,1,2688622340935,0,3])) ++ ([53,-1625985632425,39,-2571746278302,23,3874933990,63,6,1,1421768880779,0,3,55,7601120760936,47,-8001168483948,31,4649920788,95,6,1,215885717049,0,1,31,9817902620743,127,7,1,215110730251,0,2,95,5424907586,63,8446607053696,151,5,1,2474286597482,0,1,23,1075553651255,159,6,1,1207433137326] ++ ([0,2,151,7601120760936,31,1290664381506,183,6,1,2473511610684,0,2,151,4649920788,55,1290664381506,191,7,1,1206658150528,0,3,183,8867974221092,159,5424907586,63,1505775111757,223,7,1,774986798,0,2,159,11024560771271,95,1505775111757,255,8,1,0,0,3,223,6199894384,191,9653265204224] ++ [127,1720885842008])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,151,159,183,191,223,255],25,255,-11691070720379,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1186362528011,0,5460689595426,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,151,159,183,191,223,255]⟩] [⟨1,1185587541213,0,5459914608628,[(0, 774986798)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,151,159,183,191,223,255]⟩]) (HAppend.hAppend [⟨2,1185587541213,0,5459914608628,[(0, 774986798)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend [⟨3,1270728394144,0,5630196314490,[(2, -170281705862),(1, -170281705862)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1270728394144,0,6982190627577,[(1, -170281705862)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1355869247075,0,7237613186370,[(5, -255422558793),(3, -255422558793)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,3874933988,0,1829635934022,[(3, 3800560380468)],[11,15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,89015786919,0,2170199345746,[(11, -340563411724),(7, 5067413840624)],[15,31,47,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2364200201248,0,15205621611332,[(5, 815478703676)],[21,23,31,53,55,63,95,127,151,159,183,191,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2689397327733,0,16506410117272,[(21, -1300788505940),(7, -1238218197644)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,1422543867577,0,10172142816492,[(23, 6334267300780),(15, -6667640403290)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,1269953407346,0,8160028300812,[(5, 2324960394)],[37,39,47,53,55,63,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,1355094260277,0,8500591712536,[(37, -340563411724),(7, 3099947192)],[39,47,55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,88240800121,0,2166324411756,[(39, 6334267300780),(15, 3874933990)],[47,63,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,2363425214450,0,16142628024215,[(37, -277993103428),(21, 3099947192)],[53,55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,2688622340935,0,17768613656640,[(53, -1625985632425),(39, -2571746278302),(23, 3874933990)],[55,63,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1421768880779,0,10167492895704,[(55, 7601120760936),(47, -8001168483948),(31, 4649920788)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨17,215885717049,0,1511975006141,[(31, 9817902620743)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,215110730251,0,1720885842008,[(95, 5424907586),(63, 8446607053696)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨19,2474286597482,0,17259810872746,[(23, 1075553651255)],[151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,1207433137326,0,9658690111810,[(151, 7601120760936),(31, 1290664381506)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,2473511610684,0,18521239425316,[(151, 4649920788),(55, 1290664381506)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,1206658150528,0,9653265204224,[(183, 8867974221092),(159, 5424907586),(63, 1505775111757)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,774986798,0,6199894384,[(159, 11024560771271),(95, 1505775111757)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(223, 6199894384),(191, 9653265204224),(127, 1720885842008)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,151,159,183,191,223]⟩
def initial : Sparse.Cells := [(24, 114, 166663404654495),(23, 22, 42433336758172),(22, 55, -403977239380817),(21, 14, -172828842612517),(20, 13, -104442458803940),(19, 4, -48106327224327),(18, 37, -66531452785924),(17, 9, -9995470470224),(16, 28, -293089803987462),(15, 10, -137647758886402),(14, 2, -23178244371052),(13, 9, -61127991585069),(12, 4, -48537516043905),(11, 1, -11858252479049),(10, 9, -98356594056911),(9, 4, -52408541829347),(8, 1, -11045098735767),(7, 5, -37946919414234),(6, 2, -16120034117950),(5, 3, -36347999994708),(4, 1, -11860577439443),(3, 2, -23721154878886),(2, 1, -11690295733581),(1, 1, -11690295733581),(0, 1, -11691070720379)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,110,[]⟩]
def batchB001 : List Choice := [⟨2,91,[]⟩]
def batchB002 : List Choice := [⟨3,54,[]⟩,⟨5,27,[]⟩]
def batchB004 : List Choice := [⟨7,14,[]⟩]
def hB005P00000_1 : List Nat := [1,2,3,20,21,23,31,32,35,38,39,43,44,46,61,62,65,68,69,73,74,75,77,78,86,89,92,93]
def hB005P00000_2 : List Nat := [97,98,101,104,105,109,110]
def batchB005 : List Choice := [⟨11,111,(HAppend.hAppend hB005P00000_1 hB005P00000_2)⟩]
def batchB006 : List Choice := [⟨15,16,[15]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,8,[]⟩,⟨39,4,[]⟩,⟨47,3,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB004 (HAppend.hAppend batchB005 batchB006)))⟩
end NOTTKernel.R06890

namespace NOTTKernel.R06890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06890

namespace NOTTKernel.R06890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06890

namespace NOTTKernel.R06890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06890

namespace NOTTKernel.R06890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 23, 2751329153243295195338657219882282113945092828307899001764154101187789045795560190745649837279233372971003387097523362864776555001401853522677293419667563850187610370169915049811632098789963720257795887889029764464621339188311172437811272821667505240051004553779407740306670083703855159193912793605277662306222671989656420326735339942862455934269869502873472762281972252641588802486398951447648174067828417206487706571469201784408271904324974615176018360322733004201266990862159186555171535198962593840680084546381761070297554996960004666722553612435053145726567648085227514757135226821719461713247373766237653036576076011909143571786364275549511566657033531227806797717958076768659993241620701672708561614257471195336080039181587716450115587381293297368990371908240928125068773927474018031542347311550492696)] 9 14551691705632587985786509313)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(18014398509481984, 11, 24038583162966079864590233695352507127580587378966502291434894387382426082811081193816871098763005825859616127118641270252358517678095015022665650340088130183156990202987884331361882390991917504447825733065683894280392794246460567264931104192156374544782849554584282338257607110313436791879441054707937341945871909351533304414996136364550844174025093190032530962110938277488982536358195224)] 3 264337439),(Sparse.frame 127 [(9007199254740992, 23, 2751329153243295195338657219882282113945092828307899001764154101187789045795560190745649837279233372971003387097523362864776555001401853522677293419667563850187610370169915049811632098789963720257795887889029764464621339188311172437811272821667505240051004553779407740306670083703855159193912793605277662306222671989656420326735339942862455934269869502873472762281972252641588802486398951447648174067828417206487706571469201784408271904324974615176018360322733004201266990862159186555171535198962593840680084546381761070297554996960004666722553612435053145726567648085227514757135226821719461713247373766237653036576076011909143571786364275549511566657033531227806797717958076768659993241620701672708561614257471195336080039181587716450115587381293297368990371908240928125068773927474018031542347311550492696)] 4 403890579471)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 110 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 14 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06890

namespace NOTTKernel.R06890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06890

namespace NOTTKernel.R06890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06890

namespace NOTTKernel.R06890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06890

namespace NOTTKernel.R06890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06890

namespace NOTTKernel.R06890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB005P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 11, 4545397315233651128767619935554495189828306762493395928216270653626062632572393787162011658917287817492233981861395753885939168621554922455080510383030349318448910924319228599105094833388356241995609672300676340624008997346536644853620686667516058684753630578098396385704226819432361411837955905541212896959275705619867383413527412202610427742437304969990805915115089244544860184)] 7 9374369833872831576075)]
theorem rootB005 : Sparse.beginGate view 11 = some sB005P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB005P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(9007199254740992, 10, 191110290425377458411196176031103938603690611765109953976120102801658318661127659616624700363425957543654512023134352945555564770236847181928299293696743127822139405349137842629098568758942924522727394924423472893652557356014200664658027467781634908589616834788198791489825410005735078646846264302518407995807180517973560372544007406741843201917427736)] 1 127),(Sparse.frame 127 [(4503599627370496, 11, 4545397315233651128767619935554495189828306762493395928216270653626062632572393787162011658917287817492233981861395753885939168621554922455080510383030349318448910924319228599105094833388356241995609672300676340624008997346536644853620686667516058684753630578098396385704226819432361411837955905541212896959275705619867383413527412202610427742437304969990805915115089244544860184)] 5 2235023935764511)]
theorem passB005P00000_1 : Sparse.Segment view sB005P00000_0 0 hB005P00000_1 sB005P00000_1 96 :=
  FilterStep.segment view sB005P00000_0 0 hB005P00000_1 sB005P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB005P00000_2 : Sparse.Segment view sB005P00000_1 96 hB005P00000_2 [] 111 :=
  FilterStep.segment view sB005P00000_1 96 hB005P00000_2 [] 15 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06890

namespace NOTTKernel.R06890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB005 (Sparse.join passB005P00000_1 passB005P00000_2)
end NOTTKernel.R06890

namespace NOTTKernel.R06890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06890

namespace NOTTKernel.R06890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB004 (Sparse.both passB005 passB006)))
end NOTTKernel.R06890

namespace NOTTKernel.R06890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06890
