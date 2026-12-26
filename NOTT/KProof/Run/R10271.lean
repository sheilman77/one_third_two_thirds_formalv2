import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004274939159,[],[[822953143727600000,0,3,4],[20731078661800000,0,6,7],[621982118420000,7,5,6],[5793964773400000,4,6,7],[6160003751530000,7,7,8],[4135097706880000000,32,8,200,1849,9245,3],[4749932400000000,1,0],[4749932400000000,1,1],[4749932400000000,1,2],[4749932400000000,1,3],[4749932400000000,1,4],[4749932400000000,1,5],[4749932400000000,1,6],[4749932400000000,1,7],[4749932400000000,1,8]]⟩
def wire : List Int := (([9,7,-10239883944936,30,0,0,0,831294480533,0,0,1,1,0,830819487293,0,1,0,474993240,2,1,0,830819487293,0,1,0,474993240,3,2,1,830344494053,0,2,2,949986480,1,949986480,5,2,1,830344494053,0,1,1,949986480,7,3,1,829869500813] ++ ([0,2,5,1424979720,3,1424979720,15,4,1,849071879482,0,1,7,-76809514676,23,4,1,986719407174,0,1,7,7602131811832,31,5,1,1005921785843,0,2,23,-96011893345,15,-784249531805,47,5,1,770939308847,0,1,15,390662853175,63,6,1,927789215208,0,2,47,-941099438166] ++ [31,468795423810,79,5,1,848637443995,0,1,15,2172177435,95,6,1,1005487350356,0,2,79,-941099438166,31,2606612922,111,6,1,770504873360,0,2,79,468795423810,47,2606612922,127,7,1,927354779721,0,3,111,-1097949344527,95,546927994445,63,3041048409,151,5,1,270858786916,0,1])) ++ (([23,3786613887908,159,6,1,290061165585,0,2,151,-115214272014,31,4502474508166,191,7,1,211928594950,0,2,159,546927994445,63,5218335128424,223,7,1,289626730098,0,2,159,3041048409,95,5011024341806,255,8,1,211494159463,0,3,223,625060565080,191,3475483896,127,5726884962064,279,5,1,775225247711] ++ [0,1,23,1057470797315,287,6,1,794427626380,0,2,279,-115214272014,31,1268964956778,319,7,1,716295055745,0,2,287,546927994445,63,1480459116241,351,7,1,793993190893,0,2,287,3041048409,95,1480459116241,383,8,1,715860620258,0,3,351,625060565080,319,3475483896,127,1691953275704,407,6]) ++ ([1,59364627453,0,2,279,4502474508166,151,1268964956778,415,7,1,78567006122,0,3,407,-134416650683,287,5218335128424,159,1480459116241,447,8,1,434435487,0,3,415,625060565080,319,5934195748682,191,1691953275704,479,8,1,78132570635,0,3,415,3475483896,351,5726884962064,223,1691953275704,511,9,1,0] ++ [0,4,479,703193135715,447,3909919383,383,6442745582322,255,1903447435167])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,279,287,319,351,383,407,415,447,479,511],30,511,-10239883944936,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,831294480533,0,5753695021829,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,279,287,319,351,383,407,415,447,479,511]⟩] (HAppend.hAppend [⟨1,830819487293,0,5753220028589,[(0, 474993240)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,279,287,319,351,383,407,415,447,479,511]⟩] [⟨2,830819487293,0,5753220028589,[(0, 474993240)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,279,287,319,351,383,407,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,830344494053,0,5752270042109,[(2, 949986480),(1, 949986480)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,279,287,319,351,383,407,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,830344494053,0,5752270042109,[(1, 949986480)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,279,287,319,351,383,407,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,829869500813,0,5750845062389,[(5, 1424979720),(3, 1424979720)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,279,287,319,351,383,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,849071879482,0,5827654577065,[(7, -76809514676)],[15,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,986719407174,0,5550132678466,[(7, 7602131811832)],[23,31,63,95,127,151,159,191,223,255,279,287,319,351,383,407,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,1005921785843,0,6611904108870,[(23, -96011893345),(15, -784249531805)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,770939308847,0,5973098885345,[(15, 390662853175)],[47,63,111,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,927789215208,0,6914198323511,[(47, -941099438166),(31, 468795423810)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,848637443995,0,6465071315059,[(15, 2172177435)],[79,95,111,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1005487350356,0,7406170753225,[(79, -941099438166),(31, 2606612922)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,770504873360,0,6532383052704,[(79, 468795423810),(47, 2606612922)],[111,127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,927354779721,0,7630332397231,[(111, -1097949344527),(95, 546927994445),(63, 3041048409)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨15,270858786916,0,1763518790558,[(23, 3786613887908)],[151,159,191,223,255,407,415,447,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,290061165585,0,2109429600704,[(151, -115214272014),(31, 4502474508166)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,211928594950,0,1695863195087,[(159, 546927994445),(63, 5218335128424)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,289626730098,0,2395146411419,[(159, 3041048409),(95, 5011024341806)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,211494159463,0,1903447435167,[(223, 625060565080),(191, 3475483896),(127, 5726884962064)],[255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,775225247711,0,4997028341946,[(23, 1057470797315)],[279,287,319,351,383,407,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,794427626380,0,5847305612887,[(279, -115214272014),(31, 1268964956778)],[287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,716295055745,0,5938105668065,[(287, 546927994445),(63, 1480459116241)],[319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,793993190893,0,6430078097779,[(287, 3041048409),(95, 1480459116241)],[351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,715860620258,0,6442745582322,[(351, 625060565080),(319, 3475483896),(127, 1691953275704)],[383,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨25,59364627453,0,494553833780,[(279, 4502474508166),(151, 1268964956778)],[407,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,78567006122,0,628970484463,[(407, -134416650683),(287, 5218335128424),(159, 1480459116241)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,434435487,0,3909919383,[(415, 625060565080),(319, 5934195748682),(191, 1691953275704)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,78132570635,0,703193135715,[(415, 3475483896),(351, 5726884962064),(223, 1691953275704)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 703193135715),(447, 3909919383),(383, 6442745582322),(255, 1903447435167)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,279,287,319,351,383,407,415,447,479]⟩
def initial : Sparse.Cells := [(29, 240, 135314866356150),(28, 60, 16533308943945),(27, 60, 54763916944791),(26, 24, 25205957283753),(25, 6, 16037159408517),(24, 60, -348305714330196),(23, 18, -100829360921664),(22, 18, -91971773514792),(21, 9, -38951168501379),(20, 3, -4732294129047),(19, 60, -130874409557610),(18, 18, -41465787311472),(17, 18, -30742402825038),(16, 9, -11362681921272),(15, 3, 3455135142732),(14, 24, -207425107392204),(13, 6, -59290349799006),(12, 9, -75229693902135),(11, 3, -30935013968211),(10, 9, -71267089009587),(9, 3, -29769541940991),(8, 6, -41487021296958),(7, 3, -7904706520992),(6, 3, -30941530500516),(5, 3, -30711101956488),(4, 1, -10238458965216),(3, 2, -20476917930432),(2, 1, -10239408951696),(1, 1, -10239408951696),(0, 1, -10239883944936)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,27,[]⟩,⟨5,26,[]⟩,⟨7,19,[]⟩,⟨15,18,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]
def batchB006 : List Choice := [⟨47,8,[5,7]⟩,⟨63,1,[]⟩,⟨79,6,[]⟩,⟨95,0,[]⟩,⟨111,4,[3]⟩,⟨127,2,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,1,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R10271

namespace NOTTKernel.R10271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10271

namespace NOTTKernel.R10271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10271

namespace NOTTKernel.R10271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10271

namespace NOTTKernel.R10271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10271

namespace NOTTKernel.R10271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10271

namespace NOTTKernel.R10271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R10271

namespace NOTTKernel.R10271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10271
