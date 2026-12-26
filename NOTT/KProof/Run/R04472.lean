import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,11,191],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008616852575,[],[[836125397188000000,0,6,7],[9099438307200000,3,5,6,5],[8475631806200000,4,6,7],[14639527550490000000,1,8],[9574280640000000,1,0],[9574280640000000,1,1],[9574280640000000,1,2],[9574280640000000,1,3],[9574280640000000,1,4],[9574280640000000,1,5],[9574280640000000,1,6],[9574280640000000,1,7]]⟩
def wire : List Int := (([9,2,-17928440378715,32,0,0,0,1471612179558,0,0,1,1,0,1470654751494,0,1,0,957428064,2,1,1,1470654751494,0,1,0,957428064,3,2,1,1478159801056,0,2,2,-15010099124,1,-15010099124,5,2,1,1469697323430,0,1,1,1914856128,7,3,1,1477202372992] ++ ([0,2,5,-22515148686,3,2872284192,9,2,1,1469697323430,0,1,1,1914856128,11,3,1,1483372632947,0,2,9,-41025928551,3,-15638495673,13,3,1,1468739895366,0,2,9,2872284192,5,2872284192,15,4,1,1482415204883,0,3,13,-54701238068,11,3829712256,7,-20851327564,23,4] ++ [1,1482415204883,0,1,7,-20851327564,31,5,1,1487628036774,0,2,23,-26064159455,15,-26064159455,35,3,1,1377745512295,0,1,3,301242866283,39,4,1,1376788084231,0,2,35,3829712256,7,401657155044,43,4,1,1382958344186,0,2,35,-20851327564,11,401657155044,47,5,1,1382000916122])) ++ (([0,3,43,4787140320,39,-26064159455,15,502071443805,55,5,1,1382000916122,0,2,39,-26064159455,23,502071443805,63,6,1,1387213748013,0,3,55,-31276991346,47,-31276991346,31,602485732566,87,5,1,1481525581875,0,1,23,4448115040,95,6,1,1486738413766,0,2,87,-31276991346,31,5337738048] ++ [119,6,1,1381111293114,0,2,87,602485732566,55,5337738048,127,7,1,1386324125005,0,3,119,-36489823237,95,702900021327,63,6227361056,139,4,1,1561001262991,0,1,11,8050739451704,143,5,1,1560043834927,0,2,139,4787140320,15,7973110821660,159,6,1,1565256666818,0,2,143,-31276991346]) ++ ([31,7895482191616,171,5,1,1460586974230,0,2,139,502071443805,43,7973110821660,175,6,1,1459629546166,0,3,171,5744568384,143,602485732566,47,7895482191616,191,7,1,1464842378057,0,3,175,-36489823237,159,702900021327,63,7817853561572,223,7,1,1564367043810,0,2,159,6227361056,95,-543400410308,255,8] ++ [1,1463952755049,0,3,223,803314310088,191,7116984064,127,-621029040352,447,8,1,889623008,0,1,191,11711622040392,511,9,1,0,0,2,447,8006607072,255,13175574795441])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,139,143,159,171,175,191,223,255,447,511],32,511,-17928440378715,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1471612179558,0,12788349417924,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,139,143,159,171,175,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,1470654751494,0,12787391989860,[(0, 957428064)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,139,143,159,171,175,191,223,255,447,511]⟩] [⟨2,1470654751494,0,12787391989860,[(0, 957428064)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,139,143,159,171,175,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1478159801056,0,12802402088984,[(2, -15010099124),(1, -15010099124)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,139,143,159,171,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1469697323430,0,12876471516803,[(1, 1914856128)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,1477202372992,0,12898986665489,[(5, -22515148686),(3, 2872284192)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1469697323430,0,12894914491612,[(1, 1914856128)],[9,11,13,15,31,43,47,63,95,127,139,143,159,171,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1483372632947,0,12935940420163,[(9, -41025928551),(3, -15638495673)],[11,15,31,43,47,63,95,127,139,143,159,171,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1468739895366,0,12976866330536,[(9, 2872284192),(5, 2872284192)],[13,15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1482415204883,0,13031567568604,[(13, -54701238068),(11, 3829712256),(7, -20851327564)],[15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1482415204883,0,13025465113705,[(7, -20851327564)],[23,31,55,63,87,95,119,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1487628036774,0,13163258848711,[(23, -26064159455),(15, -26064159455)],[31,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1377745512295,0,12501159222701,[(3, 301242866283)],[35,39,43,47,55,63,119,127,171,175,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1376788084231,0,12497329510445,[(35, 3829712256),(7, 401657155044)],[39,47,55,63,119,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,1382958344186,0,12534283265119,[(35, -20851327564),(11, 401657155044)],[43,47,63,127,171,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,1382000916122,0,12529496124799,[(43, 4787140320),(39, -26064159455),(15, 502071443805)],[47,63,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1382000916122,0,12523393669900,[(39, -26064159455),(23, 502071443805)],[55,63,119,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1387213748013,0,12560773116145,[(55, -31276991346),(47, -31276991346),(31, 602485732566)],[63,127,191,255,447,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,1481525581875,0,13120541664418,[(23, 4448115040)],[87,95,119,127,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,1486738413766,0,13257445776416,[(87, -31276991346),(31, 5337738048)],[95,127,223,255,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1381111293114,0,12518055931852,[(87, 602485732566),(55, 5337738048)],[119,127,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,1386324125005,0,12554545755089,[(119, -36489823237),(95, 702900021327),(63, 6227361056)],[127,255,511]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,1561001262991,0,12190954836416,[(11, 8050739451704)],[139,143,159,171,175,191,223,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨23,1560043834927,0,12285624556793,[(139, 4787140320),(15, 7973110821660)],[143,159,175,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,1565256666818,0,12422528668791,[(143, -31276991346),(31, 7895482191616)],[159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨25,1460586974230,0,11688883392611,[(139, 502071443805),(43, 7973110821660)],[171,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,1459629546166,0,11683138824227,[(171, 5744568384),(143, 602485732566),(47, 7895482191616)],[175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1464842378057,0,11719628647464,[(175, -36489823237),(159, 702900021327),(63, 7817853561572)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,1564367043810,0,13978889105529,[(159, 6227361056),(95, -543400410308)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,1463952755049,0,13175574795441,[(223, 803314310088),(191, 7116984064),(127, -621029040352)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨30,889623008,0,8006607072,[(191, 11711622040392)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,0,0,0,[(447, 8006607072),(255, 13175574795441)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,139,143,159,171,175,191,223,255,447]⟩
def initial : Sparse.Cells := [(31, 290, 271617138613194),(30, 96, 205539825267490),(29, 194, -2490752831248762),(28, 36, -480308679145530),(27, 96, -918775890610142),(26, 37, -352921548830359),(25, 8, -76360958990093),(24, 22, -221033799734854),(23, 11, -109647431595685),(22, 3, -29730638758858),(21, 62, -1082767006624578),(20, 11, -192437554784507),(19, 14, -251804275609596),(18, 3, -53876534411947),(17, 37, -648194800832518),(16, 8, -140411179474642),(15, 18, -315705137298967),(14, 5, -88002088670950),(13, 5, -87897194251715),(12, 2, -35282500366984),(11, 11, -197892625342139),(10, 3, -53889878757067),(9, 8, -143716040831067),(8, 2, -35845391620662),(7, 3, -53882857113970),(6, 1, -17925568094523),(5, 3, -53827324774375),(4, 1, -17925568094523),(3, 2, -35884986099550),(2, 1, -17927482950651),(1, 1, -17927482950651),(0, 1, -17928440378715)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,113,[]⟩]
def batchB001 : List Choice := [⟨3,95,[]⟩]
def batchB002 : List Choice := [⟨5,75,[]⟩]
def batchB003 : List Choice := [⟨7,52,[]⟩]
def batchB004 : List Choice := [⟨9,52,[]⟩,⟨11,33,[]⟩]
def batchB006 : List Choice := [⟨13,24,[]⟩,⟨15,16,[]⟩,⟨23,16,[]⟩,⟨31,4,[]⟩]
def batchB010 : List Choice := [⟨35,33,[]⟩,⟨39,16,[]⟩,⟨43,11,[]⟩,⟨47,3,[]⟩,⟨55,8,[]⟩,⟨63,2,[]⟩,⟨87,4,[]⟩,⟨95,2,[]⟩,⟨119,2,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨171,0,[]⟩]
def batchB024 : List Choice := [⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB006) (HAppend.hAppend batchB010 batchB024)))⟩
end NOTTKernel.R04472

namespace NOTTKernel.R04472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04472

namespace NOTTKernel.R04472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04472

namespace NOTTKernel.R04472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04472

namespace NOTTKernel.R04472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 27, 266515335499083332190631542748926406930776399046181411608562797540186103731754140697138007864282131867986215829697604691817922367205555269920234214096764575812170783715861321579042083849522620042774475232778883470078167554109924331089834195295476699224471181595518105554069309763928212617946018164484561364161032739322244435876240649461390853865630242122344816975073184693230611685144736444362848002109001440548183072034876102102772612222987437597806518954068298479540201581989467741557994687535416226244634022165510794824824833377459378501731405118470199360319710995589168830054277532753064220746000661257385468069158032589313606907401572727232764470269761672688392703782921195500603997184012741037552376593454036831647153451338004586758618353073734253156023474452857957033429955692677159380456173579152556200752538240717656725775344297496870730110464546591637160837930758981711258048860705630926104598143244986903012751045532416691838551504460004170779645754894282487973219762207)] 17 12169750924244867371628973072062853013114299096558999554)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(72057594037927936, 10, 11354656142427394427703469635923419674388422940274709699944925300558251865344294351405275349031614887476989093965643463688428568034751801670994570994424637434803372644476091341422669059228334336842671275427081653402331131605704440889817657999089882150724889343358377635811770632197302721802918439300964362848134814056394262885889820881636145151988927996716100858486815)] 3 532805679),(Sparse.frame 127 [(36028797018963968, 27, 266515335499083332190631542748926406930776399046181411608562797540186103731754140697138007864282131867986215829697604691817922367205555269920234214096764575812170783715861321579042083849522620042774475232778883470078167554109924331089834195295476699224471181595518105554069309763928212617946018164484561364161032739322244435876240649461390853865630242122344816975073184693230611685144736444362848002109001440548183072034876102102772612222987437597806518954068298479540201581989467741557994687535416226244634022165510794824824833377459378501731405118470199360319710995589168830054277532753064220746000661257385468069158032589313606907401572727232764470269761672688392703782921195500603997184012741037552376593454036831647153451338004586758618353073734253156023474452857957033429955692677159380456173579152556200752538240717656725775344297496870730110464546591637160837930758981711258048860705630926104598143244986903012751045532416691838551504460004170779645754894282487973219762207)] 7 9375235088294971815983)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 113 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 17 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R04472

namespace NOTTKernel.R04472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R04472

namespace NOTTKernel.R04472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04472

namespace NOTTKernel.R04472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04472

namespace NOTTKernel.R04472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04472

namespace NOTTKernel.R04472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04472

namespace NOTTKernel.R04472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04472

namespace NOTTKernel.R04472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04472

namespace NOTTKernel.R04472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB024 : batchB024.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04472

namespace NOTTKernel.R04472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB006) (Sparse.both passB010 passB024)))
end NOTTKernel.R04472

namespace NOTTKernel.R04472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,11,191],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04472
