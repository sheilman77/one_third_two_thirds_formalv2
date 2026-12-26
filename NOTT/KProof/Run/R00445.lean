import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,50],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10078927776669,[],[[2700000000000000,12,2,5],[2300000000000000,12,3,5],[250000000000000000000,25,6,20,157],[112753966670000000,1,0],[112753966670000000,1,1],[112753966670000000,1,2],[112753966670000000,1,3],[112753966670000000,1,4],[112753966670000000,1,5],[112753966670000000,1,6]]⟩
def wire : List Int := (([7,4,-30445162893025,30,0,0,0,5078927776669,0,0,1,1,1,5067652380002,0,1,0,11275396667,2,1,1,5067652380002,0,1,0,11275396667,3,2,1,5056376983335,0,2,2,22550793334,1,22550793334,5,2,1,2356376983335,0,1,1,5422550793334,7,3,1,2345101586668] ++ ([0,2,5,33826190001,3,8133826190001,9,2,1,2756376983335,0,1,1,4622550793334,11,3,1,2745101586668,0,2,9,33826190001,3,6933826190001,13,3,1,45101586668,0,2,9,8133826190001,5,6933826190001,15,4,1,33826190001,0,3,13,45101586668,11,10845101586668,7,9245101586668,18,2] ++ [1,5056376983335,0,1,2,22550793334,19,3,1,5045101586668,0,2,18,33826190001,3,33826190001,23,4,1,2333826190001,0,2,19,10845101586668,7,45101586668,27,4,1,2733826190001,0,2,19,9245101586668,11,45101586668,31,5,1,22550793334,0,3,27,13556376983335,23,11556376983335,15,56376983335])) ++ (([34,2,1,10056376983335,0,1,2,-9977449206666,35,3,1,10045101586668,0,2,34,33826190001,3,-14966173809999,39,4,1,7333826190001,0,2,35,10845101586668,7,-19954898413332,43,4,1,7733826190001,0,2,35,9245101586668,11,-19954898413332,47,5,1,5022550793334,0,3,43,13556376983335,39,11556376983335] ++ [15,-24943623016665,50,3,1,10045101586668,0,2,34,33826190001,18,-14966173809999,51,4,1,10033826190001,0,3,50,45101586668,35,45101586668,19,-19954898413332,55,5,1,7322550793334,0,3,51,13556376983335,39,56376983335,23,-24943623016665,59,5,1,7722550793334,0,3,51,11556376983335,43,56376983335,27,-24943623016665]) ++ ([63,6,1,5011275396667,0,4,59,16267652380002,55,13867652380002,47,67652380002,31,-29932347619998,114,4,1,5033826190001,0,1,50,20045101586668,115,5,1,5022550793334,0,2,114,56376983335,51,25056376983335,119,6,1,2311275396667,0,2,115,16267652380002,55,30067652380002,123,6,1,2711275396667,0,2] ++ [115,13867652380002,59,30067652380002,127,7,1,0,0,3,123,18978927776669,119,16178927776669,63,35078927776669])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,114,115,119,123,127],30,127,-30445162893025,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5078927776669,0,17615711106676,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,114,115,119,123,127]⟩] (HAppend.hAppend [⟨1,5067652380002,0,17604435710009,[(0, 11275396667)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩] [⟨2,5067652380002,0,22604435710009,[(0, 11275396667)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,114,115,119,123,127]⟩])) (HAppend.hAppend [⟨3,5056376983335,0,22581884916675,[(2, 22550793334),(1, 22550793334)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2356376983335,0,12181884916675,[(1, 5422550793334)],[5,7,13,15,23,31,39,47,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2345101586668,0,14448058726674,[(5, 33826190001),(3, 8133826190001)],[7,15,23,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2756376983335,0,13381884916675,[(1, 4622550793334)],[9,11,13,15,27,31,43,47,59,63,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2745101586668,0,16048058726674,[(9, 33826190001),(3, 6933826190001)],[11,15,27,31,43,47,59,63,123,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,45101586668,0,5248058726674,[(9, 8133826190001),(5, 6933826190001)],[13,15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,33826190001,0,5202957140006,[(13, 45101586668),(11, 10845101586668),(7, 9245101586668)],[15,31,47,63,127]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,5056376983335,0,27581884916675,[(2, 22550793334)],[18,19,23,27,31,50,51,55,59,63,114,115,119,123,127]⟩] [⟨11,5045101586668,0,27548058726674,[(18, 33826190001),(3, 33826190001)],[19,23,27,31,51,55,59,63,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,2333826190001,0,16702957140006,[(19, 10845101586668),(7, 45101586668)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2733826190001,0,18702957140006,[(19, 9245101586668),(11, 45101586668)],[27,31,59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,22550793334,0,5146580156671,[(27, 13556376983335),(23, 11556376983335),(15, 56376983335)],[31,63,127]⟩] (List.replicate 2 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,10056376983335,0,52581884916675,[(2, -9977449206666)],[34,35,39,43,47,50,51,55,59,63,114,115,119,123,127]⟩] (HAppend.hAppend [⟨16,10045101586668,0,57148058726674,[(34, 33826190001),(3, -14966173809999)],[35,39,43,47,51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,7333826190001,0,46302957140006,[(35, 10845101586668),(7, -19954898413332)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,7733826190001,0,48702957140006,[(35, 9245101586668),(11, -19954898413332)],[43,47,59,63,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,5022550793334,0,35146580156671,[(43, 13556376983335),(39, 11556376983335),(15, -24943623016665)],[47,63,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,10045101586668,0,52548058726674,[(34, 33826190001),(18, -14966173809999)],[50,51,55,59,63,114,115,119,123,127]⟩] [⟨21,10033826190001,0,57502957140006,[(50, 45101586668),(35, 45101586668),(19, -19954898413332)],[51,55,59,63,115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,7322550793334,0,46246580156671,[(51, 13556376983335),(39, 56376983335),(23, -24943623016665)],[55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,7722550793334,0,49046580156671,[(51, 11556376983335),(43, 56376983335),(27, -24943623016665)],[59,63,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨24,5011275396667,0,35078927776669,[(59, 16267652380002),(55, 13867652380002),(47, 67652380002),(31, -29932347619998)],[63,127]⟩] (HAppend.hAppend (List.replicate 50 (default : Site)) [⟨25,5033826190001,0,32502957140006,[(50, 20045101586668)],[114,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨26,5022550793334,0,32446580156671,[(114, 56376983335),(51, 25056376983335)],[115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,2311275396667,0,16178927776669,[(115, 16267652380002),(55, 30067652380002)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,2711275396667,0,18978927776669,[(115, 13867652380002),(59, 30067652380002)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,0,0,0,[(123, 18978927776669),(119, 16178927776669),(63, 35078927776669)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,114,115,119,123]⟩
def initial : Sparse.Cells := [(29, 140, 961876749911140),(28, 30, -269251386890540),(27, 30, -213251386890540),(26, 10, -212760319430200),(25, 2, -45664817852710),(24, 80, -2416670365041440),(23, 20, -796520638860400),(22, 20, -764520638860400),(21, 8, -367659271410840),(20, 2, -85755021026046),(19, 20, -630520638860400),(18, 6, -235994453558130),(17, 6, -227994453558130),(16, 3, -131132531539069),(15, 1, -40411336703024),(14, 20, -230520638860400),(13, 6, -135994453558130),(12, 6, -127994453558130),(11, 3, -91132531539069),(10, 1, -30411336703024),(9, 8, -117659271410840),(8, 2, -35755021026046),(7, 3, -72732531539069),(6, 1, -25811336703024),(5, 3, -69532531539069),(4, 1, -25011336703024),(3, 2, -60822673406048),(2, 1, -30433887496358),(1, 1, -30433887496358),(0, 1, -30445162893025)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,104,[]⟩]
def batchB001 : List Choice := [⟨2,30,[]⟩,⟨3,28,[]⟩]
def batchB003 : List Choice := [⟨5,50,[]⟩,⟨7,14,[]⟩]
def batchB005 : List Choice := [⟨9,38,[]⟩,⟨11,12,[]⟩,⟨13,13,[]⟩,⟨15,4,[]⟩,⟨18,5,[]⟩,⟨19,4,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩]
def batchB020 : List Choice := [⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨114,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB020)))⟩
end NOTTKernel.R00445

namespace NOTTKernel.R00445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00445

namespace NOTTKernel.R00445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00445

namespace NOTTKernel.R00445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00445

namespace NOTTKernel.R00445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 24, 21864706697139469504437973122373468643722768451702537089459898970100320896171877584390578714931134573908447831408723961580192227821972515982997440752745302669634245715000017504803511523200724151075440969353138111591905511498155622727395376704841082721379526684920894274786695616982911319152024560707172857295442139904449128493823924821095068256339254573747522378950668474618952802725856421249034516552422468061288741778807045886832937270711051010088602779709133161784110523373882780538999584003038118661422477637829031677469168640295182021994020657879258972049006061519628039701171063742561791092080689646441332047377947438646181881732786974641374323347057678929332594869441534915068197046595736263328872824449195184740187903305688497520532190674887313359353734581638573873737310185969951916794428711241793044055329659927556384839477196299596622576308288780053347157966877)] 12 82447198326324279713311236525094082561)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(18014398509481984, 6, 2589227463422237085592474221975038335784690310542810071927089099405411227580297320940826625767450042144321162174893326244664010629448249855904256056474898028099290691381828215668506559825052705896428230343786525)] 1 31),(Sparse.frame 127 [(36028797018963968, 24, 21864706697139469504437973122373468643722768451702537089459898970100320896171877584390578714931134573908447831408723961580192227821972515982997440752745302669634245715000017504803511523200724151075440969353138111591905511498155622727395376704841082721379526684920894274786695616982911319152024560707172857295442139904449128493823924821095068256339254573747522378950668474618952802725856421249034516552422468061288741778807045886832937270711051010088602779709133161784110523373882780538999584003038118661422477637829031677469168640295182021994020657879258972049006061519628039701171063742561791092080689646441332047377947438646181881732786974641374323347057678929332594869441534915068197046595736263328872824449195184740187903305688497520532190674887313359353734581638573873737310185969951916794428711241793044055329659927556384839477196299596622576308288780053347157966877)] 5 545589792118799)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 104 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 8 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00445

namespace NOTTKernel.R00445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00445

namespace NOTTKernel.R00445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00445

namespace NOTTKernel.R00445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00445

namespace NOTTKernel.R00445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00445

namespace NOTTKernel.R00445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00445

namespace NOTTKernel.R00445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB005 passB020)))
end NOTTKernel.R00445

namespace NOTTKernel.R00445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,50],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00445
