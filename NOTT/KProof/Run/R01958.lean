import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,5,15,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002258096161,[],[[201179229595900000,0,2,3],[312169683078600000,0,3,4],[340822677383800000,0,4,5],[132323895325400000,0,5,6],[1353274081840000000,1,7],[2822620200000000,1,0],[2822620200000000,1,1],[2822620200000000,1,2],[2822620200000000,1,3],[2822620200000000,1,4],[2822620200000000,1,5],[2822620200000000,1,6]]⟩
def wire : List Int := (([8,2,-4569190456321,26,0,0,0,137303242324,0,0,1,1,0,137020980304,0,1,0,282262020,2,1,1,137020980304,0,1,0,282262020,3,2,1,136738718284,0,2,2,564524040,1,564524040,5,2,1,136738718284,0,1,1,564524040,7,3,1,136456456264] ++ ([0,2,5,846786060,3,846786060,9,2,1,136738718284,0,1,1,2012356819999,11,3,1,136456456264,0,2,9,846786060,3,2012639082019,13,3,1,136456456264,0,2,9,846786060,5,846786060,15,4,1,136174194244,0,3,13,1129048080,11,1129048080,7,1129048080,18,2] ++ [1,136738718284,0,1,2,3122261354826,19,3,1,136456456264,0,2,18,846786060,3,3122543616846,23,4,1,136174194244,0,2,19,1129048080,7,3122825878866,27,4,1,136174194244,0,2,19,2012921344039,11,1129048080,31,5,1,135891932224,0,3,27,1411310100,23,1411310100,15,1411310100])) ++ ([37,3,1,136456456264,0,1,5,3409073559898,39,4,1,136174194244,0,2,37,1129048080,7,3409355821918,45,4,1,136174194244,0,2,37,1129048080,13,3409355821918,47,5,1,135891932224,0,3,45,1411310100,39,1411310100,15,3409638083938,55,5,1,135891932224,0,2,39,3123108140886] ++ ([23,1411310100,63,6,1,135609670204,0,3,55,1693572120,47,1693572120,31,1693572120,79,5,1,135891932224,0,1,15,1324650263354,95,6,1,135609670204,0,2,79,1693572120,31,1324932525374,111,6,1,135609670204,0,2,79,3409920345958,47,1693572120,127,7,1,135327408184,0,3] ++ [111,1975834140,95,1975834140,63,1975834140,255,8,1,0,0,1,127,1082619265472])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,79,95,111,127,255],26,255,-4569190456321,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,137303242324,0,1090522602032,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,79,95,111,127,255]⟩] [⟨1,137020980304,0,1090240340012,[(0, 282262020)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,137020980304,0,1090240340012,[(0, 282262020)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,136738718284,0,1089675815972,[(2, 564524040),(1, 564524040)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,136738718284,0,1089675815972,[(1, 564524040)],[5,7,13,15,23,31,37,39,45,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,136456456264,0,1088829029912,[(5, 846786060),(3, 846786060)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,136738718284,0,1089675815972,[(1, 2012356819999)],[9,11,13,15,27,31,45,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,136456456264,0,1088829029912,[(9, 846786060),(3, 2012639082019)],[11,15,27,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,136456456264,0,1088829029912,[(9, 846786060),(5, 846786060)],[13,15,31,45,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,136174194244,0,1087699981832,[(13, 1129048080),(11, 1129048080),(7, 1129048080)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,136738718284,0,1089675815972,[(2, 3122261354826)],[18,19,23,27,31,55,63,95,127,255]⟩] (HAppend.hAppend [⟨11,136456456264,0,1088829029912,[(18, 846786060),(3, 3122543616846)],[19,23,27,31,55,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,136174194244,0,1087699981832,[(19, 1129048080),(7, 3122825878866)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,136174194244,0,1087699981832,[(19, 2012921344039),(11, 1129048080)],[27,31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,135891932224,0,1086288671732,[(27, 1411310100),(23, 1411310100),(15, 1411310100)],[31,63,95,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨15,136456456264,0,1088829029912,[(5, 3409073559898)],[37,39,45,47,55,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,136174194244,0,1087699981832,[(37, 1129048080),(7, 3409355821918)],[39,47,55,63,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,136174194244,0,1087699981832,[(37, 1129048080),(13, 3409355821918)],[45,47,63,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,135891932224,0,1086288671732,[(45, 1411310100),(39, 1411310100),(15, 3409638083938)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,135891932224,0,1086288671732,[(39, 3123108140886),(23, 1411310100)],[55,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,135609670204,0,1084595099612,[(55, 1693572120),(47, 1693572120),(31, 1693572120)],[63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,135891932224,0,1086288671732,[(15, 1324650263354)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,135609670204,0,1084595099612,[(79, 1693572120),(31, 1324932525374)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,135609670204,0,1084595099612,[(79, 3409920345958),(47, 1693572120)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,135327408184,0,1082619265472,[(111, 1975834140),(95, 1975834140),(63, 1975834140)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨25,0,0,0,[(127, 1082619265472)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,79,95,111,127]⟩
def initial : Sparse.Cells := [(25, 96, 20685631315046),(24, 96, -83245818170266),(23, 23, 2126210148214),(22, 28, -34460308397616),(21, 8, -17886571398300),(20, 45, -51101399998304),(19, 10, -799689856998),(18, 15, -7291984802950),(17, 3, -1462630890890),(16, 4, -4632564249132),(15, 1, -1159270110363),(14, 20, -43085936083756),(13, 6, -5962362748614),(12, 6, -8668026032010),(11, 3, -4337400160245),(10, 1, -1446646839475),(9, 8, -28483773505132),(8, 2, -7123201472443),(7, 3, -7667113764726),(6, 1, -2556551374302),(5, 3, -13702490652603),(4, 1, -4568343670261),(3, 2, -9136687340522),(2, 1, -4568908194301),(1, 1, -4568908194301),(0, 1, -4569190456321)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,122,[]⟩]
def batchB001 : List Choice := [⟨3,81,[]⟩]
def batchB002 : List Choice := [⟨5,118,[]⟩]
def batchB003 : List Choice := [⟨7,41,[]⟩]
def batchB004 : List Choice := [⟨9,73,[]⟩]
def batchB005 : List Choice := [⟨11,33,[]⟩,⟨13,36,[]⟩,⟨15,18,[]⟩,⟨18,5,[]⟩]
def batchB009 : List Choice := [⟨19,6,[]⟩,⟨23,6,[]⟩,⟨27,8,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB005 batchB009)))⟩
end NOTTKernel.R01958

namespace NOTTKernel.R01958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01958

namespace NOTTKernel.R01958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01958

namespace NOTTKernel.R01958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01958

namespace NOTTKernel.R01958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 19, 586650935304562753340413241586761583949089984651670143098674996095733571386005490519434088178733477950212524968587698521633223862034202870188589236896957873755100697233431976088052342249211385116209965120532363760034565369594397375159587634552901527742159494408720964085284195055274826143162281853425181389631297808276035818268521304014684568028334072979798131680326033590766337836027687713964651714930467325617070186620985278664695942024638918775643315829555903988952874732251227835334274848790938357073429303120059758256914294206623756095493684656373872759915141337564190316749583022928296502138358525433807860562669916794514808857)] 11 102567519899938712728241341424736258)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 6, 910087902672070519202535574176915290990814708775673339361087141504916149483090849454997326754109733388549890262121240879601319443568491718285067119242137431091749048856004986341853140862080594275422233)] 1 63),(Sparse.frame 126 [(2251799813685248, 11, 110136219790916469127833848099472962783331951876804824027908946383448321139732742689150871235577213886422313636456433034168264542229872685513519955577058110224081244518594788404956361159839729655597232782489829302084402055559154488830633151186666701922893019764806520744046465375730620736909697890952026903778059668065742378896635523835752922451033421341786202086945153049)] 2 161823),(Sparse.frame 127 [(1125899906842624, 19, 586650935304562753340413241586761583949089984651670143098674996095733571386005490519434088178733477950212524968587698521633223862034202870188589236896957873755100697233431976088052342249211385116209965120532363760034565369594397375159587634552901527742159494408720964085284195055274826143162281853425181389631297808276035818268521304014684568028334072979798131680326033590766337836027687713964651714930467325617070186620985278664695942024638918775643315829555903988952874732251227835334274848790938357073429303120059758256914294206623756095493684656373872759915141337564190316749583022928296502138358525433807860562669916794514808857)] 7 5830288495186477617167)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 122 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 26 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01958

namespace NOTTKernel.R01958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R01958

namespace NOTTKernel.R01958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01958

namespace NOTTKernel.R01958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 17, 87034826796119509742843931476665778340520873131095110587676286568408861725667127904701166697490931957162922711142057819394432369463139935921536701739412252369402598738732810462427366105390968966116966229300139531733925479248631691759107098455157027579490362657760837347914261752037128517410059075499645977251428540450401408342245426403029239691612816424283266894657795302657610096896004556545684757545686183665007401826359888509577306940596705825547937666583057236668834573591490794775951939731325739524100266499256963773724860809318405325238449425262594034969501721)] 8 14361824396348470438410245)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 11, 26258521030167691499670469307860934932323920832731468424403999484703731661194304888384546081770697458711130596346377853156179918345756687915427770111662082417064190176313263900885779872425205112271386057320576793080044706366061997477158356888009127655250673751671073743556761107381247872505037841931773548527315914876518229611303100635121953662474404124277380571161)] 1 95),(Sparse.frame 127 [(1125899906842624, 17, 87034826796119509742843931476665778340520873131095110587676286568408861725667127904701166697490931957162922711142057819394432369463139935921536701739412252369402598738732810462427366105390968966116966229300139531733925479248631691759107098455157027579490362657760837347914261752037128517410059075499645977251428540450401408342245426403029239691612816424283266894657795302657610096896004556545684757545686183665007401826359888509577306940596705825547937666583057236668834573591490794775951939731325739524100266499256963773724860809318405325238449425262594034969501721)] 5 1671936409122831)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 118 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 22 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01958

namespace NOTTKernel.R01958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R01958

namespace NOTTKernel.R01958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01958

namespace NOTTKernel.R01958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01958

namespace NOTTKernel.R01958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01958

namespace NOTTKernel.R01958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01958

namespace NOTTKernel.R01958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB005 passB009)))
end NOTTKernel.R01958

namespace NOTTKernel.R01958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,15,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01958
