import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,7,3,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004258894926,[],[[111013218218500000,0,3,4],[373668525319200000,0,4,5],[464912120181300000,0,5,6],[437368255510000,7,5,6],[23016226862900000000,25,6,20,157],[6084135610000000,1,0],[6084135610000000,1,1],[6084135610000000,1,2],[6084135610000000,1,3],[6084135610000000,1,4],[6084135610000000,1,5],[6084135610000000,1,6]]⟩
def wire : List Int := (([7,1,-6790599104087,25,0,0,0,464583432184,0,0,1,1,1,463975018623,0,1,0,608413561,2,1,1,463975018623,0,1,0,608413561,3,2,1,474237393053,0,2,2,-20524748860,1,-20524748860,5,2,1,463366605062,0,1,1,1216827122,7,3,1,473628979492] ++ ([0,2,5,-30787123290,3,1825240683,13,3,1,462758191501,0,1,5,1825240683,15,4,1,473020565931,0,2,13,-41049497720,7,2433654244,23,4,1,473020565931,0,1,7,1112565836429,31,5,1,472412152370,0,2,23,3042067805,15,3042067805,35,3,1,419021365951,0,1] ++ [3,3902333334498,39,4,1,418412952390,0,2,35,2433654244,7,3957549361600,47,5,1,417804538829,0,2,39,3042067805,15,4012765388702,55,5,1,417804538829,0,2,39,1113174249990,23,276080135510,63,6,1,417196125268,0,3,55,3650481366,47,3650481366,31,331296162612,67,3,1,57041267785])) ++ ([0,1,3,5900709577617,71,4,1,56432854224,0,2,67,2433654244,7,6317905702885,79,5,1,55824440663,0,2,71,3042067805,15,6735101828153,87,5,1,55824440663,0,2,71,1113174249990,23,6735101828153,95,6,1,55216027102,0,3,87,3650481366,79,3650481366,31,7152297953421,99,4] ++ ([1,1825240683,0,2,67,3957549361600,35,1668784501072,103,5,1,1216827122,0,3,99,3042067805,71,4012765388702,39,2085980626340,111,6,1,608413561,0,3,103,3650481366,79,4067981415804,47,2503176751608,119,6,1,608413561,0,3,103,1113782663551,87,331296162612,55,2503176751608,127,7,1,0] ++ [0,4,119,4258894927,111,4258894927,95,386512189714,63,2920372876876])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119,127],25,127,-6790599104087,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,464583432184,0,3217312090939,[],[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩] [⟨1,463975018623,0,3216703677378,[(0, 608413561)],[1,3,5,7,13,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,463975018623,0,3238445253360,[(0, 608413561)],[2,3,7,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩] (HAppend.hAppend [⟨3,474237393053,0,3258970002220,[(2, -20524748860),(1, -20524748860)],[3,7,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,463366605062,0,3215486850256,[(1, 1216827122)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,473628979492,0,3257144761537,[(5, -30787123290),(3, 1825240683)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨6,462758191501,0,3213661609573,[(5, 1825240683)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,473020565931,0,3254711107293,[(13, -41049497720),(7, 2433654244)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,473020565931,0,2783515782045,[(7, 1112565836429)],[23,31,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,472412152370,0,3251669039488,[(23, 3042067805),(15, 3042067805)],[31,63,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,419021365951,0,1679735945170,[(3, 3902333334498)],[35,39,47,55,63,99,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,418412952390,0,2093890002633,[(35, 2433654244),(7, 3957549361600)],[39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,417804538829,0,2507435646535,[(39, 3042067805),(15, 4012765388702)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,417804538829,0,2507435646535,[(39, 1113174249990),(23, 276080135510)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,417196125268,0,2920372876876,[(55, 3650481366),(47, 3650481366),(31, 331296162612)],[63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,57041267785,0,395638393129,[(3, 5900709577617)],[67,71,79,87,95,99,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,56432854224,0,393204738885,[(67, 2433654244),(7, 6317905702885)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,55824440663,0,390162671080,[(71, 3042067805),(15, 6735101828153)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,55824440663,0,335555057539,[(71, 1113174249990),(23, 6735101828153)],[87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,55216027102,0,386512189714,[(87, 3650481366),(79, 3650481366),(31, 7152297953421)],[95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨20,1825240683,0,10951444098,[(67, 3957549361600),(35, 1668784501072)],[99,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,1216827122,0,7909376293,[(99, 3042067805),(71, 4012765388702),(39, 2085980626340)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,608413561,0,4258894927,[(103, 3650481366),(79, 4067981415804),(47, 2503176751608)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,608413561,0,4258894927,[(103, 1113782663551),(87, 331296162612),(55, 2503176751608)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,0,0,0,[(119, 4258894927),(111, 4258894927),(95, 386512189714),(63, 2920372876876)],[127]⟩]))))))).toArray,[1,2,3,5,7,13,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119]⟩
def initial : Sparse.Cells := [(24, 110, 76077116364293),(23, 30, 35010613601031),(22, 32, 46473215063978),(21, 14, 16448831247377),(20, 4, 3616691792030),(19, 24, 7566530503616),(18, 8, 5373964169101),(17, 9, -3599989580667),(16, 5, -3297968690495),(15, 2, -1819611723538),(14, 24, -92602535887966),(13, 8, -25080922418921),(12, 9, -25567156848564),(11, 5, -14375790200588),(10, 2, -5816364209776),(9, 7, -44335587941987),(8, 3, -17099243874813),(7, 4, -27257638541809),(6, 1, -6786948622721),(5, 3, -20436941384100),(4, 1, -6788773863404),(3, 2, -13621030878772),(2, 1, -6789990690526),(1, 1, -6789990690526),(0, 1, -6790599104087)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [84,89,91,93]
def hB000P00000_2 : List Nat := [98]
def batchB000 : List Choice := [⟨1,100,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,61,[46,54,59]⟩]
def batchB002 : List Choice := [⟨3,35,[27,32]⟩,⟨5,35,[22,26,34]⟩,⟨7,22,[9,13,21]⟩]
def batchB005 : List Choice := [⟨13,18,[12,14,17]⟩,⟨15,10,[4,6,9]⟩,⟨23,17,[1,4,7,12,15,16]⟩,⟨31,6,[4,5]⟩,⟨35,3,[1]⟩,⟨39,1,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,2,[1]⟩,⟨67,8,[]⟩,⟨71,2,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R07489

namespace NOTTKernel.R07489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07489

namespace NOTTKernel.R07489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07489

namespace NOTTKernel.R07489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07489

namespace NOTTKernel.R07489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 23, 1338410117596599347661277847580101437519163858088742091871565388038498695479027728435932965652155004805254711859661154988845603512168769781639753379569812940630234554233500919295873685789788008749327004205694473487958784712886413192861126300931185691546217649737334000846975033545257194862502801336828979061298218187872633644246624532360424691790078328081438931407812800719307137628522729278840159478050013591064130303795365501205073582128461743552817420056886752979160377318343486566070076144900467747881173151336174979174741262551954955753792529989234719946419080365396230214289588219505188886706501461136412215526638572245422589755334333825591302709423839261738777529493418336873978347449925617984009453697026175579338926434558205067367690818988167564737997814387342907001380888)] 14 747418115052745935664513967204550069777864705)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 23, 1338410117596599347661277847580101437519163858088742091871565388038498695479027728435932965652155004805254711859661154988845603512168769781639753379569812940630234554233500919295873685789788008749327004205694473487958784712886413192861126300931185691546217649737334000846975033545257194862502801336828979061298218187872633644246624532360424691790078328081438931407812800719307137628522729278840159478050013591064130303795365501205073582128461743552817420056886752979160377318343486566070076144900467747881173151336174979174741262551954955753792529989234719946419080365396230214289588219505188886706501461136412215526638572245422589755334333825591302709423839261738777529493418336873978347449925617984009453697026175579338926434558205067367690818988167564737997814387342907001380888)] 3 281147447)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 100 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 4 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07489

namespace NOTTKernel.R07489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07489

namespace NOTTKernel.R07489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07489

namespace NOTTKernel.R07489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07489

namespace NOTTKernel.R07489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07489

namespace NOTTKernel.R07489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R07489

namespace NOTTKernel.R07489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,7,3,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07489
