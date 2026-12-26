import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,31,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002940381530,[],[[421165970738700000,0,3,4],[279138221770800000,0,6,7],[164306086845900000,0,7,8],[59740907568300000,4,1,2],[15907905507900000,4,7,8],[29870453784150000000,26,8,20,177],[3267090590000000,1,0],[3267090590000000,1,1],[3267090590000000,1,2],[3267090590000000,1,3],[3267090590000000,1,4],[3267090590000000,1,5],[3267090590000000,1,6],[3267090590000000,1,7],[3267090590000000,1,8]]⟩
def wire : List Int := (([9,4,-7896777424491,28,0,0,0,643840837920,0,0,1,1,1,687005509571,0,1,0,-43164671651,2,1,1,2613672469,0,1,0,641227165451,3,2,1,45778344120,0,2,2,-86329343302,1,1282454330902,5,2,1,1240596495486,0,1,1,-1107181971830,7,3,1,599369330035] ++ ([0,2,5,1923681496353,3,-1660772957745,9,2,1,686678800512,0,1,1,653418118,11,3,1,45451635061,0,2,9,1923681496353,3,980127177,13,3,1,1240269786427,0,2,9,-1660772957745,5,980127177,15,4,1,599042620976,0,3,13,2564908661804,11,-2214363943660,7,1306836236,23,4] ++ [1,599042620976,0,1,7,4212966543623,31,5,1,610296867127,0,2,23,-56271230755,15,-56271230755,39,4,1,599042620976,0,1,7,1306836236,47,5,1,598715911917,0,2,39,1633545295,15,1633545295,55,5,1,598715911917,0,2,39,4213293252682,23,1633545295,63,6,1,621551113278])) ++ ([0,3,55,-137011208166,47,-137011208166,31,-67525476906,87,5,1,598715911917,0,1,23,1633545295,95,6,1,609970158068,0,2,87,-67525476906,31,1960254354,119,6,1,598389202858,0,2,87,1960254354,55,1960254354,127,7,1,621224404219,0,3,119,-159846409527,95,-78779723057,63,2286963413] ++ ([159,6,1,439310147780,0,1,31,3817302533790,191,7,1,450564393931,0,2,159,-78779723057,63,3988289253137,223,7,1,438983438721,0,2,159,2286963413,95,1196907035429,255,8,1,450237684872,0,3,223,-90033969208,191,2613672472,127,1367893754776,319,7,1,171313428406,0,1,63,4794724662563] ++ [383,8,1,170986719347,0,2,319,2613672472,127,5244962347435,447,8,1,326709059,0,2,319,4159275972484,191,3601901478976,511,9,1,0,0,3,447,2940381531,383,1538880474123,255,4052139163848])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,319,383,447,511],28,511,-7896777424491,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,643840837920,0,3446215259334,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,319,383,447,511]⟩] (HAppend.hAppend [⟨1,687005509571,0,4173771768087,[(0, -43164671651)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,319,383,447,511]⟩] [⟨2,2613672469,0,2804988093883,[(0, 641227165451)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,319,383,447,511]⟩])) (HAppend.hAppend [⟨3,45778344120,0,2891317437185,[(2, -86329343302),(1, 1282454330902)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1240596495486,0,7029689586257,[(1, -1107181971830)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,599369330035,0,5106008089904,[(5, 1923681496353),(3, -1660772957745)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,686678800512,0,4814018806361,[(1, 653418118)],[9,11,13,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,45451635061,0,2890337310008,[(9, 1923681496353),(3, 980127177)],[11,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1240269786427,0,7669609915472,[(9, -1660772957745),(5, 980127177)],[13,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,599042620976,0,5104701253668,[(13, 2564908661804),(11, -2214363943660),(7, 1306836236)],[15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,599042620976,0,5093120298458,[(7, 4212966543623)],[23,31,55,63,87,95,119,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,610296867127,0,5160972484423,[(23, -56271230755),(15, -56271230755)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,599042620976,0,5286942219166,[(7, 1306836236)],[39,47,55,63,119,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,598715911917,0,5285308673871,[(39, 1633545295),(15, 1633545295)],[47,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,598715911917,0,5262146763451,[(39, 4213293252682),(23, 1633545295)],[55,63,119,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,621551113278,0,5422319882037,[(55, -137011208166),(47, -137011208166),(31, -67525476906)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨16,598715911917,0,5091486753163,[(23, 1633545295)],[87,95,119,127,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,609970158068,0,5159012230069,[(87, -67525476906),(31, 1960254354)],[95,127,223,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,598389202858,0,5260186509097,[(87, 1960254354),(55, 1960254354)],[119,127,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,621224404219,0,5420032918624,[(119, -159846409527),(95, -78779723057),(63, 2286963413)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,439310147780,0,3526062137450,[(31, 3817302533790)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,450564393931,0,3604841860507,[(159, -78779723057),(63, 3988289253137)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,438983438721,0,3962105194640,[(159, 2286963413),(95, 1196907035429)],[223,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,450237684872,0,4052139163848,[(223, -90033969208),(191, 2613672472),(127, 1367893754776)],[255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,171313428406,0,1541494146595,[(63, 4794724662563)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,170986719347,0,1538880474123,[(319, 2613672472),(127, 5244962347435)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,326709059,0,2940381531,[(319, 4159275972484),(191, 3601901478976)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 2940381531),(383, 1538880474123),(255, 4052139163848)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,319,383,447]⟩
def initial : Sparse.Cells := [(27, 261, 82379787569045),(26, 67, 81452960940008),(25, 79, -110553603955469),(24, 28, -58493556968399),(23, 115, -476284136276308),(22, 25, -107284125229412),(21, 39, -116987367001209),(20, 11, -35047041615255),(19, 51, -319626309535471),(18, 9, -35384024474625),(17, 14, -89018938707706),(16, 3, -11800555587937),(15, 28, -192745847520163),(14, 6, -23601111175874),(13, 11, -89035396072556),(12, 3, -24440435345983),(11, 11, -77037369486945),(10, 3, -11805456223822),(9, 8, -64612929724818),(8, 2, -18646205576564),(7, 3, -20013014294899),(6, 1, -7939288678024),(5, 3, -24444355854691),(4, 1, -9047124067972),(3, 2, -13999367367582),(2, 1, -7255550259040),(1, 1, -7939942096142),(0, 1, -7896777424491)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,91,[]⟩]
def batchB001 : List Choice := [⟨2,114,[]⟩]
def batchB002 : List Choice := [⟨3,63,[]⟩]
def batchB003 : List Choice := [⟨5,33,[]⟩,⟨7,21,[]⟩]
def batchB005 : List Choice := [⟨9,52,[]⟩,⟨11,33,[]⟩]
def batchB007 : List Choice := [⟨13,27,[]⟩,⟨15,20,[]⟩,⟨23,6,[]⟩,⟨31,5,[]⟩,⟨39,7,[]⟩,⟨47,4,[]⟩,⟨55,2,[]⟩,⟨63,3,[]⟩,⟨87,3,[]⟩,⟨95,3,[]⟩,⟨119,0,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def batchB022 : List Choice := [⟨255,0,[]⟩,⟨319,1,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB005) (HAppend.hAppend batchB007 batchB022)))⟩
end NOTTKernel.R01147

namespace NOTTKernel.R01147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01147

namespace NOTTKernel.R01147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01147

namespace NOTTKernel.R01147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01147

namespace NOTTKernel.R01147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01147

namespace NOTTKernel.R01147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 23, 1899644950799810855324341124724972534167435961978865954929648481728178180911943234334834534111553884433802862847347525571558633051686578395763111355831781673138289718594617039803489818972209423944076006036379141138342118319638610825665054529244104510073629914897368884263196681756134992136287568188368092353034829920540648036182562145077012579102764872123450985506653883669019637516590124729983990598823809916103387884972766984981581651408317811468659109240734455369751800022168791029621715140706411028755813835085939120929223327886633842169264076140770156484675938026900348801924560145108662951197314541858698018582694495243016106468741776751073093065225114909005684657373913715615966887421804560126745861818217106728384682392182872794484457927751443831397015930768466787447632657646976646798039142308380699)] 16 14921910208597235377278245635780264983994647751694338)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(18014398509481984, 14, 4363859149023626028190198053436957604400041943345581511609492669791051181403783124944634645371491664963225954894820939231083980507447672844473812952781389979608222201569187234846736830303727307989709818037644157657958493157724991469097532968921997451580087418706371024233099933300930739684204057596206017428926266425193295385853287077487404894315363155970761415980966001799325626455196763079185904788448938166089580823896010321651038932068588934371625618676385964341996434728993225477643378214961179)] 7 23542622767073833580559),(Sparse.frame 127 [(9007199254740992, 23, 1899644950799810855324341124724972534167435961978865954929648481728178180911943234334834534111553884433802862847347525571558633051686578395763111355831781673138289718594617039803489818972209423944076006036379141138342118319638610825665054529244104510073629914897368884263196681756134992136287568188368092353034829920540648036182562145077012579102764872123450985506653883669019637516590124729983990598823809916103387884972766984981581651408317811468659109240734455369751800022168791029621715140706411028755813835085939120929223327886633842169264076140770156484675938026900348801924560145108662951197314541858698018582694495243016106468741776751073093065225114909005684657373913715615966887421804560126745861818217106728384682392182872794484457927751443831397015930768466787447632657646976646798039142308380699)] 11 414166207124345580528008859849127959)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 114 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 18 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01147

namespace NOTTKernel.R01147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01147

namespace NOTTKernel.R01147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01147

namespace NOTTKernel.R01147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01147

namespace NOTTKernel.R01147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01147

namespace NOTTKernel.R01147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01147

namespace NOTTKernel.R01147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB022 : batchB022.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01147

namespace NOTTKernel.R01147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB005) (Sparse.both passB007 passB022)))
end NOTTKernel.R01147

namespace NOTTKernel.R01147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,31,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01147
