import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,13],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001331686818,[],[[57957259665500000,0,1,2],[166058914073600000,0,2,3],[223107098613100000,0,3,4],[282955988575100000,0,4,5],[250058503723700000,0,5,6],[256688593990000000,1,5],[1733339760390000000,1,6],[1902409740000000,1,0],[1902409740000000,1,1],[1902409740000000,1,2],[1902409740000000,1,3],[1902409740000000,1,4]]⟩
def wire : List Int := (([7,2,-4912861828738,30,0,0,0,199954040308,0,0,1,1,0,199763799334,0,1,0,190240974,2,1,1,199763799334,0,1,0,190240974,3,2,1,199573558360,0,2,2,380481948,1,380481948,5,2,1,199573558360,0,1,1,579953078603,7,3,1,199383317386] ++ ([0,2,5,570722922,3,570722922,9,2,1,199573558360,0,1,1,1660969622684,11,3,1,199383317386,0,2,9,570722922,3,1661159863658,13,3,1,199383317386,0,2,9,580143319577,5,570722922,15,4,1,199193076412,0,3,13,760963896,11,760963896,7,760963896,18,2] ++ [1,199573558360,0,1,2,2231451468079,19,3,1,199383317386,0,2,18,570722922,3,2231641709053,23,4,1,199193076412,0,2,19,760963896,7,2231831950027,27,4,1,199193076412,0,2,19,1661350104632,11,760963896,31,5,1,199002835438,0,3,27,951204870,23,951204870,15,951204870])) ++ (([34,2,1,174094939935,0,1,2,2880897604549,35,3,1,173904698961,0,2,34,570722922,3,2906566463948,39,4,1,173714457987,0,2,35,760963896,7,2932235323347,43,4,1,173714457987,0,2,35,1661350104632,11,2932235323347,47,5,1,173524217013,0,3,43,951204870,39,951204870] ++ [15,2957904182746,50,3,1,173904698961,0,2,34,2231641709053,18,77006578197,51,4,1,173714457987,0,3,50,760963896,35,2231831950027,19,102675437596,55,5,1,173524217013,0,3,51,951204870,39,2232022191001,23,128344296995,59,5,1,173524217013,0,3,51,1661540345606,43,951204870,27,128344296995]) ++ ([63,6,1,173333976039,0,4,59,1141445844,55,1141445844,47,1141445844,31,154013156394,77,4,1,26049341347,0,1,13,3193920941393,79,5,1,25859100373,0,2,77,951204870,15,3367254917432,95,6,1,25668859399,0,2,79,1141445844,31,3540588893471,111,6,1,190240974,0,2] ++ [79,2983573042145,47,1040003856234,127,7,1,0,0,3,111,1331686818,95,179682015793,63,1213337832273])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,77,79,95,111,127],30,127,-4912861828738,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,199954040308,0,1370204603277,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,77,79,95,111,127]⟩] (HAppend.hAppend [⟨1,199763799334,0,1370014362303,[(0, 190240974)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,77,79,95,111,127]⟩] [⟨2,199763799334,0,1370014362303,[(0, 190240974)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,79,95,111,127]⟩])) (HAppend.hAppend [⟨3,199573558360,0,1369633880355,[(2, 380481948),(1, 380481948)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,199573558360,0,1369633880355,[(1, 579953078603)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,199383317386,0,1369063157433,[(5, 570722922),(3, 570722922)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,199573558360,0,1344155261930,[(1, 1660969622684)],[9,11,13,15,27,31,43,47,59,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,199383317386,0,1343584539008,[(9, 570722922),(3, 1661159863658)],[11,15,27,31,43,47,59,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,199383317386,0,1369063157433,[(9, 580143319577),(5, 570722922)],[13,15,31,47,63,77,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,199193076412,0,1368302193537,[(13, 760963896),(11, 760963896),(7, 760963896)],[15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,199573558360,0,1293198025080,[(2, 2231451468079)],[18,19,23,27,31,50,51,55,59,63,95,127]⟩] [⟨11,199383317386,0,1318105920583,[(18, 570722922),(3, 2231641709053)],[19,23,27,31,51,55,59,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,199193076412,0,1342823575112,[(19, 760963896),(7, 2231831950027)],[23,31,55,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,199193076412,0,1342823575112,[(19, 1661350104632),(11, 760963896)],[27,31,59,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,199002835438,0,1367350988667,[(27, 951204870),(23, 951204870),(15, 951204870)],[31,63,95,127]⟩] (List.replicate 2 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,174094939935,0,1043618434740,[(2, 2880897604549)],[34,35,39,43,47,50,51,55,59,63,111,127]⟩] (HAppend.hAppend [⟨16,173904698961,0,1043047711818,[(34, 570722922),(3, 2906566463948)],[35,39,43,47,51,55,59,63,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,173714457987,0,1042286747922,[(35, 760963896),(7, 2932235323347)],[39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,173714457987,0,1042286747922,[(35, 1661350104632),(11, 2932235323347)],[43,47,59,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,173524217013,0,1041335543052,[(43, 951204870),(39, 951204870),(15, 2957904182746)],[47,63,111,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,173904698961,0,1216191446883,[(34, 2231641709053),(18, 77006578197)],[50,51,55,59,63,127]⟩] [⟨21,173714457987,0,1215430482987,[(50, 760963896),(35, 2231831950027),(19, 102675437596)],[51,55,59,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,173524217013,0,1214479278117,[(51, 951204870),(39, 2232022191001),(23, 128344296995)],[55,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,173524217013,0,1214479278117,[(51, 1661540345606),(43, 951204870),(27, 128344296995)],[59,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,173333976039,0,1213337832273,[(59, 1141445844),(55, 1141445844),(47, 1141445844),(31, 154013156394)],[63,127]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨25,26049341347,0,181774666507,[(13, 3193920941393)],[77,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,25859100373,0,180823461637,[(77, 951204870),(15, 3367254917432)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,25668859399,0,179682015793,[(79, 1141445844),(31, 3540588893471)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,190240974,0,1331686818,[(79, 2983573042145),(47, 1040003856234)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(111, 1331686818),(95, 179682015793),(63, 1213337832273)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,77,79,95,111]⟩
def initial : Sparse.Cells := [(29, 140, 25801252480829),(28, 30, 25406788447735),(27, 30, 7044324915624),(26, 10, -4582523798835),(25, 2, -615864548956),(24, 80, -109147298542700),(23, 20, -10240105381014),(22, 20, -22213104127245),(21, 8, -9483902459307),(20, 2, -2404345815650),(19, 20, -20646495299560),(18, 6, -2015289986566),(17, 6, -11399252234327),(16, 3, -6042652544029),(15, 1, -2031773983215),(14, 20, -59196343613401),(13, 6, -12809008711179),(12, 6, -15499758000547),(11, 3, -8041948190289),(10, 1, -2681220119685),(9, 8, -30906600999075),(8, 2, -7003706431742),(7, 3, -9753393726474),(6, 1, -3251701965080),(5, 3, -14155588552027),(4, 1, -4332718509161),(3, 2, -9824582211632),(2, 1, -4912671587764),(1, 1, -4912671587764),(0, 1, -4912861828738)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [118,128,129]
def batchB000 : List Choice := [⟨2,130,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,71,[62,69,70]⟩]
def hB002P00000_1 : List Nat := [1,32,40,42,45,55,59,64,66,67,70,72,90]
def hB002P00000_2 : List Nat := [102,103,105,107,110,112,115,117,123,127,130,132,134,140,142,143,145,147,152,154,155,156,162,164,165,167,168,169]
def batchB002 : List Choice := [⟨5,170,(HAppend.hAppend hB002P00000_1 hB002P00000_2)⟩]
def batchB003 : List Choice := [⟨7,72,[1,15,17,23,24,28,34,38,41,43,47,53,55,56,58,60,65,67,68,69]⟩]
def batchB004 : List Choice := [⟨9,48,[40]⟩,⟨11,23,[14]⟩]
def batchB006 : List Choice := [⟨13,48,[1,9,13,16,18,22,26,29,32,33,35,37,40]⟩,⟨15,19,[6,7,9,11,14,16]⟩]
def batchB008 : List Choice := [⟨18,28,[]⟩,⟨19,18,[]⟩,⟨23,17,[1,4,7,9,11,13,16]⟩,⟨27,6,[]⟩,⟨31,6,[1,3,5]⟩,⟨34,8,[]⟩,⟨35,4,[]⟩]
def batchB015 : List Choice := [⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨77,18,[1,2,10,14,15]⟩,⟨79,5,[1,2]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB006) (HAppend.hAppend batchB008 batchB015)))⟩
end NOTTKernel.R01841

namespace NOTTKernel.R01841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01841

namespace NOTTKernel.R01841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01841

namespace NOTTKernel.R01841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01841

namespace NOTTKernel.R01841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 24, 73574548192146021620815812706472513430201670190139202103235364142484031215205445771680170550224665937310009174448594151421871261004177630905649928630367353227271554153871345468578348347728056691096431486181137011657777322434057510501541246910519794555536062130097455831300736292858404725304390198292551714681854137426393384424511121678087586746522449171963845733510614738796635520673331611785925666299198332568523249026036845464002078180474872364466646640260972939690808454153701495448425017451100569764379270680142631897025038486929929927903893348990123925752195770768123458039293234607070404105329726175733768603522730997351718048191412224399271386249295711083472921237077902871748752438205875576464731701874680644627244776444385014065619783563876251858397328323740752810151332099641473592907300893)] 14 881091864629032164877395022698415180195305474)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 12, 66468738024280906585309995892528386615695225109856094281756108477215855390575848176788717695514040884132405256489977082649563362146390412265552879185768983648061164921098676668114219951743966304393546474106471634351505420013824048043546847472144509201555249051265405654623991575442284127011494156646499455837542834044044996043520113308021598454160752116837474451425576162396451766360358201816875037)] 8 8315129947627053064951826),(Sparse.frame 127 [(1125899906842624, 24, 73574548192146021620815812706472513430201670190139202103235364142484031215205445771680170550224665937310009174448594151421871261004177630905649928630367353227271554153871345468578348347728056691096431486181137011657777322434057510501541246910519794555536062130097455831300736292858404725304390198292551714681854137426393384424511121678087586746522449171963845733510614738796635520673331611785925666299198332568523249026036845464002078180474872364466646640260972939690808454153701495448425017451100569764379270680142631897025038486929929927903893348990123925752195770768123458039293234607070404105329726175733768603522730997351718048191412224399271386249295711083472921237077902871748752438205875576464731701874680644627244776444385014065619783563876251858397328323740752810151332099641473592907300893)] 8 11941021422376258180790291)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 130 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 34 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01841

namespace NOTTKernel.R01841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R01841

namespace NOTTKernel.R01841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01841

namespace NOTTKernel.R01841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 15, 12043525302694065313297920604755391275640700894700162528864519257314348462099296950140390000641154287533287758275509656217497100613139023402596270386804059538126513373852426355489351496486624727684535306237239137998218273761160240806670879576173530006333639204772338148723864456445591010437117802830290480044083331983274163702137681671127739061969759321319373274362782820389540198325787613933193772178318480306131790303001850846108965818668222385147013517125885477222906316049255511777684159545409565)] 12 210118014996566191398050462406507771909)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 10, 250516373952117579904308243723270919641093034520037844412618116363541048439209072075067557436432952423477712922101361362683739667102161535182620032693300245968981261449418852201173754049661504891715993925002227525297093133940513734177282503401847066861262991862301029585474888105105403579828316697773437384139556517426380076999770141)] 6 2847630104186648591),(Sparse.frame 127 [(1125899906842624, 15, 12043525302694065313297920604755391275640700894700162528864519257314348462099296950140390000641154287533287758275509656217497100613139023402596270386804059538126513373852426355489351496486624727684535306237239137998218273761160240806670879576173530006333639204772338148723864456445591010437117802830290480044083331983274163702137681671127739061969759321319373274362782820389540198325787613933193772178318480306131790303001850846108965818668222385147013517125885477222906316049255511777684159545409565)] 9 24460956337461968813795883023)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 :=
  Sparse.segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 hB002P00000_2 [] 170 :=
  Sparse.segment view sB002P00000_1 96 hB002P00000_2 [] 74 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01841

namespace NOTTKernel.R01841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R01841

namespace NOTTKernel.R01841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01841

namespace NOTTKernel.R01841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01841

namespace NOTTKernel.R01841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01841

namespace NOTTKernel.R01841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01841

namespace NOTTKernel.R01841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01841

namespace NOTTKernel.R01841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB006) (Sparse.both passB008 passB015)))
end NOTTKernel.R01841

namespace NOTTKernel.R01841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,13],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01841
