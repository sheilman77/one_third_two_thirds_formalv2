import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,3,15,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004351654408,[],[[360936268994400000,0,1,2],[322099343913700000,0,4,5],[286491028907400000,0,5,6],[3052775386460000000,1,7],[5439568010000000,1,0],[5439568010000000,1,1],[5439568010000000,1,2],[5439568010000000,1,3],[5439568010000000,1,4],[5439568010000000,1,5],[5439568010000000,1,6]]⟩
def wire : List Int := (([8,2,-6113117434643,26,0,0,0,309085236253,0,0,1,1,0,308541279452,0,1,0,543956801,2,1,1,308541279452,0,1,0,543956801,3,2,1,307997322651,0,2,2,1087913602,1,1087913602,5,2,1,307997322651,0,1,1,3610450603546,7,3,1,307453365850] ++ ([0,2,5,1631870403,3,1631870403,9,2,1,307997322651,0,1,1,1087913602,11,3,1,307453365850,0,2,9,1631870403,3,1631870403,13,3,1,307453365850,0,2,9,3610994560347,5,1631870403,15,4,1,306909409049,0,3,13,2175827204,11,2175827204,7,2175827204,21,3] ++ [1,307453365850,0,1,5,1631870403,23,4,1,306909409049,0,2,21,2175827204,7,2175827204,29,4,1,306909409049,0,2,21,2175827204,13,2175827204,31,5,1,306365452248,0,3,29,2719784005,23,2719784005,15,2719784005,35,3,1,307453365850,0,1,3,3222625309540,39,4])) ++ ([1,306909409049,0,2,35,2175827204,7,3223169266341,43,4,1,306909409049,0,2,35,2175827204,11,3223169266341,47,5,1,306365452248,0,3,43,2719784005,39,2719784005,15,3223713223142,55,5,1,306365452248,0,2,39,2719784005,23,2719784005,63,6,1,305821495447,0,3,55,3263740806] ++ ([47,3263740806,31,3263740806,79,5,1,306365452248,0,1,15,2867630073079,95,6,1,305821495447,0,2,79,3263740806,31,2868174029880,111,6,1,305821495447,0,2,79,3224257179943,47,3263740806,127,7,1,305277538646,0,3,111,3807697607,95,3807697607,63,3807697607,223,7,1,543956801] ++ [0,1,95,2136942770522,255,8,1,0,0,2,223,4351654408,127,2442220309168])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,79,95,111,127,223,255],26,255,-6113117434643,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,309085236253,0,2457451099596,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨1,308541279452,0,2456907142795,[(0, 543956801)],[1,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,79,95,111,127,223,255]⟩] [⟨2,308541279452,0,2456907142795,[(0, 543956801)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend [⟨3,307997322651,0,2455819229193,[(2, 1087913602),(1, 1087913602)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,307997322651,0,2455819229193,[(1, 3610450603546)],[5,7,13,15,21,23,29,31,39,47,55,63,79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,307453365850,0,2454187358790,[(5, 1631870403),(3, 1631870403)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,307997322651,0,2455819229193,[(1, 1087913602)],[9,11,13,15,29,31,43,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,307453365850,0,2454187358790,[(9, 1631870403),(3, 1631870403)],[11,15,31,43,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,307453365850,0,2454187358790,[(9, 3610994560347),(5, 1631870403)],[13,15,29,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,306909409049,0,2452011531586,[(13, 2175827204),(11, 2175827204),(7, 2175827204)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,307453365850,0,2454187358790,[(5, 1631870403)],[21,23,29,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,306909409049,0,2452011531586,[(21, 2175827204),(7, 2175827204)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,306909409049,0,2452011531586,[(21, 2175827204),(13, 2175827204)],[29,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,306365452248,0,2449291747581,[(29, 2719784005),(23, 2719784005),(15, 2719784005)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,307453365850,0,2454187358790,[(3, 3222625309540)],[35,39,43,47,55,63,111,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,306909409049,0,2452011531586,[(35, 2175827204),(7, 3223169266341)],[39,47,55,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,306909409049,0,2452011531586,[(35, 2175827204),(11, 3223169266341)],[43,47,63,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,306365452248,0,2449291747581,[(43, 2719784005),(39, 2719784005),(15, 3223713223142)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,306365452248,0,2449291747581,[(39, 2719784005),(23, 2719784005)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,305821495447,0,2446028006775,[(55, 3263740806),(47, 3263740806),(31, 3263740806)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,306365452248,0,2144558165736,[(15, 2867630073079)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,305821495447,0,2141294424930,[(79, 3263740806),(31, 2868174029880)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,305821495447,0,2446028006775,[(79, 3224257179943),(47, 3263740806)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,305277538646,0,2442220309168,[(111, 3807697607),(95, 3807697607),(63, 3807697607)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨24,543956801,0,4351654408,[(95, 2136942770522)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 4351654408),(127, 2442220309168)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(25, 114, 47590957907452),(24, 23, 14406640098186),(23, 91, -189157818376406),(22, 26, -26713402327610),(21, 23, -34743043623820),(20, 8, -15092294278600),(19, 42, -128047872907213),(18, 9, -28011567478135),(17, 18, -37473912823062),(16, 5, -14433422137480),(15, 5, -10824059447536),(14, 2, -5777720509400),(13, 15, -62699469719868),(12, 3, -7494945530067),(11, 4, -17211986086644),(10, 1, -2500491003893),(9, 8, -38033334863232),(8, 2, -5000982007786),(7, 3, -18329561081511),(6, 1, -6111485564240),(5, 3, -14720198391567),(4, 1, -2502122874296),(3, 2, -12222971128480),(2, 1, -6112573477842),(1, 1, -6112573477842),(0, 1, -6113117434643)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,145,[]⟩]
def batchB001 : List Choice := [⟨3,67,[]⟩]
def batchB002 : List Choice := [⟨5,30,[]⟩,⟨7,20,[]⟩,⟨9,28,[]⟩]
def batchB005 : List Choice := [⟨11,15,[]⟩,⟨13,8,[]⟩,⟨15,8,[]⟩,⟨21,16,[]⟩,⟨23,8,[]⟩,⟨29,3,[]⟩,⟨31,2,[]⟩,⟨35,4,[]⟩,⟨39,2,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R03186

namespace NOTTKernel.R03186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03186

namespace NOTTKernel.R03186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03186

namespace NOTTKernel.R03186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03186

namespace NOTTKernel.R03186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 19, 105591928171800635600192399457866843271730076179474696015812289968362937683318764945597478108998803865835946970025671858753713023117504440815362267025380597889387103817350515165140702540578508836543395491355342229497820445588823917793662675189432742658734658655090517477690720509355981950659005386712718087233720661000177840757583665384570531225848292803849695222558266168062921922378342287698314697948632285405953170664451384533402097212734068746552271921920104147255393167597830697230516683397086796960316283205976008166025987740794690236043786708660071318578886341497628512253070212204609145099974318464539605773099719249421412691235671244825)] 13 343150901972596962812954308896495817988098)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 18, 55619802397079219465140792308958508302200287806886539753028684496991921639172319137924761192665248052911113653515921120657065039338480356302722601552278881682607595414021080499889730255530060340846359165747404033965272637577100153394040432611409164248091497527068521545279754947966426424372242187895475436942218987068139247657796259910237444497442546904234958335393449298737396971725955709983597529232958600253744100226722676727810985396552535603286712629109636580674140862330348457945986502148290234142025185608568426047676842011347940810595517020437525932297743560897149842155168840390281600526912498987153352590184473)] 5 1108780364421159),(Sparse.frame 127 [(2251799813685248, 19, 105591928171800635600192399457866843271730076179474696015812289968362937683318764945597478108998803865835946970025671858753713023117504440815362267025380597889387103817350515165140702540578508836543395491355342229497820445588823917793662675189432742658734658655090517477690720509355981950659005386712718087233720661000177840757583665384570531225848292803849695222558266168062921922378342287698314697948632285405953170664451384533402097212734068746552271921920104147255393167597830697230516683397086796960316283205976008166025987740794690236043786708660071318578886341497628512253070212204609145099974318464539605773099719249421412691235671244825)] 11 81813550465726128295172288154720263)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 145 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 49 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03186

namespace NOTTKernel.R03186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03186

namespace NOTTKernel.R03186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03186

namespace NOTTKernel.R03186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03186

namespace NOTTKernel.R03186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03186

namespace NOTTKernel.R03186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R03186

namespace NOTTKernel.R03186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,3,15,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03186
