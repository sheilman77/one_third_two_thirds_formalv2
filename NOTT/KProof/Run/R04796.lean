import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,23,479],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030334292489,[],[[132173557457800000,3,3,4,3],[181385776104100000,4,6,7],[32744568955830000,7,7,8],[16402618770410000000,1,9],[1637228447792000000000,5,8,9],[315492873213000,13,5,7,8],[30334292490000000,1,0],[30334292490000000,1,1],[30334292490000000,1,2],[30334292490000000,1,3],[30334292490000000,1,4],[30334292490000000,1,5],[30334292490000000,1,6],[30334292490000000,1,7],[30334292490000000,1,8]]⟩
def wire : List Int := ((([10,2,-15996513820877,40,0,0,0,1667562740278,0,0,1,1,0,1787450719465,0,1,0,-119887979187,2,1,1,1664529311029,0,1,0,3033429249,3,2,1,1784417290216,0,2,2,-239775958374,1,6066858498,5,2,1,1784417290216,0,1,1,6066858498,7,3,1,1781383860967] ++ [0,2,5,9100287747,3,9100287747,9,2,1,339760307203,0,1,1,2895380824524,11,3,1,336726877954,0,2,9,9100287747,3,4343071236786,13,3,1,336726877954,0,2,9,9100287747,5,4343071236786,15,4,1,333693448705,0,3,13,12133716996,11,12133716996,7,5790761649048,23,4]) ++ ([1,5683229560490,0,1,7,-15607382798092,31,5,1,4367587993232,0,2,23,6578207836290,15,-20169472722635,35,3,1,1465890987754,0,1,3,955578907386,39,4,1,1462857558505,0,2,35,12133716996,7,1274105209848,43,4,1,18200575492,0,2,35,5790761649048,11,1274105209848,47,5,1,15167146243] ++ [0,3,43,15167146245,39,7238452061310,15,1592631512310,55,5,1,5364703258028,0,2,39,-19509228497615,23,1592631512310,63,6,1,4049061690770,0,3,55,7893849403548,47,-24203367267162,31,1911157814772,87,5,1,3734289525197,0,1,23,9744700176465,95,6,1,2418647957939,0,2,87,7893849403548,31,11693640211758])) ++ (([119,6,1,3415763222735,0,2,87,1911157814772,55,11693640211758,127,7,1,2100121655477,0,3,119,9209490970806,95,2229684117234,63,13642580247051,159,6,1,2273533196254,0,1,31,12564328781868,191,7,1,1955006893792,0,2,159,2229684117234,63,14658383578846,223,7,1,324593160961,0,2,159,13642580247051] ++ [95,14658383578846,255,8,1,6066858499,0,3,223,2548210419696,191,15591520282344,127,16752438375824,279,5,1,5680196131240,0,1,23,15167146250,287,6,1,4364554563982,0,2,279,7893849403548,31,18200575500,311,6,1,5361669828778,0,2,279,1911157814772,55,18200575500,319,7,1,4046028261520,0,3]) ++ ([311,9209490970806,287,2229684117234,63,21234004750,343,6,1,3731256095947,0,2,279,11693640211758,87,18200575500,351,7,1,2415614528689,0,3,343,9209490970806,287,13642580247051,95,21234004750,375,7,1,3412729793485,0,3,343,2229684117234,311,13642580247051,119,21234004750,383,8,1,2097088226227,0,4,375,10525132538064] ++ ([351,2548210419696,319,15591520282344,127,24267434000,415,7,1,2270499767004,0,2,287,14658383578846,159,21234004750,447,8,1,1951973464542,0,3,415,2548210419696,319,16752438375824,191,24267434000,479,8,1,321559731711,0,3,415,15591520282344,351,16752438375824,223,24267434000,511,9,1,3033429249,0,4,479,2866736722158] ++ [447,17540460317637,383,18846493172802,255,27300863250,991,9,1,318526302462,0,1,479,27300863241,1023,10,1,0,0,2,991,3185263024620,511,30334292490]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,991,1023],40,1023,-15996513820877,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1667562740278,0,10178037238945,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,991,1023]⟩] [⟨1,1787450719465,0,10297925218132,[(0, -119887979187)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend [⟨2,1664529311029,0,11496739384273,[(0, 3033429249)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,991,1023]⟩] [⟨3,1784417290216,0,11736515342647,[(2, -239775958374),(1, 6066858498)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1784417290216,0,12052008215860,[(1, 6066858498)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1781383860967,0,13487564911126,[(5, 9100287747),(3, 9100287747)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,991,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,339760307203,0,7402544393608,[(1, 2895380824524)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,336726877954,0,7393444105861,[(9, 9100287747),(3, 4343071236786)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,336726877954,0,7708936979074,[(9, 9100287747),(5, 4343071236786)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,333693448705,0,7696803262078,[(13, 12133716996),(11, 12133716996),(7, 5790761649048)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5683229560490,0,34902778734295,[(7, -15607382798092)],[23,31,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,991,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,4367587993232,0,28812754604355,[(23, 6578207836290),(15, -20169472722635)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,1465890987754,0,11910100545061,[(3, 955578907386)],[35,39,43,47,55,63,119,127,191,255,311,319,375,383,447,511,1023]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1462857558505,0,13342623811078,[(35, 12133716996),(7, 1274105209848)],[39,47,55,63,119,127,191,255,311,319,375,383,447,511,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,18200575492,0,6119338896013,[(35, 5790761649048),(11, 1274105209848)],[43,47,63,127,191,255,319,383,447,511,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,15167146243,0,6104171749768,[(43, 15167146245),(39, 7238452061310),(15, 1592631512310)],[47,63,127,191,255,319,383,447,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5364703258028,0,37713204714128,[(39, -19509228497615),(23, 1592631512310)],[55,63,119,127,191,255,311,319,375,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4049061690770,0,30307539016930,[(55, 7893849403548),(47, -24203367267162),(31, 1911157814772)],[63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3734289525197,0,25158078557830,[(23, 9744700176465)],[87,95,119,127,223,255,343,351,375,383,479,511,991,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,2418647957939,0,17264229154282,[(87, 7893849403548),(31, 11693640211758)],[95,127,223,255,351,383,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,3415763222735,0,26019564502370,[(87, 1911157814772),(55, 11693640211758)],[119,127,255,375,383,511,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2100121655477,0,16810073531564,[(119, 9209490970806),(95, 2229684117234),(63, 13642580247051)],[127,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2273533196254,0,16248425822487,[(31, 12564328781868)],[159,191,223,255,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,1955006893792,0,15649155438084,[(159, 2229684117234),(63, 14658383578846)],[191,255,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨24,324593160961,0,2605845575436,[(159, 13642580247051),(95, 14658383578846)],[223,255,479,511,991,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,6066858499,0,57635155740,[(223, 2548210419696),(191, 15591520282344),(127, 16752438375824)],[255,511,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨26,5680196131240,0,40552640573036,[(23, 15167146250)],[279,287,311,319,343,351,375,383,415,447,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,4364554563982,0,33146974875838,[(279, 7893849403548),(31, 18200575500)],[287,319,351,383,415,447,479,511,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨28,5361669828778,0,43044540250407,[(279, 1911157814772),(55, 18200575500)],[311,319,375,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨29,4046028261520,0,34323232985951,[(311, 9209490970806),(287, 2229684117234),(63, 21234004750)],[319,383,447,511,1023]⟩] (List.replicate 23 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,3731256095947,0,28859000361278,[(279, 11693640211758),(87, 18200575500)],[343,351,375,383,479,511,991,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨31,2415614528689,0,19649509390472,[(343, 9209490970806),(287, 13642580247051),(95, 21234004750)],[351,383,479,511,991,1023]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,3412729793485,0,29401960003356,[(343, 2229684117234),(311, 13642580247051),(119, 21234004750)],[375,383,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨33,2097088226227,0,18876827465292,[(375, 10525132538064),(351, 2548210419696),(319, 15591520282344),(127, 24267434000)],[383,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,2270499767004,0,18488591296992,[(287, 14658383578846),(159, 21234004750)],[415,447,479,511,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,1951973464542,0,17570794610127,[(415, 2548210419696),(319, 16752438375824),(191, 24267434000)],[447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨36,321559731711,0,2897071014648,[(415, 15591520282344),(351, 16752438375824),(223, 24267434000)],[479,511,991,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨37,3033429249,0,30334292490,[(479, 2866736722158),(447, 17540460317637),(383, 18846493172802),(255, 27300863250)],[511,1023]⟩] (List.replicate 479 (default : Site))) (HAppend.hAppend [⟨38,318526302462,0,3185263024620,[(479, 27300863241)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨39,0,0,0,[(991, 3185263024620),(511, 30334292490)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,991]⟩
def initial : Sparse.Cells := [(39, 624, 2260264973188766),(38, 84, -28431425064108),(37, 540, 2004753786240194),(36, 84, -30724697576352),(35, 135, -1758210054902696),(34, 25, -387087272572653),(33, 186, -2404884523310886),(32, 28, -544517629095635),(31, 34, -523980993872456),(30, 6, -126082423198419),(29, 62, -1735053983163454),(28, 11, -352353691775570),(27, 14, -401033675556785),(26, 3, -95203272325419),(25, 135, 80671687807939),(24, 25, -79634028817859),(23, 48, -739590075792077),(22, 11, -191504541171962),(21, 62, -950853620928125),(20, 11, -229761575594861),(19, 14, -243415240467302),(18, 3, -66014673234774),(17, 37, -1114972252326991),(16, 8, -263029497498467),(15, 18, -170743517437974),(14, 5, -51897964054945),(13, 5, -75012475783153),(12, 2, -30432433476796),(11, 11, -329712157772510),(10, 3, -95248773764169),(9, 8, -92842225736131),(8, 2, -24979184392573),(7, 3, -36869369505789),(6, 1, -13221020975540),(5, 3, -48426625369893),(4, 1, -16110334941566),(3, 2, -32343591291568),(2, 1, -15993480391628),(1, 1, -16116401800064),(0, 1, -15996513820877)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,64,[]⟩]
def batchB001 : List Choice := [⟨3,46,[]⟩,⟨5,26,[]⟩,⟨7,10,[]⟩]
def batchB004 : List Choice := [⟨9,77,[]⟩]
def batchB005 : List Choice := [⟨11,20,[]⟩,⟨13,13,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,12,[]⟩,⟨39,2,[]⟩,⟨43,4,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,1,[]⟩,⟨255,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨375,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 batchB005))⟩
end NOTTKernel.R04796

namespace NOTTKernel.R04796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04796

namespace NOTTKernel.R04796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04796

namespace NOTTKernel.R04796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04796

namespace NOTTKernel.R04796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04796

namespace NOTTKernel.R04796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04796

namespace NOTTKernel.R04796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04796

namespace NOTTKernel.R04796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04796

namespace NOTTKernel.R04796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 passB005))
end NOTTKernel.R04796

namespace NOTTKernel.R04796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,23,479],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04796
