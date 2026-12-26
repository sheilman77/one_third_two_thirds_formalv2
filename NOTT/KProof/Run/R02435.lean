import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,19],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001427057024,[],[[252211707600100000,0,1,2],[337959747899900000,0,2,3],[381076416356600000,0,3,4],[10381992500300000,0,4,5],[407027024000000,4,3,4],[69080606260000000,1,5],[1731307561440000000,1,6],[2038652890000000,1,0],[2038652890000000,1,1],[2038652890000000,1,2],[2038652890000000,1,3],[2038652890000000,1,4]]⟩
def wire : List Int := (([7,2,-4776776650136,26,0,0,0,181058143213,0,0,1,1,0,181150593598,0,1,0,-92450385,2,1,1,180854277924,0,1,0,203865289,3,2,1,181243043983,0,2,2,-777532118,1,-184900770,5,2,1,180946728309,0,1,1,2522524806579,7,3,1,181039178694] ++ ([0,2,5,-277351155,3,611595867,9,2,1,176580142396,0,1,1,3388738381403,11,3,1,176672592781,0,2,9,-277351155,3,3393308832605,13,3,1,176376277107,0,2,9,2522728671868,5,13711353606,15,4,1,176468727492,0,3,13,-369801540,11,815461156,7,18281804808,19,3] ++ [1,184813133261,0,1,3,3800053895732,23,4,1,184609267972,0,2,19,815461156,7,3796483806454,27,4,1,180242682059,0,2,19,3397879283807,11,-14280357112,31,5,1,180038816770,0,3,27,1019326445,23,22852256010,15,-17850446390,37,3,1,174038667683,0,1,5,124544106881,39,4])) ++ ([1,174131118068,0,2,37,-369801540,7,131452167507,45,4,1,169468216481,0,2,37,18281804808,13,131452167507,47,5,1,169560666866,0,3,45,-462251925,39,22852256010,15,138360228133,55,5,1,177701207346,0,2,39,3792913717176,23,34540303130,63,6,1,173130756144,0,3,55,27422707212] ++ ([47,-21420535668,31,41448363756,83,4,1,11682377117,0,1,19,692523024576,87,5,1,11478511828,0,2,83,1019326445,23,865653780720,91,5,1,7111925915,0,2,83,3402449735009,27,865653780720,95,6,1,6908060626,0,3,91,1223191734,87,27422707212,31,1038784536864,119,6,1,4570451202] ++ [0,2,87,41448363756,55,1038784536864,127,7,1,0,0,3,119,31993158414,95,48356424382,63,1211915293008])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,83,87,91,95,119,127],26,127,-4776776650136,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,181058143213,0,1087610248702,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,83,87,91,95,119,127]⟩] (HAppend.hAppend [⟨1,181150593598,0,1087999014761,[(0, -92450385)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,83,87,91,95,119,127]⟩] [⟨2,180854277924,0,1087406383413,[(0, 203865289)],[2,3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩])) (HAppend.hAppend [⟨3,181243043983,0,1088183915531,[(2, -777532118),(1, -184900770)],[3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,180946728309,0,1082632066922,[(1, 2522524806579)],[5,7,13,15,23,31,37,39,45,47,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,181039178694,0,1087572319664,[(5, -277351155),(3, 611595867)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,176580142396,0,900675688569,[(1, 3388738381403)],[9,11,13,15,27,31,45,47,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,176672592781,0,900953039724,[(9, -277351155),(3, 3393308832605)],[11,15,27,31,47,63,91,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,176376277107,0,1068920713316,[(9, 2522728671868),(5, 13711353606)],[13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,176468727492,0,1069290514856,[(13, -369801540),(11, 815461156),(7, 18281804808)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,184813133261,0,766983873191,[(3, 3800053895732)],[19,23,27,31,55,63,83,87,91,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,184609267972,0,939095302890,[(19, 815461156),(7, 3796483806454)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,180242682059,0,915233396836,[(19, 3397879283807),(11, -14280357112)],[27,31,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,180038816770,0,1087140961246,[(27, 1019326445),(23, 22852256010),(15, -17850446390)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,174038667683,0,1208314310223,[(5, 124544106881)],[37,39,45,47,55,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,174131118068,0,1213347013350,[(37, -369801540),(7, 131452167507)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,169468216481,0,1190032505415,[(37, 18281804808),(13, 131452167507)],[45,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,169560666866,0,1190494757340,[(45, -462251925),(39, 22852256010),(15, 138360228133)],[47,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,177701207346,0,1070777695278,[(39, 3792913717176),(23, 34540303130)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,173130756144,0,1211915293008,[(55, 27422707212),(47, -21420535668),(31, 41448363756)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 19 (default : Site)) (HAppend.hAppend [⟨20,11682377117,0,74460848615,[(19, 692523024576)],[83,87,91,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,11478511828,0,73441522170,[(83, 1019326445),(23, 865653780720)],[87,95,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,7111925915,0,49579616116,[(83, 3402449735009),(27, 865653780720)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,6908060626,0,48356424382,[(91, 1223191734),(87, 27422707212),(31, 1038784536864)],[95,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨24,4570451202,0,31993158414,[(87, 41448363756),(55, 1038784536864)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 31993158414),(95, 48356424382),(63, 1211915293008)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,83,87,91,95,119]⟩
def initial : Sparse.Cells := [(25, 90, 25169143557968),(24, 16, 10458962670099),(23, 32, 12729510563305),(22, 7, 11206344142145),(21, 7, 1390040122113),(20, 2, -569250477640),(19, 42, -50979068096620),(18, 9, -570276830082),(17, 15, -32314841486907),(16, 3, -2954649034825),(15, 4, -13543616257699),(14, 1, -2129800187061),(13, 18, -18765516657127),(12, 5, 642426246167),(11, 5, -2371016956737),(10, 2, -1954296526792),(9, 8, -17013480287712),(8, 2, -1106034987586),(7, 3, -4156194723319),(6, 1, -1388130719118),(5, 3, -11807802771619),(4, 1, -2254344293942),(3, 2, -9554404318256),(2, 1, -4776572784847),(1, 1, -4776869100521),(0, 1, -4776776650136)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,64,76,91]
def hB000P00000_2 : List Nat := [99,132,146,147,148,156,163,169,175,183,184]
def batchB000 : List Choice := [⟨2,190,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,73,[31,43,44,53,59,69]⟩]
def batchB002 : List Choice := [⟨5,56,[19,20,26,33,34]⟩]
def batchB003 : List Choice := [⟨7,78,[1,11,12,13,29,30,31,32,36,37,38,39,40,41,46,47,48,49,50,51,53,55,57,61,63,65,74,75]⟩,⟨9,6,[]⟩,⟨11,6,[]⟩]
def batchB006 : List Choice := [⟨13,9,[]⟩,⟨15,13,[1,2,10]⟩,⟨19,5,[2]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,15,[]⟩,⟨39,5,[4]⟩,⟨45,5,[2]⟩,⟨47,4,[1]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨83,7,[1,2,3,4]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB006)))⟩
end NOTTKernel.R02435

namespace NOTTKernel.R02435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02435

namespace NOTTKernel.R02435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02435

namespace NOTTKernel.R02435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02435

namespace NOTTKernel.R02435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 19, 4426236834831559361045982543229258786148615410600370914518479410834745662071780960580542458123639091811075025373518789583735119890098321757305429359721028146952824517423506221184148917785965285462086838982060782791499386273113593973883944327370680002923265639196638318480223991951530947796476828997356483735218609615797772296216768954658796871212674570151324092662500828454638162246628470823526509502233558776861296135450853181176427158083730216869993454443163107838884379837095518333567100550740832598727706591051977961692782720166621198259917463739157447117002460193045268862627496346011382963247453061941020400818376729)] 9 25694361132738763269917906946)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 6, 1894147123969577114664437597748740436550132909217991754390997923722978238987256590949649076074981466036865327898622759887776955217334581536521331871280982622702307217143029032901743455217667317219353)] 2 96295),(Sparse.frame 126 [(2251799813685248, 19, 80318993868782351752660787519356662294555069877716299368015969202822992914240815630805662765888228755233688797357919694548455003107282771328466576263104341267125059741415073559255699117817618029054162843865669209570199567058967854320818561889840799353591399026967517017356615121954140731296149971390612478650032223309675242707141858604670361924231433928427115881845334450711330236208697917495697818620192251744457793850147817642004673604303760344721397030932529950378347500135972196009586448690179786738851811067327839820634574438702183943460741178068282382631950021204969843700390554955429232092707241190398813395222638811089569937999896215577)] 1 47),(Sparse.frame 127 [(562949953421312, 19, 4426236834831559361045982543229258786148615410600370914518479410834745662071780960580542458123639091811075025373518789583735119890098321757305429359721028146952824517423506221184148917785965285462086838982060782791499386273113593973883944327370680002923265639196638318480223991951530947796476828997356483735218609615797772296216768954658796871212674570151324092662500828454638162246628470823526509502233558776861296135450853181176427158083730216869993454443163107838884379837095518333567100550740832598727706591051977961692782720166621198259917463739157447117002460193045268862627496346011382963247453061941020400818376729)] 8 12546074771845099252889603)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 190 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 94 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02435

namespace NOTTKernel.R02435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02435

namespace NOTTKernel.R02435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02435

namespace NOTTKernel.R02435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02435

namespace NOTTKernel.R02435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02435

namespace NOTTKernel.R02435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02435

namespace NOTTKernel.R02435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB006)))
end NOTTKernel.R02435

namespace NOTTKernel.R02435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,19],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02435
