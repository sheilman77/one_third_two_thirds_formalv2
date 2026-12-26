import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04824
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,31,351],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016640685600,[],[[10346948800000,3,3,4,3],[44320378980600000,4,5,6],[229144240075200000,4,6,7],[36326251699770000,7,7,8],[22929932943850000000,1,9],[1341295944152000000000,5,8,9],[16640685600000000,1,0],[16640685600000000,1,1],[16640685600000000,1,2],[16640685600000000,1,3],[16640685600000000,1,4],[16640685600000000,1,5],[16640685600000000,1,6],[16640685600000000,1,7],[16640685600000000,1,8]]⟩
def wire : List Int := ((([10,2,-23869896447593,38,0,0,0,2307969911421,0,0,1,1,0,2306315465524,0,1,0,1654445897,2,1,1,2306305842861,0,1,0,1664068560,3,2,1,2336916632862,0,2,2,-61221580002,1,-61202334676,5,2,1,2304651396964,0,1,1,3328137120,7,3,1,2335252564302] ++ [0,2,5,-91803502014,3,4992205680,9,2,1,2304538304814,0,1,1,3554321420,11,3,1,2335139472152,0,2,9,-91803502014,3,5331482130,13,3,1,2302874236254,0,2,9,4992205680,5,5331482130,15,4,1,2333475403592,0,3,13,-122404669352,11,6656274240,7,7108642840,23,4]) ++ ([1,2532774207903,0,1,7,-790086574404,31,5,1,4941998984118,0,2,23,-12046123881075,15,-13042617902630,35,3,1,1859783538599,0,1,3,1431399282789,39,4,1,1858119470039,0,2,35,6656274240,7,1908532377052,43,4,1,1858006377889,0,2,35,7108642840,11,1908532377052,47,5,1,1856342309329] ++ [0,3,43,8320342800,39,8885803550,15,2385665471315,55,5,1,2055641113640,0,2,39,-987608218005,23,2385665471315,63,6,1,4464865889855,0,3,55,-14455348657290,47,-15651141483156,31,2862798565578,87,5,1,483789285725,0,1,23,10244924610890,95,6,1,2893014061940,0,2,87,-14455348657290,31,12293909533068])) ++ (([119,6,1,6656191462,0,2,87,2862798565578,55,12293909533068,127,7,1,2415880967677,0,3,119,-16864573433505,95,3339931659841,63,14342894455246,159,6,1,2529446153561,0,1,31,14475316983342,191,7,1,2052313059298,0,2,159,3339931659841,63,16887869813899,223,7,1,480461231383,0,2,159,14342894455246] ++ [95,16887869813899,255,8,1,3328137120,0,3,223,3817064754104,191,16391879377424,127,19300422644456,287,6,1,5890368197231,0,1,31,-5690215278678,319,7,1,5413235102968,0,2,287,3339931659841,63,-6638584491791,351,7,1,3841383275053,0,2,287,14342894455246,95,-6638584491791,383,8,1,3364250180790,0,3]) ++ ([351,3817064754104,319,16391879377424,127,-7586953704904,415,7,1,3477815366674,0,2,287,16887869813899,159,-6638584491791,447,8,1,3000682272411,0,3,415,3817064754104,319,19300422644456,191,-7586953704904,479,8,1,1428830444496,0,3,415,16391879377424,351,19300422644456,223,-7586953704904,511,9,1,951697350233,0,4,479,4294197848367] ++ [447,18440864299602,383,21712975475013,255,-8535322918017,863,8,1,2889685924820,0,1,351,7613578801864,895,9,1,2412552830557,0,2,863,4294197848367,383,8565276152097,991,9,1,477133094263,0,2,863,21712975475013,479,8565276152097,1023,10,1,0,0,3,991,4771330942630,895,24125528305570,511,9516973502330])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023],38,1023,-23869896447593,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2307969911421,0,15648315478331,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩] [⟨1,2306315465524,0,15646661032434,[(0, 1654445897)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩]) (HAppend.hAppend [⟨2,2306305842861,0,15678907023006,[(0, 1664068560)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩] [⟨3,2336916632862,0,15740128603008,[(2, -61221580002),(1, -61202334676)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2304651396964,0,15643332895314,[(1, 3328137120)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2335252564302,0,15735136397328,[(5, -91803502014),(3, 4992205680)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2304538304814,0,20435307510318,[(1, 3554321420)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2335139472152,0,20527111012332,[(9, -91803502014),(3, 5331482130)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2302874236254,0,20451904205023,[(9, 4992205680),(5, 5331482130)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,2333475403592,0,20574308874375,[(13, -122404669352),(11, 6656274240),(7, 7108642840)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2532774207903,0,16525222971732,[(7, -790086574404)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4941998984118,0,33616926777005,[(23, -12046123881075),(15, -13042617902630)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1859783538599,0,14730457384567,[(3, 1431399282789)],[35,39,43,47,55,63,119,127,191,255,319,383,447,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1858119470039,0,14723801110327,[(35, 6656274240),(7, 1908532377052)],[39,47,55,63,119,127,191,255,319,383,447,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,1858006377889,0,18618578635280,[(35, 7108642840),(11, 1908532377052)],[43,47,63,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1856342309329,0,18610258292480,[(43, 8320342800),(39, 8885803550),(15, 2385665471315)],[47,63,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,2055641113640,0,15711409328332,[(39, -987608218005),(23, 2385665471315)],[55,63,119,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4464865889855,0,34261399775636,[(55, -14455348657290),(47, -15651141483156),(31, 2862798565578)],[63,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,483789285725,0,6280298360842,[(23, 10244924610890)],[87,95,119,127,223,255,351,383,479,511,863,895,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2893014061940,0,21686585152316,[(87, -14455348657290),(31, 12293909533068)],[95,127,223,255,351,383,479,511,863,895,991,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,6656191462,0,3417499795264,[(87, 2862798565578),(55, 12293909533068)],[119,127,255,383,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2415880967677,0,20282073228769,[(119, -16864573433505),(95, 3339931659841),(63, 14342894455246)],[127,255,383,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2529446153561,0,19141609793663,[(31, 14475316983342)],[159,191,223,255,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,2052313059298,0,17373529961737,[(159, 3339931659841),(63, 16887869813899)],[191,255,447,511,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,480461231383,0,4798715338417,[(159, 14342894455246),(95, 16887869813899)],[223,255,479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,3328137120,0,981650584313,[(223, 3817064754104),(191, 16391879377424),(127, 19300422644456)],[255,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨26,5890368197231,0,46616356286050,[(31, -5690215278678)],[287,319,351,383,415,447,479,511,863,895,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨27,5413235102968,0,47258260446388,[(287, 3339931659841),(63, -6638584491791)],[319,383,447,511,895,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,3841383275053,0,32637029739183,[(287, 14342894455246),(95, -6638584491791)],[351,383,479,511,863,895,991,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,3364250180790,0,31229948977343,[(351, 3817064754104),(319, 16391879377424),(127, -7586953704904)],[383,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,3477815366674,0,29728486472151,[(287, 16887869813899),(159, -6638584491791)],[415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,3000682272411,0,27957837801932,[(415, 3817064754104),(319, 19300422644456),(191, -7586953704904)],[447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨32,1428830444496,0,13336607094727,[(415, 16391879377424),(351, 19300422644456),(223, -7586953704904)],[479,511,991,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨33,951697350233,0,9516973502330,[(479, 4294197848367),(447, 18440864299602),(383, 21712975475013),(255, -8535322918017)],[511,1023]⟩] (List.replicate 351 (default : Site))) (HAppend.hAppend [⟨34,2889685924820,0,26484306417643,[(351, 7613578801864)],[863,895,991,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨35,2412552830557,0,24125528305570,[(863, 4294197848367),(383, 8565276152097)],[895,1023]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨36,477133094263,0,4771330942630,[(863, 21712975475013),(479, 8565276152097)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨37,0,0,0,[(991, 4771330942630),(895, 24125528305570),(511, 9516973502330)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991]⟩
def initial : Sparse.Cells := [(37, 717, 1357315562213512),(36, 97, -333620176828524),(35, 160, -3119720343810344),(34, 25, -571372112238915),(33, 460, -3890055358545730),(32, 72, -921772334415918),(31, 118, -2918947648147284),(30, 22, -602998454798896),(29, 135, -3812015458313699),(28, 25, -761711582285515),(27, 48, -2027235395614961),(26, 11, -468780724112152),(25, 135, -501507245298749),(24, 25, -210520367123635),(23, 48, -934935731422211),(22, 11, -246959869229932),(21, 62, -1434914179678127),(20, 11, -119521202130660),(19, 14, -357762514295995),(18, 3, -43441117141179),(17, 37, -1349566293564793),(16, 8, -183019756950759),(15, 18, -394485628833570),(14, 5, -111061011826430),(13, 5, -111062821300830),(12, 2, -44996099729829),(11, 11, -406188356046694),(10, 3, -74175890973849),(9, 8, -191533150208580),(8, 2, -47719277857042),(7, 3, -71804726513437),(6, 1, -23864687680276),(5, 3, -71805631250637),(4, 1, -23864913864576),(3, 2, -47858898295407),(2, 1, -23868232379033),(1, 1, -23868242001696),(0, 1, -23869896447593)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,69,[]⟩]
def batchB001 : List Choice := [⟨3,57,[]⟩]
def batchB002 : List Choice := [⟨5,50,[]⟩,⟨7,39,[]⟩]
def batchB004 : List Choice := [⟨9,16,[]⟩,⟨11,14,[]⟩,⟨13,13,[]⟩,⟨15,12,[]⟩,⟨23,24,[]⟩,⟨31,10,[]⟩]
def batchB010 : List Choice := [⟨35,19,[]⟩,⟨39,13,[]⟩,⟨43,6,[]⟩,⟨47,5,[]⟩,⟨55,8,[]⟩,⟨63,4,[]⟩,⟨87,17,[]⟩,⟨95,6,[]⟩,⟨119,6,[]⟩,⟨127,2,[]⟩]
def batchB020 : List Choice := [⟨159,6,[]⟩,⟨191,2,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨863,0,[]⟩,⟨895,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB004 (HAppend.hAppend batchB010 batchB020)))⟩
end NOTTKernel.R04824

namespace NOTTKernel.R04824
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04824

namespace NOTTKernel.R04824
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04824

namespace NOTTKernel.R04824
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04824

namespace NOTTKernel.R04824
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04824

namespace NOTTKernel.R04824
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04824

namespace NOTTKernel.R04824
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04824

namespace NOTTKernel.R04824
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04824

namespace NOTTKernel.R04824
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04824

namespace NOTTKernel.R04824
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04824

namespace NOTTKernel.R04824
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB004 (Sparse.both passB010 passB020)))
end NOTTKernel.R04824

namespace NOTTKernel.R04824
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,31,351],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04824
