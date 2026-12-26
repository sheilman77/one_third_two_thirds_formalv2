import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003147546624,[],[[304035680789200000,0,3,4],[660337510036900000,0,4,5],[3566615350670000000,1,7],[3934433280000000,1,0],[3934433280000000,1,1],[3934433280000000,1,2],[3934433280000000,1,3],[3934433280000000,1,4],[3934433280000000,1,5],[3934433280000000,1,6]]⟩
def wire : List Int := (([8,7,-6571227309684,23,0,0,0,359415638363,0,0,1,1,0,359022195035,0,1,0,393443328,2,1,0,359022195035,0,1,0,393443328,3,2,1,358628751707,0,2,2,786886656,1,786886656,5,2,1,358628751707,0,1,1,786886656,7,3,1,358235308379] ++ [0,2,5,1180329984,3,1180329984,11,3,1,358235308379,0,1,3,1180329984,15,4,1,357841865051,0,2,11,1573773312,7,1573773312,21,3,1,358235308379,0,1,5,3041537137876,23,4,1,357841865051,0,2,21,1573773312,7,3041930581204,31,5,1,357448421723,0,2]) ++ ([23,1967216640,15,1967216640,37,3,1,358235308379,0,1,5,6604555430353,39,4,1,357841865051,0,2,37,1573773312,7,6604948873681,47,5,1,357448421723,0,2,39,1967216640,15,6605342317009,53,4,1,357841865051,0,2,37,3041930581204,21,1573773312,55,5,1,357448421723,0,3] ++ ([53,1967216640,39,3042324024532,23,1967216640,63,6,1,357054978395,0,3,55,2360659968,47,2360659968,31,2360659968,79,5,1,357448421723,0,1,15,1967216640,95,6,1,357054978395,0,2,79,2360659968,31,2360659968,111,6,1,357054978395,0,2,79,6605735760337,47,2360659968,127,7] ++ [1,356661535067,0,3,111,2754103296,95,2754103296,63,2754103296,191,7,1,393443328,0,1,63,2496630745469,255,8,1,0,0,2,191,3147546624,127,2853292280536])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,191,255],23,255,-6571227309684,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,359415638363,0,2508040601981,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,191,255]⟩] [⟨1,359022195035,0,2507647158653,[(0, 393443328)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,359022195035,0,2507647158653,[(0, 393443328)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend [⟨3,358628751707,0,2506860271997,[(2, 786886656),(1, 786886656)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,358628751707,0,2506860271997,[(1, 786886656)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,358235308379,0,2505679942013,[(5, 1180329984),(3, 1180329984)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,358235308379,0,2505679942013,[(3, 1180329984)],[11,15,31,47,63,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,357841865051,0,2504106168701,[(11, 1573773312),(7, 1573773312)],[15,31,47,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,358235308379,0,2505679942013,[(5, 3041537137876)],[21,23,31,53,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,357841865051,0,2504106168701,[(21, 1573773312),(7, 3041930581204)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,357448421723,0,2502138952061,[(23, 1967216640),(15, 1967216640)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,358235308379,0,2505679942013,[(5, 6604555430353)],[37,39,47,53,55,63,111,127,191,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,357841865051,0,2504106168701,[(37, 1573773312),(7, 6604948873681)],[39,47,55,63,111,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,357448421723,0,2502138952061,[(39, 1967216640),(15, 6605342317009)],[47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,357841865051,0,2504106168701,[(37, 3041930581204),(21, 1573773312)],[53,55,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,357448421723,0,2502138952061,[(53, 1967216640),(39, 3042324024532),(23, 1967216640)],[55,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,357054978395,0,2499778292093,[(55, 2360659968),(47, 2360659968),(31, 2360659968)],[63,127,191,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,357448421723,0,2858407043800,[(15, 1967216640)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,357054978395,0,2856046383832,[(79, 2360659968),(31, 2360659968)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,357054978395,0,2856046383832,[(79, 6605735760337),(47, 2360659968)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,356661535067,0,2853292280536,[(111, 2754103296),(95, 2754103296),(63, 2754103296)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,393443328,0,3147546624,[(63, 2496630745469)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 3147546624),(127, 2853292280536)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(22, 84, 53276501758374),(21, 28, 21154887594498),(20, 56, -127750884851612),(19, 14, 565741408022),(18, 14, -79720082765576),(17, 5, -32826628298820),(16, 28, -48750773278634),(15, 10, -2232813016875),(14, 2, -450497036655),(13, 9, 342444965445),(12, 4, 144328895860),(11, 1, 34508450653),(10, 9, -46926503706308),(9, 4, -14107744274048),(8, 1, -3528509841824),(7, 5, -32836464382020),(6, 2, -13137733299432),(5, 3, -19706599949148),(4, 1, -6570046979700),(3, 2, -13140093959400),(2, 1, -6570833866356),(1, 1, -6570833866356),(0, 1, -6571227309684)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [59,80]
def hB000P00000_2 : List Nat := [106,115]
def batchB000 : List Choice := [⟨3,116,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,74,[]⟩]
def batchB002 : List Choice := [⟨7,41,[31]⟩]
def batchB003 : List Choice := [⟨11,54,[1,22,43,44,51]⟩,⟨15,20,[10,19]⟩,⟨21,13,[]⟩]
def batchB006 : List Choice := [⟨23,8,[]⟩,⟨31,8,[1]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,5,[4]⟩,⟨95,3,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB006)))⟩
end NOTTKernel.R08308

namespace NOTTKernel.R08308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08308

namespace NOTTKernel.R08308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08308

namespace NOTTKernel.R08308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08308

namespace NOTTKernel.R08308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 16, 201814861934272754443036973122670523840534126904727452104194524634934601964609684298873548623481034043596850580508534731972837427149422364755500187765040434020100594981606815579593629343853838747806067978594082749663312569352699278781893475605290748192858362184443773222929595646672438523048730930117291630929991968476567735903668254067156976764939160896777400558297631194445161120725055338441549413847378359453148889046236747624646404647110275569436393591293410405259052102247471097907027683827912811152264766582426687676422664741999370936342)] 8 14361824396348470430021635)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 10, 34023925525174349407407451098837307277052162129165310762514731101228035560846104674798575808450718142824740463700637644165240001403684191089040716161224031679230443210886816691877975464156732546356172623463589202256637809341254834440169167344394715239156207501923243954614886467847602381038448656709695575125867678229198027630339276483494207510)] 3 398620703),(Sparse.frame 127 [(2251799813685248, 16, 201814861934272754443036973122670523840534126904727452104194524634934601964609684298873548623481034043596850580508534731972837427149422364755500187765040434020100594981606815579593629343853838747806067978594082749663312569352699278781893475605290748192858362184443773222929595646672438523048730930117291630929991968476567735903668254067156976764939160896777400558297631194445161120725055338441549413847378359453148889046236747624646404647110275569436393591293410405259052102247471097907027683827912811152264766582426687676422664741999370936342)] 4 816375199767)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 116 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 20 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08308

namespace NOTTKernel.R08308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R08308

namespace NOTTKernel.R08308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08308

namespace NOTTKernel.R08308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08308

namespace NOTTKernel.R08308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08308

namespace NOTTKernel.R08308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08308

namespace NOTTKernel.R08308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB006)))
end NOTTKernel.R08308

namespace NOTTKernel.R08308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08308
