import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,13],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001932630183,[],[[357492576409600000,0,1,2],[290371847168100000,0,4,5],[303635645278300000,0,5,6],[503672821300000,4,5,6],[23998129161400000000,25,6,20,157],[2760900260000000,1,0],[2760900260000000,1,1],[2760900260000000,1,2],[2760900260000000,1,3],[2760900260000000,1,4],[2760900260000000,1,5],[2760900260000000,1,6]]⟩
def wire : List Int := (([7,4,-6951262132288,24,0,0,0,481895213408,0,0,1,1,1,481619123382,0,1,0,276090026,2,1,1,481619123382,0,1,0,276090026,3,2,1,481343033356,0,2,2,552180052,1,552180052,5,2,1,481709707170,0,1,1,3574744596520,7,3,1,481433617144] ++ [0,2,5,828270078,3,-271751364,9,2,1,481343033356,0,1,1,552180052,11,3,1,481066943330,0,2,9,828270078,3,828270078,13,3,1,481800290958,0,2,9,3573553991290,5,-271751364,15,4,1,481524200932,0,3,13,1104360104,11,-1829030408,7,-362335152,23,4]) ++ ([1,481157527118,0,1,7,1104360104,31,5,1,481248110906,0,2,23,-452918940,15,1380450130,37,3,1,476030215118,0,1,5,2920756947837,39,4,1,475754125092,0,2,37,1104360104,7,2926436439889,45,4,1,476120798906,0,2,37,-362335152,13,2926436439889,47,5,1,475844708880] ++ ([0,3,45,1380450130,39,-452918940,15,2932115931941,55,5,1,475478035066,0,2,39,1380450130,23,28397460260,63,6,1,475568618854,0,3,55,-543502728,47,1656540156,31,34076952312,77,4,1,6231672104,0,1,13,4938630928199,79,5,1,5955582078,0,2,77,1380450130,15,5414199547053] ++ [95,6,1,5679492052,0,2,79,1656540156,31,5889768165907,109,5,1,552180052,0,2,77,2932115931941,45,2377843094270,111,6,1,276090026,0,3,109,1656540156,79,2937795423993,47,2853411713124,127,7,1,0,0,3,111,1932630182,95,39756444364,63,3328980331978])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127],24,127,-6951262132288,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,481895213408,0,3358495168328,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127]⟩] [⟨1,481619123382,0,3358219078302,[(0, 276090026)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127]⟩]) (HAppend.hAppend [⟨2,481619123382,0,3358219078302,[(0, 276090026)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127]⟩] (HAppend.hAppend [⟨3,481343033356,0,3357666898250,[(2, 552180052),(1, 552180052)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,481709707170,0,3358766919692,[(1, 3574744596520)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,481433617144,0,3357938649614,[(5, 828270078),(3, -271751364)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,481343033356,0,3363436974090,[(1, 552180052)],[9,11,13,15,31,45,47,63,77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,481066943330,0,3362608704012,[(9, 828270078),(3, 828270078)],[11,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,481800290958,0,3365542094524,[(9, 3573553991290),(5, -271751364)],[13,15,31,45,47,63,77,79,95,109,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,481524200932,0,3364437734420,[(13, 1104360104),(11, -1829030408),(7, -362335152)],[15,31,47,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,481157527118,0,3356834289510,[(7, 1104360104)],[23,31,55,63,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,481248110906,0,3363057284290,[(23, -452918940),(15, 1380450130)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,476030215118,0,2381069929456,[(5, 2920756947837)],[37,39,45,47,55,63,109,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,475754125092,0,2854891424366,[(37, 1104360104),(7, 2926436439889)],[39,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,476120798906,0,2381432264608,[(37, -362335152),(13, 2926436439889)],[45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,475844708880,0,2855344343306,[(45, 1380450130),(39, -452918940),(15, 2932115931941)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,475478035066,0,3328436829250,[(39, 1380450130),(23, 28397460260)],[55,63,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,475568618854,0,3328980331978,[(55, -543502728),(47, 1656540156),(31, 34076952312)],[63,127]⟩] (List.replicate 13 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,6231672104,0,42793434650,[(13, 4938630928199)],[77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,5955582078,0,41412984520,[(77, 1380450130),(15, 5414199547053)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,5679492052,0,39756444364,[(79, 1656540156),(31, 5889768165907)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨21,552180052,0,3589170338,[(77, 2932115931941),(45, 2377843094270)],[109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨22,276090026,0,1932630182,[(109, 1656540156),(79, 2937795423993),(47, 2853411713124)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(111, 1932630182),(95, 39756444364),(63, 3328980331978)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111]⟩
def initial : Sparse.Cells := [(23, 84, 52121494873904),(22, 30, 56777097256880),(21, 5, 14765262913759),(20, 21, 4213615565901),(19, 10, 1556826441350),(18, 2, 3123868788372),(17, 33, -119618433141255),(16, 7, -26134692362146),(15, 15, -31732404735799),(14, 3, -1356367021305),(13, 4, -8951895220946),(12, 1, -455484497905),(11, 11, -62147226101986),(10, 3, -17273511322500),(9, 8, -44883399623706),(8, 2, -6753393068026),(7, 3, -20848816776396),(6, 1, -6950433862210),(5, 3, -17276824402812),(4, 1, -3376241445742),(3, 2, -13900867724420),(2, 1, -6950986042262),(1, 1, -6950986042262),(0, 1, -6951262132288)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,49,[]⟩]
def hB001P00000_1 : List Nat := [1,35,36,37,38,39,40,41,43,69,70,71,72,73,89,94]
def hB001P00000_2 : List Nat := [101,102,103,104,105,106,107,108,109]
def batchB001 : List Choice := [⟨2,115,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,44,[40,41,42,43]⟩,⟨5,16,[]⟩,⟨7,14,[]⟩,⟨9,18,[]⟩]
def batchB006 : List Choice := [⟨11,10,[]⟩,⟨13,3,[]⟩,⟨15,4,[]⟩,⟨23,8,[]⟩,⟨31,2,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R00984

namespace NOTTKernel.R00984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00984

namespace NOTTKernel.R00984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00984

namespace NOTTKernel.R00984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00984

namespace NOTTKernel.R00984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00984

namespace NOTTKernel.R00984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 15, 18851016624724706088134696619345843513069822932849772897989078848611380276627574333520656804545743335493326701844776921094738413020165590394516605299009393774163781842340483100245633527729658316047434996982605251981172592714562384736274909838700339254274236779868137497865132697660094946392527969699134379472234841049010418149553708232867462187759395391203531704662495389103159517831704748919391803288971913291389474966953163670005185130282190211102623211588671493813795699847728706031310583786799127)] 12 210099836884481828993458442996839094274)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 15, 18851016624724706088134696619345843513069822932849772897989078848611380276627574333520656804545743335493326701844776921094738413020165590394516605299009393774163781842340483100245633527729658316047434996982605251981172592714562384736274909838700339254274236779868137497865132697660094946392527969699134379472234841049010418149553708232867462187759395391203531704662495389103159517831704748919391803288971913291389474966953163670005185130282190211102623211588671493813795699847728706031310583786799127)] 5 1390324094171175)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 115 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 19 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00984

namespace NOTTKernel.R00984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R00984

namespace NOTTKernel.R00984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00984

namespace NOTTKernel.R00984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00984

namespace NOTTKernel.R00984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB006))
end NOTTKernel.R00984

namespace NOTTKernel.R00984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,13],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00984
