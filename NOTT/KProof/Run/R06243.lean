import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001617181087,[],[[436684701409700000,0,1,2],[145126699150300000,0,3,4],[384619446776700000,0,4,5],[335691526632000000,27,8688],[2021476360000000,1,0],[2021476360000000,1,1],[2021476360000000,1,2],[2021476360000000,1,3],[2021476360000000,1,4],[2021476360000000,1,5],[2021476360000000,1,6],[2021476360000000,1,7]]⟩
def wire : List Int := (([8,6,-6150944412119,21,0,0,0,337308707720,-2014149159792,0,1,1,0,337106560084,-2014149159792,1,0,202147636,2,1,1,337106560084,0,1,0,202147636,3,2,1,336904412448,0,2,2,404295272,1,404295272,5,2,1,336904412448,-2014149159792,1,1,4367251309369,7,3,1,336702264812] ++ [0,2,5,606442908,3,606442908,9,2,1,336904412448,-2014149159792,1,1,404295272,11,3,1,336702264812,0,2,9,606442908,3,606442908,13,3,1,336702264812,-2014149159792,2,9,4367453457005,5,606442908,15,4,1,336500117176,0,3,13,808590544,11,808590544,7,808590544,23,4]) ++ ([1,336500117176,0,1,7,1452075582047,31,5,1,336297969540,0,2,23,1010738180,15,1010738180,39,4,1,336500117176,0,1,7,3847003058311,47,5,1,336297969540,0,2,39,1010738180,15,3847205205947,55,5,1,336297969540,0,2,39,1452277729683,23,1010738180,63,6,1,336095821904] ++ ([0,3,55,1212885816,47,1212885816,31,1212885816,95,6,1,336095821904,0,1,31,1212885816,127,7,1,335893674268,0,2,95,1415033452,63,1415033452,175,6,1,404295272,0,1,47,2015362045608,191,7,1,202147636,0,2,175,1415033452,63,2351255719876,255,8,1,0] ++ [0,2,191,1617181088,127,2687149394144])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,175,191,255],21,255,-6150944412119,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,337308707720,-2014149159792,2357118001320,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,175,191,255]⟩] [⟨1,337106560084,-2014149159792,2356915853684,[(0, 202147636)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,337106560084,0,2356915853684,[(0, 202147636)],[2,3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩] [⟨3,336904412448,0,2356511558412,[(2, 404295272),(1, 404295272)],[3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,336904412448,-2014149159792,2356511558412,[(1, 4367251309369)],[5,7,13,15,23,31,39,47,55,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,336702264812,0,2355905115504,[(5, 606442908),(3, 606442908)],[7,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,336904412448,-2014149159792,2356511558412,[(1, 404295272)],[9,11,13,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,336702264812,0,2355905115504,[(9, 606442908),(3, 606442908)],[11,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,336702264812,-2014149159792,2355905115504,[(9, 4367453457005),(5, 606442908)],[13,15,31,47,63,95,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,336500117176,0,2355096524960,[(13, 808590544),(11, 808590544),(7, 808590544)],[15,31,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,336500117176,0,2355096524960,[(7, 1452075582047)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,336297969540,0,2354085786780,[(23, 1010738180),(15, 1010738180)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,336500117176,0,2019404998328,[(7, 3847003058311)],[39,47,55,63,127,175,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,336297969540,0,2018394260148,[(39, 1010738180),(15, 3847205205947)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,336297969540,0,2354085786780,[(39, 1452277729683),(23, 1010738180)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,336095821904,0,2352872900964,[(55, 1212885816),(47, 1212885816),(31, 1212885816)],[63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,336095821904,0,2688564427596,[(31, 1212885816)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,335893674268,0,2687149394144,[(95, 1415033452),(63, 1415033452)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,404295272,0,3032214540,[(47, 2015362045608)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,202147636,0,1617181088,[(175, 1415033452),(63, 2351255719876)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(191, 1617181088),(127, 2687149394144)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,175,191]⟩
def initial : Sparse.Cells := [(20, 78, 16230810162566),(19, 39, 18637215938515),(18, 11, 14317475530144),(17, 39, -107268302209997),(16, 11, -45792503398496),(15, 28, -61530985116129),(14, 6, -7907593804961),(13, 11, -7851506971544),(12, 3, -2541338389879),(11, 11, -45805845142472),(10, 3, -9726120818671),(9, 8, -36090842443781),(8, 2, -7594067343996),(7, 3, -18449194578909),(6, 1, -8164487129003),(5, 3, -14082347564812),(4, 1, -3797640114906),(3, 2, -12300675938422),(2, 1, -6150742264483),(1, 1, -8164891424275),(0, 1, -8165093571911)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [116]
def batchB000 : List Choice := [⟨2,126,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,66,[61]⟩]
def batchB002 : List Choice := [⟨5,31,[]⟩,⟨7,18,[]⟩]
def batchB004 : List Choice := [⟨9,61,[51,52]⟩,⟨11,24,[19]⟩]
def batchB006 : List Choice := [⟨13,14,[]⟩,⟨15,9,[]⟩,⟨23,5,[]⟩,⟨31,7,[1]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB006)))⟩
end NOTTKernel.R06243

namespace NOTTKernel.R06243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06243

namespace NOTTKernel.R06243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06243

namespace NOTTKernel.R06243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06243

namespace NOTTKernel.R06243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 16, 94445265473493348010202423559579423711198914592303385837568427367284083250856031437152992536562648755526166137934923365963781169039059302414428920682313473541926378649667925607850901514220572217767826562898703897422583713748379021452476595509302277265703594055746654641255766765161860784158784576731240828296135458850935650602656034675328718190331803404918072023477588450292484149954377638375673210012924692015837522000347755200794577664651996891842313778709785325841810971967889685887640557023321297390583860152637966776917372441240570732564)] 13 691706404716096556894503582570278815799298)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 10, 9836172847967464272664119930270566452155018866333926810408943891510108165467715233319086361428339502840766466251984944449149276438088221114674310690529569898859895930947295921194073890165978816699825950500125753942666266979814541955062848099714188842848413440872849413595645451098298302060425488980359012372)] 3 398522383),(Sparse.frame 126 [(2251799813685248, 10, 26169330083183463412247560470518913491374550812513360480365931296271300789026459837268935355394050577090923368266232207151690683369015594850793069938116408319868538777485001845622008884351886242463824559012069334680586243441511390744757364752833858952446877070217437716658210457611099599226027646212380027224230190289743430802231826014228)] 3 398522383),(Sparse.frame 127 [(2251799813685248, 16, 94445265473493348010202423559579423711198914592303385837568427367284083250856031437152992536562648755526166137934923365963781169039059302414428920682313473541926378649667925607850901514220572217767826562898703897422583713748379021452476595509302277265703594055746654641255766765161860784158784576731240828296135458850935650602656034675328718190331803404918072023477588450292484149954377638375673210012924692015837522000347755200794577664651996891842313778709785325841810971967889685887640557023321297390583860152637966776917372441240570732564)] 9 39318956891980665028228462607)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 126 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 30 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06243

namespace NOTTKernel.R06243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06243

namespace NOTTKernel.R06243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06243

namespace NOTTKernel.R06243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06243

namespace NOTTKernel.R06243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06243

namespace NOTTKernel.R06243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06243

namespace NOTTKernel.R06243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB006)))
end NOTTKernel.R06243

namespace NOTTKernel.R06243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06243
