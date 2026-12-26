import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06290
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,11,9],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011449859757,[],[[703853895587000000,0,2,3],[89678870847300000,0,5,6],[42924907356700000,4,1,2],[6113025532820000,7,2,3],[6129382475330000000,1,6],[4128181555260000,7,5,6],[16356942510000000,1,0],[16356942510000000,1,1],[16356942510000000,1,2],[16356942510000000,1,3],[16356942510000000,1,4],[16356942510000000,1,5]]⟩
def wire : List Int := (([7,6,-7311758666489,23,0,0,0,654001745591,0,0,1,1,0,835554633515,0,1,0,-181552887924,2,1,1,191867645218,0,1,0,462134100373,3,2,1,373420533142,0,2,2,-363105775848,1,924268200746,5,2,1,468676877376,0,1,1,733755512278,7,3,1,6542777003] ++ [0,2,5,1386402301119,3,1100633268417,9,2,1,1547827445102,0,1,1,5613993332696,11,3,1,1085693344729,0,2,9,1386402301119,3,4901720521109,13,3,1,1180949688963,0,2,9,1100633268417,5,-2136818434761,15,4,1,718815588590,0,3,13,1848536401492,11,1467511024556,7,-2849091246348,23,4]) ++ ([1,4907082752,0,1,7,6542777004,31,5,1,717179894339,0,2,23,-3561364057935,15,8178471255,43,4,1,568633542397,0,1,11,2068239209328,47,5,1,201755786258,0,2,43,1834388780695,15,2585299011660,63,6,1,200120092007,0,2,47,9814165506,31,3102358813992,73,3,1,1347707353095] ++ ([0,1,9,1497148984494,75,4,1,885573252722,0,2,73,1848536401492,11,1697269076501,77,4,1,980829596956,0,2,73,1467511024556,13,1697269076501,79,5,1,518695496583,0,3,77,2310670501865,75,1834388780695,15,1897389168508,95,6,1,517059802332,0,2,79,9814165506,31,2097509260515,107,5] ++ [1,368513450390,0,2,75,2585299011660,43,1000600460035,111,6,1,1635694251,0,3,107,2201266536834,79,3102358813992,47,1200720552042,127,7,1,0,0,3,111,11449859757,95,3619418616324,63,1400840644049])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,73,75,77,79,95,107,111,127],23,127,-7311758666489,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,654001745591,0,2148039770052,[],[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,73,75,77,79,95,107,111,127]⟩] [⟨1,835554633515,0,2973279646273,[(0, -181552887924)],[1,3,5,7,9,11,13,15,23,31,43,47,63,73,75,77,79,95,107,111,127]⟩]) (HAppend.hAppend [⟨2,191867645218,0,1685905669679,[(0, 462134100373)],[2,3,7,11,15,23,31,43,47,63,75,79,95,107,111,127]⟩] (HAppend.hAppend [⟨3,373420533142,0,2049011445527,[(2, -363105775848),(1, 924268200746)],[3,7,11,15,23,31,43,47,63,75,79,95,107,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,468676877376,0,2334780478229,[(1, 733755512278)],[5,7,13,15,23,31,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6542777003,0,948378177110,[(5, 1386402301119),(3, 1100633268417)],[7,15,23,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1547827445102,0,6501200702941,[(1, 5613993332696)],[9,11,13,15,31,43,47,63,73,75,77,79,95,107,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1085693344729,0,5114798401822,[(9, 1386402301119),(3, 4901720521109)],[11,15,31,43,47,63,75,79,95,107,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1180949688963,0,5646005824951,[(9, 1100633268417),(5, -2136818434761)],[13,15,31,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,718815588590,0,3797469423459,[(13, 1848536401492),(11, 1467511024556),(7, -2849091246348)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4907082752,0,941835400106,[(7, 6542777004)],[23,31,63,95,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,717179894339,0,4503199458041,[(23, -3561364057935),(15, 8178471255)],[31,63,95,127]⟩] (List.replicate 11 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,568633542397,0,3046559192494,[(11, 2068239209328)],[43,47,63,107,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,201755786258,0,1212170411799,[(43, 1834388780695),(15, 2585299011660)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,200120092007,0,1400840644049,[(47, 9814165506),(31, 3102358813992)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨15,1347707353095,0,6646551809743,[(9, 1497148984494)],[73,75,77,79,95,107,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,885573252722,0,4798015408251,[(73, 1848536401492),(11, 1697269076501)],[75,79,95,107,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,980829596956,0,5424479175614,[(73, 1467511024556),(13, 1697269076501)],[77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,518695496583,0,3113808673749,[(77, 2310670501865),(75, 1834388780695),(15, 1897389168508)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,517059802332,0,3619418616324,[(79, 9814165506),(31, 2097509260515)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨20,368513450390,0,2212716396591,[(75, 2585299011660),(43, 1000600460035)],[107,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,1635694251,0,11449859757,[(107, 2201266536834),(79, 3102358813992),(47, 1200720552042)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(111, 11449859757),(95, 3619418616324),(63, 1400840644049)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,43,47,63,73,75,77,79,95,107,111]⟩
def initial : Sparse.Cells := [(22, 81, 139198200076625),(21, 33, 83479746603512),(20, 7, 17163392300479),(19, 26, -41087729850796),(18, 15, -5207210460073),(17, 3, -5195179489861),(16, 4, 2086925819761),(15, 1, -382169237223),(14, 22, -28495040241574),(13, 11, -3628609277074),(12, 3, 1733469053973),(11, 11, -59100333738978),(10, 3, -16934032568801),(9, 8, -31547636766412),(8, 2, -9675059430196),(7, 3, -4471248574011),(6, 1, -1879318221717),(5, 3, -16953660899813),(4, 1, -6759556042135),(3, 2, -13781773695631),(2, 1, -6849624566116),(1, 1, -7493311554413),(0, 1, -7311758666489)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,82,[49,50,64,73,74]⟩]
def batchB001 : List Choice := [⟨3,31,[10,25]⟩]
def hB002P00000_1 : List Nat := [1,2,31,34,36,37,44,47,55,58,62,68,69,72,75,76,78,79,80,91,92,95]
def hB002P00000_2 : List Nat := [103,104,106,108,109,112,118,119,122,125,126,130,131,132,135,138,139,142,143,147]
def batchB002 : List Choice := [⟨5,148,(HAppend.hAppend hB002P00000_1 hB002P00000_2)⟩]
def batchB003 : List Choice := [⟨7,80,[1,2,3,4,11,14,19,20,23,24,27,30,31,34,36,38,39,42,43,46,47,50,51,54,57,58,61,62,63,66,67,70,71,74,75,79]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨23,19,[1,2,3,6,7,10,11,14,15,18]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB008)))⟩
end NOTTKernel.R06290

namespace NOTTKernel.R06290
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06290

namespace NOTTKernel.R06290
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06290

namespace NOTTKernel.R06290
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06290

namespace NOTTKernel.R06290
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06290

namespace NOTTKernel.R06290
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06290

namespace NOTTKernel.R06290
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 13, 2719726913533830162358075327390893873101843981765876795728940730030666334886423344544699460974165693025128990087991144344978994425912128181553703051704904028195204204574670938501211711644639833033321491184622923535305029414430294980930659385549899178796300542501123509364491949576478607809856886462274172002778810191266599903708069254711562947792527725419732977758421467627206719260584691690210825288313648407835484941280651391664150)] 8 9523759934648518916978693)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 10, 147960594418432799336983841724050313650500299813351030485209467238826915378032554923660852020965491321626332018429197278925617624652728297372443170796542798998002423212473667011764405002106440123963059767774542582433397673795723994666229426780793570231150993933079408084995528143759157309744191375979526944094049195495380710714276961959827963926)] 5 1108711577794575),(Sparse.frame 126 [(2251799813685248, 10, 282551451313045998231320097564637408658894796710709472219503769611420046525821003391324410251062675456735523266414212730289157501251582516832046596424238060386706748517420260655002508952612574310476476098472898386048558385912867651579183720939135928827149973438658126404561404966034493672804620968235286614076926284994456859038395846578198)] 5 1108711577794575),(Sparse.frame 127 [(1125899906842624, 13, 2719726913533830162358075327390893873101843981765876795728940730030666334886423344544699460974165693025128990087991144344978994425912128181553703051704904028195204204574670938501211711644639833033321491184622923535305029414430294980930659385549899178796300542501123509364491949576478607809856886462274172002778810191266599903708069254711562947792527725419732977758421467627206719260584691690210825288313648407835484941280651391664150)] 6 2270641311323289613)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 hB002P00000_2 [] 148 :=
  FilterStep.segment view sB002P00000_1 96 hB002P00000_2 [] 52 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06290

namespace NOTTKernel.R06290
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R06290

namespace NOTTKernel.R06290
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06290

namespace NOTTKernel.R06290
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06290

namespace NOTTKernel.R06290
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB008)))
end NOTTKernel.R06290

namespace NOTTKernel.R06290
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,11,9],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06290
