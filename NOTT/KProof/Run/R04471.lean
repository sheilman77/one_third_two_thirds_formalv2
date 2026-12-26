import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,11,175],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008558769538,[],[[817234528000900000,0,6,7],[19212430297400000,3,5,6,5],[19212430297400000,3,6,7,7],[14443570884370000000,1,8],[9509743930000000,1,0],[9509743930000000,1,1],[9509743930000000,1,2],[9509743930000000,1,3],[9509743930000000,1,4],[9509743930000000,1,5],[9509743930000000,1,6],[9509743930000000,1,7]]⟩
def wire : List Int := (([9,2,-17565548561313,33,0,0,0,1451964883579,0,0,1,1,0,1451013909186,0,1,0,950974393,2,1,1,1451013909186,0,1,0,950974393,3,2,1,1467930494970,0,2,2,-33833171568,1,-33833171568,5,2,1,1450062934793,0,1,1,1901948786,7,3,1,1466979520577] ++ ([0,2,5,-50749757352,3,2852923179,9,2,1,1450062934793,0,1,1,1901948786,11,3,1,1484847080754,0,2,9,-104352437883,3,-50749757352,13,3,1,1449111960400,0,2,9,2852923179,5,2852923179,15,4,1,1483896106361,0,3,13,-139136583844,11,3803897572,7,-67666343136,23,4] ++ [1,1466028546184,0,1,7,3803897572,31,5,1,1482945131968,0,2,23,-84582928920,15,4754871965,35,3,1,1256987657427,0,1,3,632828512629,39,4,1,1256036683034,0,2,35,3803897572,7,843771350172,43,4,1,1273904243211,0,2,35,-67666343136,11,843771350172,47,5,1,1272953268818])) ++ (([0,3,43,4754871965,39,-84582928920,15,1054714187715,55,5,1,1255085708641,0,2,39,4754871965,23,1054714187715,63,6,1,1272002294425,0,3,55,-101499514704,47,5705846358,31,1265657025258,87,5,1,1465077571791,0,1,23,4754871965,95,6,1,1481994157575,0,2,87,-101499514704,31,5705846358] ++ [119,6,1,1254134734248,0,2,87,1265657025258,55,5705846358,127,7,1,1271051320032,0,3,119,-118416100488,95,1476599862801,63,6656820751,139,4,1,1658152849159,0,1,11,7479122206389,143,5,1,1657201874766,0,2,139,4754871965,15,7305816437984,159,6,1,1656250900373,0,2,143,5705846358]) ++ ([31,7132510669579,171,5,1,1447210011616,0,2,139,1054714187715,43,7305816437984,175,6,1,1446259037223,0,3,171,5705846358,143,1265657025258,47,7132510669579,191,7,1,1445308062830,0,3,175,6656820751,159,1476599862801,63,6959204901174,223,7,1,1655299925980,0,2,159,6656820751,95,-1213140378835,255,8] ++ [1,1444357088437,0,3,223,1687542700344,191,7607795144,127,-1386446147240,431,7,1,1901948786,0,1,175,10110499619059,447,8,1,950974393,0,2,431,7607795144,191,11554856707496,511,9,1,0,0,2,447,8558769537,255,12999213795933])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,139,143,159,171,175,191,223,255,431,447,511],33,511,-17565548561313,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1451964883579,0,12108562479554,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,139,143,159,171,175,191,223,255,431,447,511]⟩] (HAppend.hAppend [⟨1,1451013909186,0,12107611505161,[(0, 950974393)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,139,143,159,171,175,191,223,255,431,447,511]⟩] [⟨2,1451013909186,0,12107611505161,[(0, 950974393)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,139,143,159,171,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1467930494970,0,12141444676729,[(2, -33833171568),(1, -33833171568)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,139,143,159,171,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1450062934793,0,12297833859348,[(1, 1901948786)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,1466979520577,0,12348583616700,[(5, -50749757352),(3, 2852923179)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1450062934793,0,12369304100056,[(1, 1901948786)],[9,11,13,15,31,43,47,63,95,127,139,143,159,171,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1484847080754,0,12473656537939,[(9, -104352437883),(3, -50749757352)],[11,15,31,43,47,63,95,127,139,143,159,171,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1449111960400,0,12540707919673,[(9, 2852923179),(5, 2852923179)],[13,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1483896106361,0,12679844503517,[(13, -139136583844),(11, 3803897572),(7, -67666343136)],[15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,1466028546184,0,12554771582278,[(7, 3803897572)],[23,31,55,63,87,95,119,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,1482945131968,0,12885081494702,[(23, -84582928920),(15, 4754871965)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,1256987657427,0,11508616164100,[(3, 632828512629)],[35,39,43,47,55,63,119,127,171,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,1256036683034,0,11504812266528,[(35, 3803897572),(7, 843771350172)],[39,47,55,63,119,127,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,1273904243211,0,11629885187767,[(35, -67666343136),(11, 843771350172)],[43,47,63,127,171,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,1272953268818,0,11625130315802,[(43, 4754871965),(39, -84582928920),(15, 1054714187715)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,1255085708641,0,11500057394563,[(39, 4754871965),(23, 1054714187715)],[55,63,119,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1272002294425,0,11619424469444,[(55, -101499514704),(47, 5705846358),(31, 1265657025258)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,1465077571791,0,12760008573463,[(23, 4754871965)],[87,95,119,127,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1481994157575,0,13089367511494,[(87, -101499514704),(31, 5705846358)],[95,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,1254134734248,0,11494351548205,[(87, 1265657025258),(55, 5705846358)],[119,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,1271051320032,0,11612767648693,[(119, -118416100488),(95, 1476599862801),(63, 6656820751)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨22,1658152849159,0,11187086217813,[(11, 7479122206389)],[139,143,159,171,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,1657201874766,0,11392323208998,[(139, 4754871965),(15, 7305816437984)],[143,159,175,191,223,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,1656250900373,0,13040015339834,[(143, 5705846358),(31, 7132510669579)],[159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨25,1447210011616,0,10132372030098,[(139, 1054714187715),(43, 7305816437984)],[171,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,1446259037223,0,10126666183740,[(171, 5705846358),(143, 1265657025258),(47, 7132510669579)],[175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1445308062830,0,11563415477033,[(175, 6656820751),(159, 1476599862801),(63, 6959204901174)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,1655299925980,0,14686756496277,[(159, 6656820751),(95, -1213140378835)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,1444357088437,0,12999213795933,[(223, 1687542700344),(191, 7607795144),(127, -1386446147240)],[255,511]⟩]) (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨30,1901948786,0,16166564681,[(175, 10110499619059)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,950974393,0,8558769537,[(431, 7607795144),(191, 11554856707496)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨32,0,0,0,[(447, 8558769537),(255, 12999213795933)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,139,143,159,171,175,191,223,255,431,447]⟩
def initial : Sparse.Cells := [(32, 327, 303814107726713),(31, 133, 230751878575290),(30, 37, 25660800720338),(29, 194, -2449923563608000),(28, 36, -493501505625420),(27, 96, -904456654484992),(26, 37, -348427685184845),(25, 8, -75335449970636),(24, 22, -229274876094066),(23, 11, -113426802476854),(22, 3, -30528042488530),(21, 62, -1027487627914916),(20, 11, -182738463073435),(19, 14, -247389114284186),(18, 3, -52778924757493),(17, 37, -616976173898928),(16, 8, -133802156162580),(15, 18, -302018498838479),(14, 5, -84500632235171),(13, 5, -84196883712162),(12, 2, -33931204491718),(11, 11, -194368455292519),(10, 3, -52793189373388),(9, 8, -141359556108091),(8, 2, -35119685429910),(7, 3, -52965409107697),(6, 1, -17562695638134),(5, 3, -52804601066104),(4, 1, -17562695638134),(3, 2, -35196861516976),(2, 1, -17564597586920),(1, 1, -17564597586920),(0, 1, -17565548561313)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,113,[]⟩]
def batchB001 : List Choice := [⟨3,95,[]⟩]
def batchB002 : List Choice := [⟨5,78,[]⟩]
def batchB003 : List Choice := [⟨7,55,[]⟩]
def batchB004 : List Choice := [⟨9,52,[]⟩,⟨11,33,[]⟩]
def batchB006 : List Choice := [⟨13,27,[]⟩,⟨15,19,[]⟩,⟨23,24,[]⟩,⟨31,8,[]⟩]
def batchB010 : List Choice := [⟨35,35,[]⟩,⟨39,19,[]⟩,⟨43,11,[]⟩,⟨47,6,[]⟩,⟨55,8,[]⟩,⟨63,2,[]⟩,⟨87,4,[]⟩,⟨95,2,[]⟩]
def batchB018 : List Choice := [⟨119,2,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB006) (HAppend.hAppend batchB010 batchB018)))⟩
end NOTTKernel.R04471

namespace NOTTKernel.R04471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04471

namespace NOTTKernel.R04471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04471

namespace NOTTKernel.R04471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04471

namespace NOTTKernel.R04471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 28, 693741511829729033234511949758971032631408200560898571416431290353686668376845622872101076733798460563342108121198529800343003980056954127689145286709567869366050558831944152400269847440484965434475245666133014274758603761762791217351360791208357006888580498487737476645194427917047649730989264163715383124032738665765568949802300653898030240526618727530103132932956373095321581684432649099188688992949808642813214203403401267008216144968050279377563633298596221624867697897769931259069172352653122414909633204070152276267243673187650298370841017219950855701631699409662440870019275108885343308883115804693809089880653430271732465405417874591049882045848519971048965300896061331410785258037175312056121021099250268099306700323706837421291751674359841138335902571939786003609913729397506424011435684545499255659361076911697452460003711557768513230654373728522516368028170430353057825964125776863090657191941357354874622523570961128286267679115406056344643192685381780908828926965836263348757003229236584582886042087456)] 17 12169750924244867371628973072062853013114299096558999554)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(72057594037927936, 11, 111222112268250334265786972760839912866251160262033125524668757141575638978299038214837429486376333050421778901219508865090952811443514471139261096931399352396818245593528069889039203040839337628635925759024610915413113841146345719404141288579177680814565133429637416117454142953028771158047804221597899167943771483731936296270070946467695314661148164953383816088559441894609117546562259247084405879095328)] 3 532805679),(Sparse.frame 127 [(36028797018963968, 28, 693741511829729033234511949758971032631408200560898571416431290353686668376845622872101076733798460563342108121198529800343003980056954127689145286709567869366050558831944152400269847440484965434475245666133014274758603761762791217351360791208357006888580498487737476645194427917047649730989264163715383124032738665765568949802300653898030240526618727530103132932956373095321581684432649099188688992949808642813214203403401267008216144968050279377563633298596221624867697897769931259069172352653122414909633204070152276267243673187650298370841017219950855701631699409662440870019275108885343308883115804693809089880653430271732465405417874591049882045848519971048965300896061331410785258037175312056121021099250268099306700323706837421291751674359841138335902571939786003609913729397506424011435684545499255659361076911697452460003711557768513230654373728522516368028170430353057825964125776863090657191941357354874622523570961128286267679115406056344643192685381780908828926965836263348757003229236584582886042087456)] 7 9375235088294971815983)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 113 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 17 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R04471

namespace NOTTKernel.R04471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R04471

namespace NOTTKernel.R04471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04471

namespace NOTTKernel.R04471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04471

namespace NOTTKernel.R04471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04471

namespace NOTTKernel.R04471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04471

namespace NOTTKernel.R04471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04471

namespace NOTTKernel.R04471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04471

namespace NOTTKernel.R04471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04471

namespace NOTTKernel.R04471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB006) (Sparse.both passB010 passB018)))
end NOTTKernel.R04471

namespace NOTTKernel.R04471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,11,175],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04471
