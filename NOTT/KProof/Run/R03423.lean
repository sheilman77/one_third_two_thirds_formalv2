import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,9,75],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10045736202408,[],[[242232129539400000,4,1,2],[87728386548700000,4,5,6],[610777282817000000000,5,3,6],[1157074201521000000000,5,6,7],[2333018386055000,12,4,6],[2599524968726000000,27,8688],[57170253010000000,1,0],[57170253010000000,1,1],[57170253010000000,1,2],[57170253010000000,1,3],[57170253010000000,1,4],[57170253010000000,1,5],[57170253010000000,1,6],[57170253010000000,1,7]]⟩
def wire : List Int := (([8,6,-18385833747771,31,0,0,0,2821606161435,-15597149812356,0,1,1,0,3603011409256,-15597149812356,1,0,-781405247821,2,1,1,217222850436,0,1,0,2604383310999,3,2,1,998628098257,0,2,2,-1562810495642,1,5208766621998,5,2,1,5843270689045,-15597149812356,1,1,-4480518559578,7,3,1,3302753643454] ++ ([0,2,5,7621551136773,3,-6912376635591,9,2,1,3596680285250,-15597149812356,1,1,12662248012,11,3,1,992296974251,0,2,9,7813149932997,3,18993372018,13,3,1,5836939565039,-15597149812356,2,9,-6720777839367,5,18993372018,15,4,1,3296422519448,0,3,13,10162068182364,11,-9216502180788,7,25324496024,21,3] ++ [1,3504535277689,-15597149812356,1,5,7016206234068,23,4,1,964018232098,0,2,21,10162068182364,7,9354941645424,29,4,1,3498204153683,-15597149812356,2,21,25324496024,13,9354941645424,31,5,1,957687108092,0,3,29,12702585227955,23,31655620030,15,11693677056780,39,4,1,2355886487259,0,1,7,3787468624780,47,5])) ++ (([1,2349555363253,0,2,39,31655620030,15,4734335780975,55,5,1,17151075903,0,2,39,11693677056780,23,4734335780975,63,6,1,10819951897,0,3,55,37986744036,47,14032412468136,31,5681202937170,73,3,1,5034028125859,-15597149812356,1,9,-4312043521827,75,4,1,2429644814860,0,2,73,10417533243996,11,-5749391362436] ++ [77,4,1,7274287405648,-15597149812356,2,73,-8961037119156,13,-5749391362436,79,5,1,4733770360057,0,3,77,12702585227955,75,-11520627725985,15,-7186739203045,93,5,1,4935551994292,-15597149812356,2,77,11693677056780,29,-7186739203045,95,6,1,2395034948701,0,3,93,15243102273546,79,14032412468136,31,-8624087043654,111,6,1,3786903203862]) ++ ([0,2,79,5681202937170,47,-8624087043654,127,7,1,1448167792506,0,3,111,16371147879492,95,6628070093365,63,-10061434884263,203,5,1,981477022354,0,1,75,7240838962530,207,6,1,3285602567551,0,2,203,-13824753271182,79,8689006755036,223,7,1,946867156195,0,2,207,16371147879492,95,10137174547542,239,7] ++ [1,2338735411356,0,2,207,6628070093365,111,10137174547542,255,8,1,0,0,3,239,18709883290848,223,7574937249560,127,11585342340048])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,73,75,77,79,93,95,111,127,203,207,223,239,255],31,255,-18385833747771,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2821606161435,-15597149812356,9780367805986,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,73,75,77,79,93,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3603011409256,-15597149812356,13947561612627,[(0, -781405247821)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,73,75,77,79,93,95,111,127,203,207,223,239,255]⟩] [⟨2,217222850436,0,7175984494987,[(0, 2604383310999)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,998628098257,0,8738794990629,[(2, -1562810495642),(1, 5208766621998)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5843270689045,-15597149812356,23272722762993,[(1, -4480518559578)],[5,7,13,15,21,23,29,31,39,47,55,63,77,79,93,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3302753643454,0,15651171626220,[(5, 7621551136773),(3, -6912376635591)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3596680285250,-15597149812356,17495435201944,[(1, 12662248012)],[9,11,13,15,29,31,47,63,73,75,77,79,93,95,111,127,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,992296974251,0,9682285268947,[(9, 7813149932997),(3, 18993372018)],[11,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5836939565039,-15597149812356,29060855632099,[(9, -6720777839367),(5, 18993372018)],[13,15,29,31,47,63,77,79,93,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3296422519448,0,18898787449735,[(13, 10162068182364),(11, -9216502180788),(7, 25324496024)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3504535277689,-15597149812356,16458298163160,[(5, 7016206234068)],[21,23,29,31,55,63,93,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,964018232098,0,6296229980796,[(21, 10162068182364),(7, 9354941645424)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,3498204153683,-15597149812356,19907695620910,[(21, 25324496024),(13, 9354941645424)],[29,31,63,93,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,957687108092,0,7205110392955,[(29, 12702585227955),(23, 31655620030),(15, 11693677056780)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,2355886487259,0,13255571256601,[(7, 3787468624780)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,2349555363253,0,15556319923921,[(39, 31655620030),(15, 4734335780975)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,17151075903,0,1561894199821,[(39, 11693677056780),(23, 4734335780975)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,10819951897,0,1523907455785,[(55, 37986744036),(47, 14032412468136),(31, 5681202937170)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨18,5034028125859,-15597149812356,27779704064396,[(9, -4312043521827)],[73,75,77,79,93,95,111,127,203,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,2429644814860,0,17362170820400,[(73, 10417533243996),(11, -5749391362436)],[75,79,95,111,127,203,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,7274287405648,-15597149812356,44447109493193,[(73, -8961037119156),(13, -5749391362436)],[77,79,93,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,4733770360057,0,31744524265238,[(77, 12702585227955),(75, -11520627725985),(15, -7186739203045)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨22,4935551994292,-15597149812356,32955214070648,[(77, 11693677056780),(29, -7186739203045)],[93,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,2395034948701,0,17712111797102,[(93, 15243102273546),(79, 14032412468136),(31, -8624087043654)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,3786903203862,0,27956490219540,[(79, 5681202937170),(47, -8624087043654)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,1448167792506,0,11585342340048,[(111, 16371147879492),(95, 6628070093365),(63, -10061434884263)],[127,255]⟩]) (HAppend.hAppend (List.replicate 75 (default : Site)) [⟨26,981477022354,0,10121331857870,[(75, 7240838962530)],[203,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,3285602567551,0,23946085129052,[(203, -13824753271182),(79, 8689006755036)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,946867156195,0,7574937249560,[(207, 16371147879492),(95, 10137174547542)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,2338735411356,0,18709883290848,[(207, 6628070093365),(111, 10137174547542)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(239, 18709883290848),(223, 7574937249560),(127, 11585342340048)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,73,75,77,79,93,95,111,127,203,207,223,239]⟩
def initial : Sparse.Cells := [(30, 195, 876884277131962),(29, 45, -546018137754217),(28, 55, -147961098408692),(27, 19, -361220034447390),(26, 4, -43940078639154),(25, 95, -788310305823649),(24, 26, -574297973316854),(23, 36, -462731157383162),(22, 6, -220893106500794),(21, 15, -392316044049048),(20, 3, -140222008320602),(19, 4, -72903434489274),(18, 1, -39063770081763),(17, 33, -83514192170886),(16, 7, -35331264025060),(15, 11, -172335015845162),(14, 3, -49791287121247),(13, 15, -115688400715962),(12, 3, -94191911741397),(11, 4, -39558351198053),(10, 1, -32228701133458),(9, 8, -160513381831805),(8, 2, -80698418394811),(7, 3, -42606173376555),(6, 1, -34751726559936),(5, 3, -61153692995587),(4, 1, -39244907367526),(3, 2, -31302733306008),(2, 1, -15781450436772),(1, 1, -34764388807948),(0, 1, -33982983560127)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,54,[]⟩,⟨3,34,[]⟩]
def batchB002 : List Choice := [⟨5,68,[]⟩,⟨7,10,[]⟩]
def batchB004 : List Choice := [⟨9,25,[]⟩,⟨11,1,[]⟩,⟨13,9,[]⟩,⟨15,0,[]⟩,⟨21,42,[]⟩,⟨23,12,[]⟩]
def batchB010 : List Choice := [⟨29,6,[]⟩,⟨31,2,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,1,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 batchB010))⟩
end NOTTKernel.R03423

namespace NOTTKernel.R03423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03423

namespace NOTTKernel.R03423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03423

namespace NOTTKernel.R03423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03423

namespace NOTTKernel.R03423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03423

namespace NOTTKernel.R03423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03423

namespace NOTTKernel.R03423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03423

namespace NOTTKernel.R03423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03423

namespace NOTTKernel.R03423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 passB010))
end NOTTKernel.R03423

namespace NOTTKernel.R03423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,9,75],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03423
