import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,11,23],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000332074554,[],[[309394825423600000,0,1,2],[492270307561500000,0,2,3],[170316326420500000,0,5,6],[680064831240000000,1,5],[212226362042000000,27,7958],[474392220000000,1,0],[474392220000000,1,1],[474392220000000,1,2],[474392220000000,1,3],[474392220000000,1,4],[474392220000000,1,6]]⟩
def wire : List Int := (([7,6,-5434358011896,18,0,0,0,280517480498,-1273358172252,0,1,1,0,280470041276,-1273358172252,1,0,47439222,2,1,1,280470041276,0,1,0,47439222,3,2,1,280422602054,0,2,2,94878444,1,94878444,5,2,1,280422602054,-1273358172252,1,1,3094043132680,7,3,1,280375162832] ++ [0,2,5,142317666,3,142317666,9,2,1,280422602054,-1273358172252,1,1,4922797954059,11,3,1,280375162832,0,2,9,142317666,3,4922845393281,13,3,1,280375162832,-1273358172252,2,9,3094090571902,5,142317666,15,4,1,280327723610,0,3,13,189756888,11,189756888,7,189756888,23,4]) ++ ([1,280327723610,0,1,7,189756888,31,5,1,280280284388,0,2,23,237196110,15,237196110,43,4,1,212368679708,0,1,11,272025932496,47,5,1,212321240486,0,2,43,237196110,15,340032415620,63,6,1,212273801264,0,2,47,284635332,31,408038898744,87,5,1,68053922346] ++ [0,1,23,2764532270525,95,6,1,68006483124,0,2,87,284635332,31,2976806071789,127,7,1,0,0,2,95,476045381868,63,1485916608848]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,87,95,127],18,127,-5434358011896,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,280517480498,-1273358172252,1826708052020,[],[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,87,95,127]⟩] [⟨1,280470041276,-1273358172252,1826660612798,[(0, 47439222)],[1,3,5,7,9,11,13,15,23,31,43,47,63,87,95,127]⟩]) (HAppend.hAppend [⟨2,280470041276,0,1826660612798,[(0, 47439222)],[2,3,7,11,15,23,31,43,47,63,87,95,127]⟩] [⟨3,280422602054,0,1826565734354,[(2, 94878444),(1, 94878444)],[3,7,11,15,23,31,43,47,63,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,280422602054,-1273358172252,1826565734354,[(1, 3094043132680)],[5,7,13,15,23,31,47,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,280375162832,0,1826423416688,[(5, 142317666),(3, 142317666)],[7,15,23,31,47,63,87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,280422602054,-1273358172252,1758606690452,[(1, 4922797954059)],[9,11,13,15,31,43,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,280375162832,0,1758464372786,[(9, 142317666),(3, 4922845393281)],[11,15,31,43,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,280375162832,-1273358172252,1826423416688,[(9, 3094090571902),(5, 142317666)],[13,15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,280327723610,0,1826233659800,[(13, 189756888),(11, 189756888),(7, 189756888)],[15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,280327723610,0,1894192703702,[(7, 189756888)],[23,31,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,280280284388,0,1893955507592,[(23, 237196110),(15, 237196110)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨12,212368679708,0,1486438440290,[(11, 272025932496)],[43,47,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,212321240486,0,1486201244180,[(43, 237196110),(15, 340032415620)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,212273801264,0,1485916608848,[(47, 284635332),(31, 408038898744)],[63,127]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨15,68053922346,0,476330017200,[(23, 2764532270525)],[87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,68006483124,0,476045381868,[(87, 284635332),(31, 2976806071789)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(95, 476045381868),(63, 1485916608848)],[127]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,43,47,63,87,95]⟩
def initial : Sparse.Cells := [(17, 36, 3775489754149),(16, 14, 128109562636),(15, 3, -4914105793217),(14, 22, -35707420549295),(13, 11, -12495474084309),(12, 3, -718033105359),(11, 11, -27703505339822),(10, 3, -13207702604792),(9, 8, -14498411892240),(8, 2, -2304263513545),(7, 3, -1534110902847),(6, 1, -1784870790867),(5, 3, -13208271875456),(4, 1, -3613625612246),(3, 2, -10868431388460),(2, 1, -5434310572674),(1, 1, -6707668744926),(0, 1, -6707716184148)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,52,53,54,58,80,81,82,86]
def hB000P00000_2 : List Nat := [102,103,104,110,118,119,120,128,129,130,131,132,134,135,157,158,159,163,178,179,180]
def hB000P00000_3 : List Nat := [197,198,199,200,201,203,204,221,223,224,229,236,238,239,246,247,248,249,255,262,264,265,266,267,273,274,275,276,277,278,279,280]
def batchB000 : List Choice := [⟨2,286,(HAppend.hAppend hB000P00000_1 (HAppend.hAppend hB000P00000_2 hB000P00000_3))⟩]
def hB001P00000_1 : List Nat := [1,2,24,25,45,46,47,48,50,68,69,70,76,84,85,86,94,95,96]
def hB001P00000_2 : List Nat := [97,98]
def batchB001 : List Choice := [⟨3,99,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨5,78,[1,23,26,31,47,50,52,56,63,65,71,73,74,75]⟩]
def batchB003 : List Choice := [⟨7,46,[1,17,20,22,23,26,33,35,36,40,42,43,44,45]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨23,22,[1,8,10,11,16,18,19,20,21]⟩,⟨31,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨87,13,[1,2,3,4,5,6,7]⟩]
def batchB014 : List Choice := [⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB014)))⟩
end NOTTKernel.R06294

namespace NOTTKernel.R06294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06294

namespace NOTTKernel.R06294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06294

namespace NOTTKernel.R06294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06294

namespace NOTTKernel.R06294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 13, 66404122275540661722051064444254073041321746710728029926585134543214016667929924275272954614575376667850693648125076074127035688735262683429021214529698240580752638668476911967013198732570776907712945659705926995988747066233539284919724469861015320466252855847239735725754033722078966760017233757567675220060827561945281337708122182715505150274084700987846035016018955575409449326879406123809885402056860738076825792780484625)] 11 112972402219335416255523751920146434)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(1125899906842624, 6, 4421517751320736487260874549846721577903156470864654509999890485039633605509951586084630814970400796886570852486953317800145795246837806487507349452906345316924331340603103584883329044608602450542609)] 2 178239),(Sparse.frame 125 [(2251799813685248, 9, 53432161554932598115916474318688435475380075477553648603082063459742692695029616220345672006054361531245962109728117558980841520414551518393734137805029170455190627995810637076105252832078214004545242112682486232018359738196449761719379944802616754603297253752030091725350487181438393996468970883847688209)] 4 747588646943),(Sparse.frame 126 [(1125899906842624, 13, 2106897388183073147479272182792002171495030071996610417566971045391474394355935260370191328943643566900930090490748502249925116685835733309221678080740113029889483811674131577209110497621437641940979421063575495273836154070452001168325003218668634995657662466954943130106926789617714768548423867556561379898331254438183039134970543033019240021769516017829642967160495373030663084013167097184183735709989984684943974177054876681093137)] 8 13151718561925857357625355),(Sparse.frame 127 [(562949953421312, 13, 66404122275540661722051064444254073041321746710728029926585134543214016667929924275272954614575376667850693648125076074127035688735262683429021214529698240580752638668476911967013198732570776907712945659705926995988747066233539284919724469861015320466252855847239735725754033722078966760017233757567675220060827561945281337708122182715505150274084700987846035016018955575409449326879406123809885402056860738076825792780484625)] 10 55162305771159871218517456992259)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB000P00000_2 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 12, 2434634161884694550461103514193949445250189794662068758632344333163342252543938228897728030671366003896485498181216306891738467353847894021220092442310305906740757852001109174689026208977434882675995641686214796185385885296200168229441192844886152707433086778506450653480535280396891568081949237871275257298399574339711236482129161340828329181287446067142428312319377657001129530110567099870594408465)] 5 1531061548963871),(Sparse.frame 127 [(562949953421312, 13, 66404122275540661722051064444254073041321746710728029926585134543214016667929924275272954614575376667850693648125076074127035688735262683429021214529698240580752638668476911967013198732570776907712945659705926995988747066233539284919724469861015320466252855847239735725754033722078966760017233757567675220060827561945281337708122182715505150274084700987846035016018955575409449326879406123809885402056860738076825792780484625)] 9 26934719614824155868416727047)]
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 192 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_3 : Sparse.Segment view sB000P00000_2 192 hB000P00000_3 [] 286 :=
  FilterStep.segment view sB000P00000_2 192 hB000P00000_3 [] 94 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06294

namespace NOTTKernel.R06294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3))
end NOTTKernel.R06294

namespace NOTTKernel.R06294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 12, 204621616549281972236517768160829000580692898773568981313480932634006512412115893257388928240952838706190073506542706118529465175274675646544028520165808753782652386227316042249954537496546433134923481210565110557090026446627527160285976680558962911608241591875710191788851253105659559524232985059092890484592979550700275685769363168775509541329238333250327980925066201857465621300890364026897)] 10 55162305771159871218517456992259)]
theorem rootB001 : Sparse.beginGate view 3 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(140737488355328, 3, 14596695198598219183332003751443566562093770677130337448458822665614291171725009939157934137361)] 1 87)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 99 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 3 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06294

namespace NOTTKernel.R06294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R06294

namespace NOTTKernel.R06294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06294

namespace NOTTKernel.R06294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06294

namespace NOTTKernel.R06294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06294

namespace NOTTKernel.R06294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB014)))
end NOTTKernel.R06294

namespace NOTTKernel.R06294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,11,23],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06294
