import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,13,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002741884545,[],[[149457143512700000,0,1,2],[290855975828000000,0,2,3],[243097802756800000,0,3,4],[185992693877900000,0,4,5],[117512055670600000,0,5,6],[1311860191090000000,1,7],[3427355680000000,1,0],[3427355680000000,1,1],[3427355680000000,1,2],[3427355680000000,1,3],[3427355680000000,1,4],[3427355680000000,1,5],[3427355680000000,1,6]]⟩
def wire : List Int := (([8,2,-4534098183658,28,0,0,0,133585168085,0,0,1,1,0,133242432517,0,1,0,342735568,2,1,1,133242432517,0,1,0,342735568,3,2,1,132899696949,0,2,2,685471136,1,685471136,5,2,1,132899696949,0,1,1,1495256906263,7,3,1,132556961381] ++ ([0,2,5,1028206704,3,1028206704,9,2,1,132899696949,0,1,1,2909245229416,11,3,1,132556961381,0,2,9,1028206704,3,2909587964984,13,3,1,132556961381,0,2,9,1495599641831,5,1028206704,15,4,1,132214225813,0,3,13,1370942272,11,1370942272,7,1370942272,19,3] ++ [1,132556961381,0,1,3,2432006234272,23,4,1,132214225813,0,2,19,1370942272,7,2432348969840,27,4,1,132214225813,0,2,19,2909930700552,11,1370942272,31,5,1,131871490245,0,3,27,1713677840,23,1713677840,15,1713677840,37,3,1,132556961381,0,1,5,1860955145483,39,4])) ++ ([1,132214225813,0,2,37,1370942272,7,1861297881051,45,4,1,132214225813,0,2,37,1370942272,13,1861297881051,47,5,1,131871490245,0,3,45,1713677840,39,1713677840,15,1861640616619,55,5,1,131871490245,0,2,39,2432691705408,23,1713677840,63,6,1,131528754677,0,3,55,2056413408] ++ ([47,2056413408,31,2056413408,77,4,1,132214225813,0,1,13,1176491498978,79,5,1,131871490245,0,2,77,1713677840,15,1176834234546,95,6,1,131528754677,0,2,79,2056413408,31,1177176970114,109,5,1,131871490245,0,2,77,1861640616619,45,1713677840,111,6,1,131528754677,0,3] ++ [109,2056413408,79,1861983352187,47,2056413408,127,7,1,131186019109,0,3,111,2399148976,95,2399148976,63,2399148976,239,7,1,342735568,0,1,111,918302133763,255,8,1,0,0,2,239,2741884544,127,1049488152872])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,77,79,95,109,111,127,239,255],28,255,-4534098183658,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,133585168085,0,1059084748776,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,77,79,95,109,111,127,239,255]⟩] (HAppend.hAppend [⟨1,133242432517,0,1058742013208,[(0, 342735568)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,77,79,95,109,111,127,239,255]⟩] [⟨2,133242432517,0,1058742013208,[(0, 342735568)],[2,3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend [⟨3,132899696949,0,1058056542072,[(2, 685471136),(1, 685471136)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,132899696949,0,1058056542072,[(1, 1495256906263)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,132556961381,0,1057028335368,[(5, 1028206704),(3, 1028206704)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,132899696949,0,1058056542072,[(1, 2909245229416)],[9,11,13,15,27,31,45,47,63,77,79,95,109,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,132556961381,0,1057028335368,[(9, 1028206704),(3, 2909587964984)],[11,15,27,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,132556961381,0,1057028335368,[(9, 1495599641831),(5, 1028206704)],[13,15,31,45,47,63,77,79,95,109,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,132214225813,0,1055657393096,[(13, 1370942272),(11, 1370942272),(7, 1370942272)],[15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,132556961381,0,1057028335368,[(3, 2432006234272)],[19,23,27,31,55,63,95,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,132214225813,0,1055657393096,[(19, 1370942272),(7, 2432348969840)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,132214225813,0,1055657393096,[(19, 2909930700552),(11, 1370942272)],[27,31,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,131871490245,0,1053943715256,[(27, 1713677840),(23, 1713677840),(15, 1713677840)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,132556961381,0,926185051827,[(5, 1860955145483)],[37,39,45,47,55,63,109,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,132214225813,0,924814109555,[(37, 1370942272),(7, 1861297881051)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨16,132214225813,0,924814109555,[(37, 1370942272),(13, 1861297881051)],[45,47,63,109,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,131871490245,0,923100431715,[(45, 1713677840),(39, 1713677840),(15, 1861640616619)],[47,63,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,131871490245,0,1053943715256,[(39, 2432691705408),(23, 1713677840)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,131528754677,0,1051887301848,[(55, 2056413408),(47, 2056413408),(31, 2056413408)],[63,127,255]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨20,132214225813,0,1055657393096,[(13, 1176491498978)],[77,79,95,109,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,131871490245,0,1053943715256,[(77, 1713677840),(15, 1176834234546)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,131528754677,0,1051887301848,[(79, 2056413408),(31, 1177176970114)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨23,131871490245,0,923100431715,[(77, 1861640616619),(45, 1713677840)],[109,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,131528754677,0,921044018307,[(109, 2056413408),(79, 1861983352187),(47, 2056413408)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,131186019109,0,1049488152872,[(111, 2399148976),(95, 2399148976),(63, 2399148976)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨26,342735568,0,2741884544,[(111, 918302133763)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 2741884544),(127, 1049488152872)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,77,79,95,109,111,127,239]⟩
def initial : Sparse.Cells := [(27, 130, 49195340243607),(26, 30, 23446299686478),(25, 100, -79282031266391),(24, 30, -4102764326412),(23, 5, 2295066748812),(22, 28, -22662019315633),(21, 10, -11522709967285),(20, 2, -813397914010),(19, 42, -52757162521946),(18, 9, -6958390042633),(17, 15, -13536082897969),(16, 3, -619957603936),(15, 4, -7693832686542),(14, 1, -1177543396344),(13, 18, -32349058944480),(12, 5, -3248599293354),(11, 5, -9003892566923),(10, 2, -4202127485364),(9, 8, -20127413285323),(8, 2, -3166380911966),(7, 3, -4870446035910),(6, 1, -1624510218674),(5, 3, -12101553875623),(4, 1, -3038498541827),(3, 2, -9066139953908),(2, 1, -4533755448090),(1, 1, -4533755448090),(0, 1, -4534098183658)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,164,[]⟩]
def batchB001 : List Choice := [⟨3,92,[]⟩]
def batchB002 : List Choice := [⟨5,66,[]⟩]
def batchB003 : List Choice := [⟨7,43,[]⟩,⟨9,23,[]⟩,⟨11,17,[]⟩]
def batchB006 : List Choice := [⟨13,13,[]⟩,⟨15,9,[]⟩,⟨19,13,[]⟩,⟨23,10,[]⟩,⟨27,3,[]⟩,⟨31,4,[]⟩,⟨37,2,[]⟩,⟨39,4,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB006)))⟩
end NOTTKernel.R02333

namespace NOTTKernel.R02333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02333

namespace NOTTKernel.R02333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02333

namespace NOTTKernel.R02333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02333

namespace NOTTKernel.R02333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 19, 582497918325307767666202154520530700333926987874926830377352518134099479473369757550368111083675264864981564531626603507118783810146194217772414823157972215367572540221503765604736801484744635044366431433073916831942412371288441133327315876196618532244108771836163605192797240538647918731307936213593155553740058886423506862395727119307919415422779019777951706431398633735113218901652294305185959851270401350204910251120936717374822394835330215298497130845393427073452239951408145780241935159700879860372724621778309563733740670760701514162463054535608386858762823826596418865790216979970779728629205282157152348642574051366749167643)] 14 881222586243929673275183774789403056143341570)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 18, 698484290129668087978068736964284096592392845766070045782332616609893391820903605967179403592587360594375828677900599792107225827354967675241435717348402915285773388149633416233043732478204789433092968551133994232708617564911533637337040649070856432548770056291505943213469958852906384964172508816967581572321531981063039366102183541975479307303534186634762569759361179209270314411370923042269733675646090635694029498696851928343550062897902815946536541057581117873030629036874677552582231299644541474947291852698921563153432974443676065256077640940710684866218512361548895528594292553488682307507365226049563)] 6 2847383744862566431),(Sparse.frame 127 [(1125899906842624, 19, 582497918325307767666202154520530700333926987874926830377352518134099479473369757550368111083675264864981564531626603507118783810146194217772414823157972215367572540221503765604736801484744635044366431433073916831942412371288441133327315876196618532244108771836163605192797240538647918731307936213593155553740058886423506862395727119307919415422779019777951706431398633735113218901652294305185959851270401350204910251120936717374822394835330215298497130845393427073452239951408145780241935159700879860372724621778309563733740670760701514162463054535608386858762823826596418865790216979970779728629205282157152348642574051366749167643)] 12 210099836884481828993602698991156353031)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 164 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 68 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02333

namespace NOTTKernel.R02333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02333

namespace NOTTKernel.R02333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02333

namespace NOTTKernel.R02333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02333

namespace NOTTKernel.R02333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02333

namespace NOTTKernel.R02333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02333

namespace NOTTKernel.R02333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB006)))
end NOTTKernel.R02333

namespace NOTTKernel.R02333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,13,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02333
