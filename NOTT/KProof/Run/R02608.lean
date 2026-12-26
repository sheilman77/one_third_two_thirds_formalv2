import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,7,71],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026939475056,[],[[115221122268400000,4,3,4],[226169836762800000,4,4,5],[32930452048440000,7,5,6],[22650658020100000000,1,7],[1031346837216000000000,5,6,7],[33674343820000000,1,0],[33674343820000000,1,1],[33674343820000000,1,2],[33674343820000000,1,3],[33674343820000000,1,4],[33674343820000000,1,5],[33674343820000000,1,6]]⟩
def wire : List Int := ((([8,2,-18902614605188,34,0,0,0,2288637842681,0,0,1,1,0,2369151385311,0,1,0,-80513542630,2,1,1,2285270408299,0,1,0,3367434382,3,2,1,2614316569104,0,2,2,-658092321610,1,-490330367586,5,2,1,2365783950929,0,1,1,6734868764,7,3,1,4625433998766] ++ [0,2,5,-6778950143511,3,-6033352288986,9,2,1,1129691751234,0,1,1,2478919268154,11,3,1,1374856935027,0,2,9,-735495551379,3,3718378902231,13,3,1,1126324316852,0,2,9,10102303146,5,3718378902231,15,4,1,3385974364689,0,3,13,-9038600191348,11,-8044469718648,7,4957838536308,19,3]) ++ ([1,1252929371604,0,1,3,4084161592500,23,4,1,3264046801266,0,2,19,-8044469718648,7,5445548790000,27,4,1,13469737527,0,2,19,4957838536308,11,5445548790000,31,5,1,2024587167189,0,3,27,-10055587148310,23,6197298170385,15,6806935987500,39,4,1,2607581700341,0,1,7,8071409193700,47,5] ++ [1,1368122066264,0,2,39,6197298170385,15,10089261492125,55,5,1,1246194502841,0,2,39,6806935987500,23,10089261492125,63,6,1,6734868764,0,3,55,7436757804462,47,8168323185000,31,12107113790550,71,4,1,5852418094796,0,1,7,-4907936384120,79,5,1,4612958460719,0,2,71,6197298170385,15,-6134920480150])) ++ (([87,5,1,4491030897296,0,2,71,6806935987500,23,-6134920480150,95,6,1,3251571263219,0,3,87,7436757804462,79,8168323185000,31,-7361904576180,103,5,1,3834565796371,0,2,71,10089261492125,39,-6134920480150,111,6,1,2595106162294,0,3,103,7436757804462,79,12107113790550,47,-7361904576180,119,6,1,2473178598871] ++ [0,3,103,8168323185000,87,12107113790550,55,-7361904576180,127,7,1,1233718964794,0,4,119,8676217438539,111,9529710382500,95,14124966088975,63,-8588888672210,199,5,1,4618699130002,0,1,71,6168594823970,207,6,1,3379239495925,0,2,199,7436757804462,79,7402313788764,215,6,1,3257311932502,0,2,199,8168323185000]) ++ ([87,7402313788764,223,7,1,2017852298425,0,3,215,8676217438539,207,9529710382500,95,8636032753558,231,6,1,2600846831577,0,2,199,12107113790550,103,7402313788764,239,7,1,1361387197500,0,3,231,8676217438539,207,14124966088975,111,8636032753558,247,7,1,1239459634077,0,3,231,9529710382500,215,14124966088975,119,8636032753558] ++ [255,8,1,0,0,4,247,9915677072616,239,10891097580000,223,16142818387400,127,9869751718352])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255],34,255,-18902614605188,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2288637842681,0,10440848652527,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] [⟨1,2369151385311,0,10521362195157,[(0, -80513542630)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]) (HAppend.hAppend [⟨2,2285270408299,0,11716297495580,[(0, 3367434382)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] [⟨3,2614316569104,0,12374389817190,[(2, -658092321610),(1, -490330367586)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2365783950929,0,14218226434150,[(1, 6734868764)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4625433998766,0,23595966031804,[(5, -6778950143511),(3, -6033352288986)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1129691751234,0,8042442927003,[(1, 2478919268154)],[9,11,13,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1374856935027,0,8777938478382,[(9, -735495551379),(3, 3718378902231)],[11,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1126324316852,0,10499847531919,[(9, 10102303146),(5, 3718378902231)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3385974364689,0,19538447723267,[(13, -9038600191348),(11, -8044469718648),(7, 4957838536308)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,1252929371604,0,8290228224690,[(3, 4084161592500)],[19,23,27,31,55,63,87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,3264046801266,0,18806882342729,[(19, -8044469718648),(7, 5445548790000)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,13469737527,0,3332389688382,[(19, 4957838536308),(11, 5445548790000)],[27,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2024587167189,0,13387976836692,[(27, -10055587148310),(23, 6197298170385),(15, 6806935987500)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2607581700341,0,15524556838104,[(7, 8071409193700)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1368122066264,0,9449186231142,[(39, 6197298170385),(15, 10089261492125)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1246194502841,0,8717620850604,[(39, 6806935987500),(23, 10089261492125)],[55,63,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,6734868764,0,1280863046142,[(55, 7436757804462),(47, 8168323185000),(31, 12107113790550)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,5852418094796,0,36803553834016,[(7, -4907936384120)],[71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,4612958460719,0,31506575891402,[(71, 6197298170385),(15, -6134920480150)],[79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,4491030897296,0,30653082947441,[(71, 6806935987500),(23, -6134920480150)],[87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3251571263219,0,23994717807327,[(87, 7436757804462),(79, 8168323185000),(31, -7361904576180)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,3834565796371,0,26714292341891,[(71, 10089261492125),(39, -6134920480150)],[103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,2595106162294,0,19399462100852,[(103, 7436757804462),(79, 12107113790550),(47, -7361904576180)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,2473178598871,0,18545969156891,[(103, 8168323185000),(87, 12107113790550),(55, -7361904576180)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1233718964794,0,9869751718352,[(119, 8676217438539),(111, 9529710382500),(95, 14124966088975),(63, -8588888672210)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 71 (default : Site)) [⟨26,4618699130002,0,31552501245666,[(71, 6168594823970)],[199,207,215,223,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,3379239495925,0,25016063668975,[(199, 7436757804462),(79, 7402313788764)],[207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,3257311932502,0,24040643161591,[(199, 8168323185000),(87, 7402313788764)],[215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,2017852298425,0,16142818387400,[(215, 8676217438539),(207, 9529710382500),(95, 8636032753558)],[223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,2600846831577,0,19445387455116,[(199, 12107113790550),(103, 7402313788764)],[231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,1361387197500,0,10891097580000,[(231, 8676217438539),(207, 14124966088975),(111, 8636032753558)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨32,1239459634077,0,9915677072616,[(231, 9529710382500),(215, 14124966088975),(119, 8636032753558)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨33,0,0,0,[(247, 9915677072616),(239, 10891097580000),(223, 16142818387400),(127, 9869751718352)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247]⟩
def initial : Sparse.Cells := [(33, 279, 718243541854710),(32, 42, -236116428585390),(31, 51, -363701343348792),(30, 9, -124687897136622),(29, 62, -736262911719233),(28, 11, -198645454321135),(27, 14, -276175075615594),(26, 3, -73070870688807),(25, 124, -1142284141216195),(24, 22, -343917818127134),(23, 28, -480482769888701),(22, 6, -132352250552049),(21, 37, -809829930843079),(20, 8, -209298063497440),(19, 11, -306839930016577),(18, 3, -91576655160717),(17, 37, -170597161135444),(16, 8, -89239116902605),(15, 11, -138108437504917),(14, 3, -52638618427257),(13, 18, -310523272428518),(12, 5, -53443896014605),(11, 5, -107467613898473),(10, 2, -30862474822820),(9, 8, -184775805525815),(8, 2, -31752120953341),(7, 3, -48833744634401),(6, 1, -16504208879664),(5, 3, -76852846008357),(4, 1, -18976393279054),(3, 2, -39030798007820),(2, 1, -18899247170806),(1, 1, -18983128147818),(0, 1, -18902614605188)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,29,[]⟩,⟨3,23,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩]
def batchB004 : List Choice := [⟨9,34,[]⟩,⟨11,17,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨19,17,[]⟩,⟨23,4,[]⟩,⟨27,8,[]⟩]
def batchB011 : List Choice := [⟨31,2,[]⟩,⟨39,4,[]⟩,⟨47,4,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB011))⟩
end NOTTKernel.R02608

namespace NOTTKernel.R02608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02608

namespace NOTTKernel.R02608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02608

namespace NOTTKernel.R02608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02608

namespace NOTTKernel.R02608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02608

namespace NOTTKernel.R02608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02608

namespace NOTTKernel.R02608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02608

namespace NOTTKernel.R02608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB011))
end NOTTKernel.R02608

namespace NOTTKernel.R02608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,7,71],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02608
