import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,21,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001835489608,[],[[468430473387400000,0,3,4],[119547921954400000,0,5,6],[362809396305200000,0,6,7],[4923515197310000000,1,7],[2294362010000000,1,0],[2294362010000000,1,1],[2294362010000000,1,2],[2294362010000000,1,3],[2294362010000000,1,4],[2294362010000000,1,5],[2294362010000000,1,6]]⟩
def wire : List Int := (([8,7,-7789797541672,27,0,0,0,493957573138,0,0,1,1,0,493728136937,0,1,0,229436201,2,1,0,493728136937,0,1,0,229436201,3,2,1,493498700736,0,2,2,458872402,1,458872402,5,2,1,493498700736,0,1,1,458872402,7,3,1,493269264535] ++ ([0,2,5,688308603,3,688308603,11,3,1,493269264535,0,1,3,688308603,15,4,1,493039828334,0,2,11,917744804,7,917744804,21,3,1,493269264535,0,1,5,4684993042477,23,4,1,493039828334,0,2,21,917744804,7,4685222478678,31,5,1,492810392133,0,2] ++ [23,1147181005,15,1147181005,37,3,1,493269264535,0,1,5,688308603,39,4,1,493039828334,0,2,37,917744804,7,917744804,47,5,1,492810392133,0,2,39,1147181005,15,1147181005,53,4,1,493039828334,0,2,37,4685222478678,21,917744804,55,5,1,492810392133,0,3])) ++ ([53,1147181005,39,4685451914879,23,1147181005,63,6,1,492580955932,0,3,55,1376617206,47,1376617206,31,1376617206,85,4,1,493039828334,0,1,21,1196396964348,87,5,1,492810392133,0,2,85,1147181005,23,1196626400549,95,6,1,492580955932,0,2,87,1376617206,31,1196855836750,117,5] ++ ([1,492810392133,0,2,85,1147181005,53,1147181005,119,6,1,492580955932,0,3,117,1376617206,87,1376617206,55,1376617206,127,7,1,492351519731,0,3,119,1606053407,95,1606053407,63,1606053407,159,6,1,458872402,0,1,31,6582203081438,191,7,1,229436201,0,2,159,1606053407] ++ [63,7074554601169,223,7,1,229436201,0,2,159,1197085272951,95,3446460638117,255,8,1,0,0,3,223,1835489608,191,1835489608,127,3938812157848])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,159,191,223,255],27,255,-7789797541672,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,493957573138,0,3945236371476,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,159,191,223,255]⟩] (HAppend.hAppend [⟨1,493728136937,0,3945006935275,[(0, 229436201)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,159,191,223,255]⟩] [⟨2,493728136937,0,3945006935275,[(0, 229436201)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255]⟩])) (HAppend.hAppend [⟨3,493498700736,0,3944548062873,[(2, 458872402),(1, 458872402)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,493498700736,0,3944548062873,[(1, 458872402)],[5,7,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,493269264535,0,3943859754270,[(5, 688308603),(3, 688308603)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,493269264535,0,3943859754270,[(3, 688308603)],[11,15,31,47,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,493039828334,0,3942942009466,[(11, 917744804),(7, 917744804)],[15,31,47,63,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,493269264535,0,3943859754270,[(5, 4684993042477)],[21,23,31,53,55,63,85,87,95,117,119,127,159,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,493039828334,0,3942942009466,[(21, 917744804),(7, 4685222478678)],[23,31,55,63,87,95,119,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,492810392133,0,3941794828461,[(23, 1147181005),(15, 1147181005)],[31,63,95,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,493269264535,0,3943859754270,[(5, 688308603)],[37,39,47,53,55,63,117,119,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,493039828334,0,3942942009466,[(37, 917744804),(7, 917744804)],[39,47,55,63,119,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,492810392133,0,3941794828461,[(39, 1147181005),(15, 1147181005)],[47,63,127,191,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,493039828334,0,3942942009466,[(37, 4685222478678),(21, 917744804)],[53,55,63,117,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,492810392133,0,3941794828461,[(53, 1147181005),(39, 4685451914879),(23, 1147181005)],[55,63,119,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,492580955932,0,3940418211255,[(55, 1376617206),(47, 1376617206),(31, 1376617206)],[63,127,191,255]⟩] (List.replicate 21 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,493039828334,0,3450819925936,[(21, 1196396964348)],[85,87,95,117,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,492810392133,0,3449672744931,[(85, 1147181005),(23, 1196626400549)],[87,95,119,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,492580955932,0,3448296127725,[(87, 1376617206),(31, 1196855836750)],[95,127,223,255]⟩] (List.replicate 21 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,492810392133,0,3941794828461,[(85, 1147181005),(53, 1147181005)],[117,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,492580955932,0,3940418211255,[(117, 1376617206),(87, 1376617206),(55, 1376617206)],[119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,492351519731,0,3938812157848,[(119, 1606053407),(95, 1606053407),(63, 1606053407)],[127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,458872402,0,3441543015,[(31, 6582203081438)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,229436201,0,1835489608,[(159, 1606053407),(63, 7074554601169)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,229436201,0,1835489608,[(159, 1197085272951),(95, 3446460638117)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(223, 1835489608),(191, 1835489608),(127, 3938812157848)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,159,191,223]⟩
def initial : Sparse.Cells := [(26, 120, 55835006640852),(25, 23, 16829799408890),(24, 37, 53602669587528),(23, 9, 7899842680525),(22, 60, -251036321202926),(21, 18, -48639268339122),(20, 3, -8110674574805),(19, 14, -50094259661832),(18, 5, -9532860226195),(17, 1, -1907719226244),(16, 28, -152399156406392),(15, 10, -31020512647830),(14, 2, -6206396891576),(13, 9, -70077203987913),(12, 4, -31150012718648),(11, 1, -7788420924466),(10, 9, -51339985052417),(9, 4, -12412793783152),(8, 1, -3104116190592),(7, 5, -38937515898310),(6, 2, -15576841848932),(5, 3, -23365262773398),(4, 1, -7789109233069),(3, 2, -15578218466138),(2, 1, -7789568105471),(1, 1, -7789568105471),(0, 1, -7789797541672)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,74,[]⟩]
def batchB001 : List Choice := [⟨5,47,[]⟩,⟨7,24,[]⟩]
def hB003P00000_1 : List Nat := [1,2,21,24,26,37,40,54,57,59,77,80,87,93]
def hB003P00000_2 : List Nat := [98,101]
def batchB003 : List Choice := [⟨11,102,(HAppend.hAppend hB003P00000_1 hB003P00000_2)⟩]
def batchB004 : List Choice := [⟨15,36,[1,16,23,29,35]⟩,⟨21,6,[]⟩,⟨23,4,[]⟩,⟨31,4,[]⟩,⟨37,13,[]⟩,⟨39,8,[]⟩,⟨47,6,[]⟩,⟨53,3,[]⟩,⟨55,2,[]⟩,⟨63,2,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩]
def batchB016 : List Choice := [⟨95,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB016)))⟩
end NOTTKernel.R08320

namespace NOTTKernel.R08320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08320

namespace NOTTKernel.R08320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08320

namespace NOTTKernel.R08320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08320

namespace NOTTKernel.R08320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08320

namespace NOTTKernel.R08320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08320

namespace NOTTKernel.R08320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 11, 1962678421683375414365399112008693391434862825749424330527365019544111994911507299125937301907459081625457406474175447251539812645551462630874269027993224479885401418308765787306893153125961671883805158526905164088544746620139375824212328685501169608993987428419124436694730049986292723317379421030895828158656188692179597675050394723625618465979849931292344777486228086810)] 7 9374369833872831576075)]
theorem rootB003 : Sparse.beginGate view 11 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(562949953421312, 4, 18632330762744236706065643447866475260992992420158095533729744994284612893368412940118439487163383144833189519536855967235634135066)] 1 127),(Sparse.frame 127 [(2251799813685248, 11, 1962678421683375414365399112008693391434862825749424330527365019544111994911507299125937301907459081625457406474175447251539812645551462630874269027993224479885401418308765787306893153125961671883805158526905164088544746620139375824212328685501169608993987428419124436694730049986292723317379421030895828158656188692179597675050394723625618465979849931292344777486228086810)] 2 260191)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  FilterStep.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 hB003P00000_2 [] 102 :=
  FilterStep.segment view sB003P00000_1 96 hB003P00000_2 [] 6 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08320

namespace NOTTKernel.R08320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R08320

namespace NOTTKernel.R08320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08320

namespace NOTTKernel.R08320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08320

namespace NOTTKernel.R08320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB004 passB016)))
end NOTTKernel.R08320

namespace NOTTKernel.R08320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,21,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08320
