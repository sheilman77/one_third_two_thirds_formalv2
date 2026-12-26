import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09911
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,15,63,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002571056820,[],[[583240234318100000,0,1,2],[382253222845000000,0,5,6],[3450654283690000000,32,8,100,997,9970,3],[2856729800000000,1,0],[2856729800000000,1,1],[2856729800000000,1,2],[2856729800000000,1,3],[2856729800000000,1,4],[2856729800000000,1,5],[2856729800000000,1,6],[2856729800000000,1,7],[2856729800000000,1,8]]⟩
def wire : List Int := (([9,7,-6678505918770,21,0,0,0,347636485189,0,0,1,1,0,347350812209,0,1,0,285672980,2,1,0,347350812209,0,1,0,285672980,3,2,1,347065139229,0,2,2,571345960,1,571345960,5,2,1,347065139229,0,1,1,5832973689141,7,3,1,346779466249] ++ [0,2,5,857018940,3,857018940,13,3,1,346779466249,0,1,5,857018940,15,4,1,346493793269,0,2,13,1142691920,7,1142691920,19,3,1,346779466249,0,1,3,857018940,23,4,1,346493793269,0,2,19,1142691920,7,1142691920,31,5,1,346208120289,0,2]) ++ ([23,1428364900,15,1428364900,47,5,1,346208120289,0,1,15,1428364900,63,6,1,345922447309,0,2,47,1714037880,31,1714037880,79,5,1,346208120289,0,1,15,3823960593350,95,6,1,345922447309,0,2,79,1714037880,31,3824246266330,111,6,1,345922447309,0,2,79,1714037880] ++ ([47,1714037880,127,7,1,345636774329,0,3,111,1999710860,95,1999710860,63,1999710860,191,7,1,345636774329,0,1,63,1999710860,255,8,1,345351101349,0,2,191,2285383840,127,2285383840,383,8,1,285672980,0,1,127,2762808810792,511,9,1,0,0,2,383,2571056820] ++ [255,3108159912141])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,79,95,111,127,191,255,383,511],21,511,-6678505918770,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,347636485189,0,2773378711052,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,79,95,111,127,191,255,383,511]⟩] [⟨1,347350812209,0,2773093038072,[(0, 285672980)],[1,3,5,7,13,15,19,23,31,47,63,79,95,111,127,191,255,383,511]⟩]) (HAppend.hAppend [⟨2,347350812209,0,2773093038072,[(0, 285672980)],[2,3,7,15,19,23,31,47,63,79,95,111,127,191,255,383,511]⟩] [⟨3,347065139229,0,2772521692112,[(2, 571345960),(1, 571345960)],[3,7,15,19,23,31,47,63,79,95,111,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,347065139229,0,2772521692112,[(1, 5832973689141)],[5,7,13,15,23,31,47,63,79,95,111,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,346779466249,0,2771664673172,[(5, 857018940),(3, 857018940)],[7,15,23,31,47,63,79,95,111,127,191,255,383,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,346779466249,0,2771664673172,[(5, 857018940)],[13,15,31,47,63,79,95,111,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,346493793269,0,2770521981252,[(13, 1142691920),(7, 1142691920)],[15,31,47,63,79,95,111,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,346779466249,0,2771664673172,[(3, 857018940)],[19,23,31,63,95,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,346493793269,0,2770521981252,[(19, 1142691920),(7, 1142691920)],[23,31,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,346208120289,0,2769093616352,[(23, 1428364900),(15, 1428364900)],[31,63,95,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,346208120289,0,2769093616352,[(15, 1428364900)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,345922447309,0,2767379578472,[(47, 1714037880),(31, 1714037880)],[63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,346208120289,0,2769093616352,[(15, 3823960593350)],[79,95,111,127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,345922447309,0,2767379578472,[(79, 1714037880),(31, 3824246266330)],[95,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,345922447309,0,2767379578472,[(79, 1714037880),(47, 1714037880)],[111,127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,345636774329,0,2765379867612,[(111, 1999710860),(95, 1999710860),(63, 1999710860)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,345636774329,0,3110445295981,[(63, 1999710860)],[191,255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,345351101349,0,3108159912141,[(191, 2285383840),(127, 2285383840)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨19,285672980,0,2571056820,[(127, 2762808810792)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(383, 2571056820),(255, 3108159912141)],[511]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,47,63,79,95,111,127,191,255,383]⟩
def initial : Sparse.Cells := [(20, 81, 22338144400458),(19, 34, 13774939693892),(18, 47, -137607727095941),(17, 13, -57554580263385),(16, 34, -80160559873036),(15, 8, -14760316002996),(14, 13, -7887657534715),(13, 4, 258050303882),(12, 13, -57580576504565),(11, 4, -15032078609918),(10, 9, -42570780387087),(9, 5, -27545843601669),(8, 2, -13353583761780),(7, 4, -15037792069518),(6, 1, -844389537709),(5, 3, -14197973299489),(4, 1, -845246556649),(3, 2, -13355297799660),(2, 1, -6678220245790),(1, 1, -6678220245790),(0, 1, -6678505918770)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,140,[]⟩]
def batchB001 : List Choice := [⟨5,21,[]⟩,⟨7,31,[]⟩,⟨13,6,[]⟩,⟨15,13,[]⟩]
def batchB005 : List Choice := [⟨19,43,[]⟩,⟨23,14,[]⟩,⟨31,8,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB005))⟩
end NOTTKernel.R09911

namespace NOTTKernel.R09911
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09911

namespace NOTTKernel.R09911
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09911

namespace NOTTKernel.R09911
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09911

namespace NOTTKernel.R09911
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 16, 205686662967123068645037905280066963328373986281247214026220304772045060048037916985458985399354829239429298781869102720795580570403768296129355916689645557246527751926638763653722223821297768448699626806705467309944918213691982098848283862923808282909801948979522709776229214991927674675329830521442005301749180755589250691189565017037281164262672756617037970345189863514884011358793643723780996836190266576236016770878053850838938200538532914545298399284705592967767780136343154645617218440333216876168288707671985439499338912063211350364180)] 9 59121160635811556679718287363)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 10, 2945793830757481869444495382448192760569537936432021885318404393174650970408551156644698386843256844988995907916511970134023056561566654313735192009421991059089663752932962395388431565327387574264893658286518494595807763943001426642152866103580727673595835874897601631182710822482978129888212855157627136750481428)] 2 391231),(Sparse.frame 126 [(4503599627370496, 10, 9420600778210956923473069813819434365429289707426675465320729700282838019025098586935092262232365246598734657226146845150560544289793539646855642137284941042791230176803379920098196834823501642666327087925849032767315570335902996838476351900767229336354264138618889248269040250143817496955383656217982857984478182861631359712112994703856480276)] 4 1640941811735),(Sparse.frame 127 [(2251799813685248, 16, 205686662967123068645037905280066963328373986281247214026220304772045060048037916985458985399354829239429298781869102720795580570403768296129355916689645557246527751926638763653722223821297768448699626806705467309944918213691982098848283862923808282909801948979522709776229214991927674675329830521442005301749180755589250691189565017037281164262672756617037970345189863514884011358793643723780996836190266576236016770878053850838938200538532914545298399284705592967767780136343154645617218440333216876168288707671985439499338912063211350364180)] 5 3360648897558551)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 140 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 44 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09911

namespace NOTTKernel.R09911
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09911

namespace NOTTKernel.R09911
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09911

namespace NOTTKernel.R09911
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09911

namespace NOTTKernel.R09911
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB005))
end NOTTKernel.R09911

namespace NOTTKernel.R09911
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,15,63,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09911
