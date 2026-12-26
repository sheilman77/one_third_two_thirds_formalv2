import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03514
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,21,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019714321183,[],[[331436628673900000,4,1,2],[77416516710200000,4,3,4],[530559245027000000000,5,2,4],[206654301439200000,4,5,6],[3314366286739000000,27,8688],[24642901480000000,1,0],[24642901480000000,1,1],[24642901480000000,1,2],[24642901480000000,1,3],[24642901480000000,1,4],[24642901480000000,1,5],[24642901480000000,1,6],[24642901480000000,1,7]]⟩
def wire : List Int := (([8,6,-26517031770651,25,0,0,0,3575366473592,-19886197720434,0,1,1,0,4401106518312,-19886197720434,1,0,-825740044720,2,1,1,17250031031,0,1,0,3558116442561,3,2,1,842990075751,0,2,2,-1651480089440,1,7116232885122,5,2,1,6466963383341,-19886197720434,1,1,-4131713730058,7,3,1,3059291272228] ++ ([0,2,5,10223016333339,3,-6648903589431,9,2,1,3568117836897,-19886197720434,1,1,1665977362830,11,3,1,10001394336,0,2,9,10674349327683,3,2498966044245,13,3,1,5633974701926,-19886197720434,2,9,-6197570595087,5,2498966044245,15,4,1,2226302590813,0,3,13,13630688444452,11,-8865204785908,7,3331954725660,21,3] ++ [1,7863308612605,-19886197720434,1,5,-4189035687792,23,4,1,4455636501492,0,2,21,13630688444452,7,-5585380917056,29,4,1,7030319931190,-19886197720434,2,21,3331954725660,13,-5585380917056,31,5,1,3622647820077,0,3,29,17038360555565,23,4164943407075,15,-6981726146320,39,4,1,839839636241,0,1,7,8877806543948,47,5])) ++ ([1,6850954826,0,2,39,4164943407075,15,11097258179935,55,5,1,2236184865505,0,2,39,-6981726146320,23,11097258179935,63,6,1,1403196184090,0,3,55,4997932088490,47,-8378071375584,31,13316709815922,85,4,1,9776943005402,-19886197720434,1,21,-7654537571188,87,5,1,6369270894289,0,2,85,17038360555565,23,-9568171963985] ++ ([93,5,1,8943954323987,-19886197720434,2,85,4164943407075,29,-9568171963985,95,6,1,5536282212874,0,3,93,20446032666678,87,4997932088490,31,-11481806356782,119,6,1,4149819258302,0,2,87,13316709815922,55,-11481806356782,127,7,1,3316830576887,0,3,119,5830920769905,95,15536161451909,63,-13395440749579,255,8,1,0] ++ [0,1,127,26534644615096])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,255],25,255,-26517031770651,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3575366473592,-19886197720434,11398788281326,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,255]⟩] [⟨1,4401106518312,-19886197720434,16608384813327,[(0, -825740044720)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,255]⟩]) (HAppend.hAppend [⟨2,17250031031,0,7840671838765,[(0, 3558116442561)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,255]⟩] (HAppend.hAppend [⟨3,842990075751,0,9492151928205,[(2, -1651480089440),(1, 7116232885122)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6466963383341,-19886197720434,28026898774295,[(1, -4131713730058)],[5,7,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3059291272228,0,17803882440956,[(5, 10223016333339),(3, -6648903589431)],[7,15,23,31,39,47,55,63,87,95,119,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3568117836897,-19886197720434,17667535211643,[(1, 1665977362830)],[9,11,13,15,29,31,47,63,93,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,10001394336,0,6993185883960,[(9, 10674349327683),(3, 2498966044245)],[11,15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5633974701926,-19886197720434,29489079114320,[(9, -6197570595087),(5, 2498966044245)],[13,15,29,31,47,63,93,95,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2226302590813,0,15858390669868,[(13, 13630688444452),(11, -8865204785908),(7, 3331954725660)],[15,31,47,63,95,127,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,7863308612605,-19886197720434,42865082578394,[(5, -4189035687792)],[21,23,29,31,55,63,85,87,93,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,4455636501492,0,29234394133942,[(21, 13630688444452),(7, -5585380917056)],[23,31,55,63,87,95,119,127,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨12,7030319931190,-19886197720434,43494274237004,[(21, 3331954725660),(13, -5585380917056)],[29,31,63,93,95,127,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3622647820077,0,26455913681439,[(29, 17038360555565),(23, 4164943407075),(15, -6981726146320)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,839839636241,0,8926075897008,[(7, 8877806543948)],[39,47,55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6850954826,0,4761132489933,[(39, 4164943407075),(15, 11097258179935)],[47,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2236184865505,0,18137135954007,[(39, -6981726146320),(23, 11097258179935)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,1403196184090,0,13139203865517,[(55, 4997932088490),(47, -8378071375584),(31, 13316709815922)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨18,9776943005402,-19886197720434,62720635756488,[(21, -7654537571188)],[85,87,93,95,119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,6369270894289,0,45682275200923,[(85, 17038360555565),(23, -9568171963985)],[87,95,119,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨20,8943954323987,-19886197720434,62516838733683,[(85, 4164943407075),(29, -9568171963985)],[93,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,5536282212874,0,42070806067005,[(93, 20446032666678),(87, 4997932088490),(31, -11481806356782)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨22,4149819258302,0,32365565385001,[(87, 13316709815922),(55, -11481806356782)],[119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,3316830576887,0,26534644615096,[(119, 5830920769905),(95, 15536161451909),(63, -13395440749579)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨24,0,0,0,[(127, 26534644615096)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127]⟩
def initial : Sparse.Cells := [(24, 69, 136441260274161),(23, 69, -1694449218167463),(22, 12, -344000790906091),(21, 24, -815412989814042),(20, 4, -251754635061510),(19, 5, -182727572383452),(18, 1, -63204256524843),(17, 33, -535824816795899),(16, 7, -147484123104775),(15, 11, -135895811409712),(14, 3, -52752791106887),(13, 15, -395022269008248),(12, 3, -164010806051787),(11, 4, -118175186278668),(10, 1, -55549718953655),(9, 8, -184415915963530),(8, 2, -100622279989680),(7, 3, -54841447384147),(6, 1, -45562992172975),(5, 3, -79386210738731),(4, 1, -51360683265863),(3, 2, -44836934347779),(2, 1, -22958915328090),(1, 1, -47228969535805),(0, 1, -46403229491085)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,156,[]⟩]
def batchB001 : List Choice := [⟨3,67,[]⟩]
def batchB002 : List Choice := [⟨5,58,[]⟩,⟨7,20,[]⟩]
def batchB004 : List Choice := [⟨9,65,[]⟩,⟨11,19,[]⟩]
def batchB006 : List Choice := [⟨13,16,[]⟩,⟨15,8,[]⟩,⟨21,2,[]⟩,⟨23,0,[]⟩,⟨29,3,[]⟩,⟨31,0,[]⟩,⟨39,10,[]⟩,⟨47,4,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB006)))⟩
end NOTTKernel.R03514

namespace NOTTKernel.R03514
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03514

namespace NOTTKernel.R03514
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03514

namespace NOTTKernel.R03514
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03514

namespace NOTTKernel.R03514
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 16, 3691024376900157132825524138521860628064235418774632507502648258754149864917497453004024395958227036236778336871234371772875754897923416079214640975187333891218033556945947276173803282886035845975509663477735115222358701155219894224790673094517311991066910118904680503226751050863155742134433706382388230187505013921192041432992916210121395132454912329675561825220619408836196504509888962547185631511619707923916796681614095517225560042357512252541936139715369815831392270254662638916876188898355454684433430419902168360115152339369706704650441522763761596019794712866840)] 11 81813550465121074656927472544651266)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(36028797018963968, 13, 168773981575520417743119347437156168224009980744333323478345959021136858987634700486013912318063107514075969623646457040211491645006418278353880499625695132248273830314001095991263420661418091210965893928391473665016757765922274160510666132620522404533695374198037544110435578969355584891707606586329881286848943783810936833119845152221578806881834438455333358540514827239659632732665948830725728199537064606060842843932209160839225292527201952458549843851824842347880472)] 2 96295),(Sparse.frame 126 [(36028797018963968, 15, 328674552905695152994444316004170488570132105542534667663745632678271538431969227214999425633625741900013693400601386246911788760550535239581613815273139928337548712405332756771765565686575833609555628024921229684480807194020578379846031586644834538079609829355867633812144693843567042279274338783592637432228911566048251918470888729707198715129655862737977329187926384937111489987940792534390474872407147249328513907936030852075529004155985349404752430107796836813058468265391296812379615589086637815064080604317999464410767944833210425692184)] 8 9524350807201242383677451),(Sparse.frame 127 [(18014398509481984, 16, 3691024376900157132825524138521860628064235418774632507502648258754149864917497453004024395958227036236778336871234371772875754897923416079214640975187333891218033556945947276173803282886035845975509663477735115222358701155219894224790673094517311991066910118904680503226751050863155742134433706382388230187505013921192041432992916210121395132454912329675561825220619408836196504509888962547185631511619707923916796681614095517225560042357512252541936139715369815831392270254662638916876188898355454684433430419902168360115152339369706704650441522763761596019794712866840)] 9 19505870453148144401771419655)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 156 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 60 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03514

namespace NOTTKernel.R03514
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03514

namespace NOTTKernel.R03514
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03514

namespace NOTTKernel.R03514
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03514

namespace NOTTKernel.R03514
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03514

namespace NOTTKernel.R03514
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03514

namespace NOTTKernel.R03514
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB006)))
end NOTTKernel.R03514

namespace NOTTKernel.R03514
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,21,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03514
