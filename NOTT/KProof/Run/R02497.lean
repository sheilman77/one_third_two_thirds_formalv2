import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02497
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,31,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001397102840,[],[[200717107023800000,0,1,2],[389342295107000000,0,2,3],[387213097436100000,0,3,4],[4727175921900000,0,5,6],[1801778829670000000,1,7],[1746378550000000,1,0],[1746378550000000,1,1],[1746378550000000,1,2],[1746378550000000,1,3],[1746378550000000,1,4],[1746378550000000,1,5],[1746378550000000,1,6]]⟩
def wire : List Int := (([8,2,-4969950323999,24,0,0,0,181400347952,0,0,1,1,0,181225710097,0,1,0,174637855,2,1,1,181225710097,0,1,0,174637855,3,2,1,181051072242,0,2,2,349275710,1,349275710,5,2,1,181051072242,0,1,1,2007520345948,7,3,1,180876434387] ++ [0,2,5,523913565,3,523913565,9,2,1,181051072242,0,1,1,3893772226780,11,3,1,180876434387,0,2,9,523913565,3,3893946864635,13,3,1,180876434387,0,2,9,2007694983803,5,523913565,15,4,1,180701796532,0,3,13,698551420,11,698551420,7,698551420,19,3]) ++ ([1,180876434387,0,1,3,3872654887926,23,4,1,180701796532,0,2,19,698551420,7,3872829525781,27,4,1,180701796532,0,2,19,3894121502490,11,698551420,31,5,1,180527158677,0,3,27,873189275,23,873189275,15,873189275,37,3,1,180876434387,0,1,5,523913565,39,4] ++ ([1,180701796532,0,2,37,698551420,7,698551420,45,4,1,180701796532,0,2,37,698551420,13,698551420,47,5,1,180527158677,0,3,45,873189275,39,873189275,15,873189275,55,5,1,180527158677,0,2,39,3873004163636,23,873189275,63,6,1,180352520822,0,3,55,1047827130] ++ [47,1047827130,31,1047827130,95,6,1,180352520822,0,1,31,48319586349,127,7,1,180177882967,0,2,95,1222464985,63,1222464985,223,7,1,174637855,0,1,95,1261245180769,255,8,1,0,0,2,223,1397102840,127,1441423063736])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,95,127,223,255],24,255,-4969950323999,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,181400347952,0,1313581437783,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,95,127,223,255]⟩] [⟨1,181225710097,0,1313406799928,[(0, 174637855)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,181225710097,0,1313406799928,[(0, 174637855)],[2,3,7,11,15,19,23,27,31,39,47,55,63,95,127,223,255]⟩] (HAppend.hAppend [⟨3,181051072242,0,1313057524218,[(2, 349275710),(1, 349275710)],[3,7,11,15,19,23,27,31,39,47,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,181051072242,0,1313057524218,[(1, 2007520345948)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,180876434387,0,1312533610653,[(5, 523913565),(3, 523913565)],[7,15,23,31,39,47,55,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,181051072242,0,1313057524218,[(1, 3893772226780)],[9,11,13,15,27,31,45,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,180876434387,0,1312533610653,[(9, 523913565),(3, 3893946864635)],[11,15,27,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,180876434387,0,1312533610653,[(9, 2007694983803),(5, 523913565)],[13,15,31,45,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,180701796532,0,1311835059233,[(13, 698551420),(11, 698551420),(7, 698551420)],[15,31,47,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,180876434387,0,1312533610653,[(3, 3872654887926)],[19,23,27,31,55,63,95,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,180701796532,0,1311835059233,[(19, 698551420),(7, 3872829525781)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,180701796532,0,1311835059233,[(19, 3894121502490),(11, 698551420)],[27,31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,180527158677,0,1310961869958,[(27, 873189275),(23, 873189275),(15, 873189275)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,180876434387,0,1445265096546,[(5, 523913565)],[37,39,45,47,55,63,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,180701796532,0,1444566545126,[(37, 698551420),(7, 698551420)],[39,47,55,63,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,180701796532,0,1444566545126,[(37, 698551420),(13, 698551420)],[45,47,63,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,180527158677,0,1443693355851,[(45, 873189275),(39, 873189275),(15, 873189275)],[47,63,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,180527158677,0,1443693355851,[(39, 3873004163636),(23, 873189275)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,180352520822,0,1442645528721,[(55, 1047827130),(47, 1047827130),(31, 1047827130)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,180352520822,0,1262642283609,[(31, 48319586349)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,180177882967,0,1441423063736,[(95, 1222464985),(63, 1222464985)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨22,174637855,0,1397102840,[(95, 1261245180769)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 1397102840),(127, 1441423063736)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,95,127,223]⟩
def initial : Sparse.Cells := [(23, 78, 10536405975218),(22, 18, 4334619858101),(21, 60, -80308745558163),(20, 18, -18367793395741),(19, 42, -62014300061522),(18, 9, -3835284825603),(17, 15, -38985478025356),(16, 3, -4989675674563),(15, 4, -15858473641320),(14, 1, -2961731426631),(13, 18, -19237545950023),(12, 5, 2370356976827),(11, 5, -3473193785202),(10, 2, -2193543045016),(9, 8, -18150426548598),(8, 2, -2030039902192),(7, 3, -3226438637397),(6, 1, -1076003459364),(5, 3, -12899536420369),(4, 1, -2962255340196),(3, 2, -9938852820868),(2, 1, -4969775686144),(1, 1, -4969775686144),(0, 1, -4969950323999)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,129,[]⟩]
def batchB001 : List Choice := [⟨3,58,[]⟩]
def batchB002 : List Choice := [⟨5,72,[]⟩]
def batchB003 : List Choice := [⟨7,34,[]⟩,⟨9,6,[]⟩,⟨11,3,[]⟩,⟨13,6,[]⟩,⟨15,6,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,17,[]⟩,⟨39,8,[]⟩]
def batchB014 : List Choice := [⟨45,8,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB014)))⟩
end NOTTKernel.R02497

namespace NOTTKernel.R02497
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02497

namespace NOTTKernel.R02497
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02497

namespace NOTTKernel.R02497
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02497

namespace NOTTKernel.R02497
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 17, 94045074478917455178550218308764403023959079171764542484827744988555076253554344827765785033090923060719452456918256322411553217012158854631327708758983190757268174434117292490868297519204865549721326992418273873591179198976623134851244054068358121750306561168414915831110501975656623225434411965235600216070331086033007852500802181072821276986716912493458752932262789366650731820840087828205099298512381010504219714655991149272314220852001978000514906880078073280552064048267022657005881915700627069651180539519605766767260795078975941803308576688862416808238432279)] 7 3469393272918444611586)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 12, 1516029233069289531691714200353418782263617294955318275388688316818500595889439862680285707227912262728844269715530555719440343747955045838919344427371843859078166113782923873524319755679147499952701440370465821626904415247811813014438512168568322552339306535351902349650209432382875460405455581146889891618734891951238935430209489114245598672825832353100764234275912498109574396334425409261747120526000151)] 6 1694039821531510791),(Sparse.frame 127 [(1125899906842624, 17, 94045074478917455178550218308764403023959079171764542484827744988555076253554344827765785033090923060719452456918256322411553217012158854631327708758983190757268174434117292490868297519204865549721326992418273873591179198976623134851244054068358121750306561168414915831110501975656623225434411965235600216070331086033007852500802181072821276986716912493458752932262789366650731820840087828205099298512381010504219714655991149272314220852001978000514906880078073280552064048267022657005881915700627069651180539519605766767260795078975941803308576688862416808238432279)] 4 403890534411)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 129 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 33 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02497

namespace NOTTKernel.R02497
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02497

namespace NOTTKernel.R02497
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02497

namespace NOTTKernel.R02497
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02497

namespace NOTTKernel.R02497
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02497

namespace NOTTKernel.R02497
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02497

namespace NOTTKernel.R02497
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB014)))
end NOTTKernel.R02497

namespace NOTTKernel.R02497
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,31,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02497
