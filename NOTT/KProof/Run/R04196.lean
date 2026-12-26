import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001687867752,[],[[137003648887200000,0,3,4],[482321525127200000,0,4,5],[363111781973900000,0,5,6],[1758414235860000000,1,7],[2109834690000000,1,0],[2109834690000000,1,1],[2109834690000000,1,2],[2109834690000000,1,3],[2109834690000000,1,4],[2109834690000000,1,5],[2109834690000000,1,6]]⟩
def wire : List Int := (([8,2,-4932183956657,23,0,0,0,177318307869,0,0,1,1,0,177107324400,0,1,0,210983469,2,1,1,177107324400,0,1,0,210983469,3,2,1,176896340931,0,2,2,421966938,1,421966938,5,2,1,176896340931,0,1,1,421966938,7,3,1,176685357462] ++ [0,2,5,632950407,3,632950407,9,2,1,176896340931,0,1,1,421966938,11,3,1,176685357462,0,2,9,632950407,3,632950407,13,3,1,176685357462,0,2,9,632950407,5,632950407,15,4,1,176474373993,0,3,13,843933876,11,843933876,7,843933876,23,4]) ++ ([1,176474373993,0,1,7,1370880422748,31,5,1,176263390524,0,2,23,1054917345,15,1054917345,34,2,1,176896340931,0,1,2,4823637218210,35,3,1,176685357462,0,2,34,632950407,3,4823848201679,39,4,1,176474373993,0,2,35,843933876,7,4824059185148,43,4,1,176474373993] ++ ([0,2,35,843933876,11,4824059185148,47,5,1,176263390524,0,3,43,1054917345,39,1054917345,15,4824270168617,55,5,1,176263390524,0,2,39,1371091406217,23,1054917345,63,6,1,176052407055,0,3,55,1265900814,47,1265900814,31,1265900814,95,6,1,176052407055,0,1,31,3632383720553] ++ [127,7,1,175841423586,0,2,95,1476884283,63,1476884283,223,7,1,210983469,0,1,95,1230889965102,255,8,1,0,0,2,223,1687867752,127,1406731388688])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,223,255],23,255,-4932183956657,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,177318307869,0,1412638925820,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,223,255]⟩] [⟨1,177107324400,0,1412427942351,[(0, 210983469)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,177107324400,0,1412427942351,[(0, 210983469)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,223,255]⟩] (HAppend.hAppend [⟨3,176896340931,0,1412005975413,[(2, 421966938),(1, 421966938)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,176896340931,0,1412005975413,[(1, 421966938)],[5,7,13,15,23,31,39,47,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,176685357462,0,1411373025006,[(5, 632950407),(3, 632950407)],[7,15,23,31,39,47,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,176896340931,0,1412005975413,[(1, 421966938)],[9,11,13,15,31,43,47,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,176685357462,0,1411373025006,[(9, 632950407),(3, 632950407)],[11,15,31,43,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,176685357462,0,1411373025006,[(9, 632950407),(5, 632950407)],[13,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,176474373993,0,1410529091130,[(13, 843933876),(11, 843933876),(7, 843933876)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,176474373993,0,1410529091130,[(7, 1370880422748)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,176263390524,0,1409474173785,[(23, 1054917345),(15, 1054917345)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,176896340931,0,1412005975413,[(2, 4823637218210)],[34,35,39,43,47,55,63,127,255]⟩]) (HAppend.hAppend [⟨13,176685357462,0,1411373025006,[(34, 632950407),(3, 4823848201679)],[35,39,43,47,55,63,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,176474373993,0,1410529091130,[(35, 843933876),(7, 4824059185148)],[39,47,55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,176474373993,0,1410529091130,[(35, 843933876),(11, 4824059185148)],[43,47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,176263390524,0,1409474173785,[(43, 1054917345),(39, 1054917345),(15, 4824270168617)],[47,63,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,176263390524,0,1409474173785,[(39, 1371091406217),(23, 1054917345)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,176052407055,0,1408208272971,[(55, 1265900814),(47, 1265900814),(31, 1265900814)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,176052407055,0,1232577832854,[(31, 3632383720553)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,175841423586,0,1406731388688,[(95, 1476884283),(63, 1476884283)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨21,210983469,0,1687867752,[(95, 1230889965102)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(223, 1687867752),(127, 1406731388688)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,223]⟩
def initial : Sparse.Cells := [(22, 62, 9805118613845),(21, 11, 3386908757979),(20, 51, -65343657512494),(19, 11, -10152880858143),(18, 40, -55266097752784),(17, 9, -3091552934118),(16, 20, -2116079067000),(15, 6, -641153224170),(14, 6, -641153224170),(13, 3, -323108413713),(12, 1, -108335754978),(11, 11, -50109101784226),(10, 3, -10680112899285),(9, 8, -39440592975736),(8, 2, -9861836111686),(7, 3, -14792754167529),(6, 1, -4931551006250),(5, 3, -14792754167529),(4, 1, -4931551006250),(3, 2, -9863102012500),(2, 1, -4931972973188),(1, 1, -4931972973188),(0, 1, -4932183956657)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [177]
def batchB000 : List Choice := [⟨2,181,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,78,[74]⟩]
def batchB002 : List Choice := [⟨5,82,[78]⟩]
def batchB003 : List Choice := [⟨7,34,[30]⟩]
def batchB004 : List Choice := [⟨9,78,[69]⟩]
def batchB005 : List Choice := [⟨11,24,[17]⟩,⟨13,27,[21]⟩,⟨15,14,[8]⟩,⟨23,15,[]⟩,⟨31,6,[1]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]
def batchB015 : List Choice := [⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB005 batchB015)))⟩
end NOTTKernel.R04196

namespace NOTTKernel.R04196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04196

namespace NOTTKernel.R04196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04196

namespace NOTTKernel.R04196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04196

namespace NOTTKernel.R04196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 242437501331152458421936194670076080945278703559011804588711482085204428547207463954206855927765186082898912161238824859675940665101896064049750409579610995048786819926192689440736129766318113518578644464381002458351038365402692417504006405457200769566260804411605787086509371334340175903561428752786420977663644682195782564045994258367166940603824303253306077008458083748246209735395790076400153409571472194644902487038105900365155621861259070900587582495662099643510538618742874721884355841697896596293362669344392387542072934854458982817266388478766786181399934741074359428548667886268079058616342)] 7 2288225191448729884674)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(9007199254740992, 16, 6092052607590137116665340885477746102816140183056845475291497104245663209113539777640289859366860639193642387053779067141807344015307617690025980979600367937100978949527366933351633650186849279565366260974604061899850712646778620296955300984246775507884532415755968155326708733638886182448012492096343917064320568324963309618299346433292424122715806202698862735717835943003703635742517145099181447168833255601508351563337409762930826637569981119391409221526508690540386080444927718730550755591814110068220131575807670397976731670)] 4 266384472075),(Sparse.frame 125 [(4503599627370496, 16, 5674557008557195289852823741358106183537258312264709133274597535922727990056000135956053394082565704740291181960843518914653980438996204615767385701977315890282968051708504242202910606412440681955775019415737688452566557953216753603670041809756529548324783449148968488729048427279206026704950322556043217886422781036639010675759510981617113591100271657552925573282917395877902522630572131812411256456442185039628129761072171459771054989314276082178985520951266128417236216797684182275509971158745288461992167603099852822)] 5 545555398809607),(Sparse.frame 126 [(2251799813685248, 16, 8621294520334819629621355704875742160566011035056709906389087237567146021545555640670756451573278111427458053917187123219870528522282023130770609751668488816562718986200471091877876766475998021574830964546200783457170033587225578119260523223479107720410654051460765842299953799589470760099372791321148262402900988574281277724356167764472261330951232224733235528376260858940313103450359766962366813916942896761664056387520828240462724028656706159736809035914384896831698920369381111602443632284393423841553492557966767423711447775393960804374)] 5 545555398809607),(Sparse.frame 127 [(1125899906842624, 18, 242437501331152458421936194670076080945278703559011804588711482085204428547207463954206855927765186082898912161238824859675940665101896064049750409579610995048786819926192689440736129766318113518578644464381002458351038365402692417504006405457200769566260804411605787086509371334340175903561428752786420977663644682195782564045994258367166940603824303253306077008458083748246209735395790076400153409571472194644902487038105900365155621861259070900587582495662099643510538618742874721884355841697896596293362669344392387542072934854458982817266388478766786181399934741074359428548667886268079058616342)] 5 545555398809607)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 181 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 85 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R04196

namespace NOTTKernel.R04196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R04196

namespace NOTTKernel.R04196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04196

namespace NOTTKernel.R04196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04196

namespace NOTTKernel.R04196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04196

namespace NOTTKernel.R04196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04196

namespace NOTTKernel.R04196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04196

namespace NOTTKernel.R04196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04196

namespace NOTTKernel.R04196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB005 passB015)))
end NOTTKernel.R04196

namespace NOTTKernel.R04196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04196
