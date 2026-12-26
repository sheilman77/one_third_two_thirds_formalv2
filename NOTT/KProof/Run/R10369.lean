import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,15,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003135456314,[],[[230465494598100000,0,5,6],[425586259451200000,0,6,7],[300777715925600000,0,7,8],[2158526501250000000,32,8,200,1849,9245,3],[3483840350000000,1,0],[3483840350000000,1,1],[3483840350000000,1,2],[3483840350000000,1,3],[3483840350000000,1,4],[3483840350000000,1,5],[3483840350000000,1,6],[3483840350000000,1,7],[3483840350000000,1,8]]⟩
def wire : List Int := (([9,7,-7203996954285,23,0,0,0,434840756565,0,0,1,1,0,434492372530,0,1,0,348384035,2,1,0,434492372530,0,1,0,348384035,3,2,1,434143988495,0,2,2,696768070,1,696768070,5,2,1,434143988495,0,1,1,696768070,7,3,1,433795604460] ++ [0,2,5,1045152105,3,1045152105,15,4,1,433447220425,0,1,7,1393536140,23,4,1,433447220425,0,1,7,1393536140,31,5,1,433098836390,0,2,23,1741920175,15,1741920175,47,5,1,433098836390,0,1,15,1741920175,63,6,1,432750452355,0,2,47,2090304210]) ++ ([31,2090304210,95,6,1,432750452355,0,1,31,2306745250191,127,7,1,432402068320,0,2,95,2438688245,63,2438688245,143,5,1,433098836390,0,1,15,4257604514687,159,6,1,432750452355,0,2,143,2090304210,31,4257952898722,175,6,1,432750452355,0,2,143,2090304210,47,4257952898722] ++ ([191,7,1,432402068320,0,3,175,2438688245,159,2438688245,63,4258301282757,223,7,1,432402068320,0,2,159,2307093634226,95,2438688245,255,8,1,432053684285,0,3,223,2787072280,191,2787072280,127,2787072280,351,7,1,696768070,0,1,95,6032152949251,383,8,1,348384035,0,2] ++ [351,2787072280,127,6464206633536,479,8,1,348384035,0,2,351,2787072280,223,3456429474280,511,9,1,0,0,3,479,3135456315,383,3135456315,255,3888483158565])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,351,383,479,511],23,511,-7203996954285,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,434840756565,0,3901024983825,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,351,383,479,511]⟩] [⟨1,434492372530,0,3900676599790,[(0, 348384035)],[1,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend [⟨2,434492372530,0,3900676599790,[(0, 348384035)],[2,3,7,15,23,31,47,63,95,127,143,159,175,191,223,255,351,383,479,511]⟩] (HAppend.hAppend [⟨3,434143988495,0,3899979831720,[(2, 696768070),(1, 696768070)],[3,7,15,23,31,47,63,95,127,143,159,175,191,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,434143988495,0,3899979831720,[(1, 696768070)],[5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,433795604460,0,3898934679615,[(5, 1045152105),(3, 1045152105)],[7,15,23,31,47,63,95,127,143,159,175,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,433447220425,0,3897541143475,[(7, 1393536140)],[15,31,47,63,95,127,143,159,175,191,223,255,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,433447220425,0,3897541143475,[(7, 1393536140)],[23,31,63,95,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,433098836390,0,3895799223300,[(23, 1741920175),(15, 1741920175)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,433098836390,0,3895799223300,[(15, 1741920175)],[47,63,127,175,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,432750452355,0,3893708919090,[(47, 2090304210),(31, 2090304210)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,432750452355,0,3462003618840,[(31, 2306745250191)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,432402068320,0,3891270230845,[(95, 2438688245),(63, 2438688245)],[127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,433098836390,0,3895799223300,[(15, 4257604514687)],[143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,432750452355,0,3893708919090,[(143, 2090304210),(31, 4257952898722)],[159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,432750452355,0,3893708919090,[(143, 2090304210),(47, 4257952898722)],[175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,432402068320,0,3891270230845,[(175, 2438688245),(159, 2438688245),(63, 4258301282757)],[191,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,432402068320,0,3459564930595,[(159, 2307093634226),(95, 2438688245)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,432053684285,0,3888483158565,[(223, 2787072280),(191, 2787072280),(127, 2787072280)],[255,511]⟩] (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨19,696768070,0,5922528595,[(95, 6032152949251)],[351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,348384035,0,3135456315,[(351, 2787072280),(127, 6464206633536)],[383,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨21,348384035,0,3135456315,[(351, 2787072280),(223, 3456429474280)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(479, 3135456315),(383, 3135456315),(255, 3888483158565)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,351,383,479]⟩
def initial : Sparse.Cells := [(22, 96, 44010183974730),(21, 21, 23662881102720),(20, 21, 9734880627123),(19, 6, 6840762034092),(18, 54, -199497357482853),(17, 15, -35041045479252),(16, 24, -70521110563032),(15, 6, -17644909770228),(14, 9, -26467364655342),(13, 3, -8828725797744),(12, 15, -94085703343689),(11, 6, -29352155661414),(10, 9, -64770128005950),(9, 3, -21596313581280),(8, 6, -43192627162560),(7, 3, -21601539341805),(6, 3, -21601539341805),(5, 3, -21605719950225),(4, 1, -7202951802180),(3, 2, -14405903604360),(2, 1, -7203648570250),(1, 1, -7203648570250),(0, 1, -7203996954285)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,116,[]⟩]
def batchB001 : List Choice := [⟨5,116,[]⟩]
def batchB002 : List Choice := [⟨7,69,[]⟩]
def batchB003 : List Choice := [⟨15,26,[]⟩,⟨23,16,[]⟩,⟨31,10,[]⟩,⟨47,8,[]⟩,⟨63,4,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003))⟩
end NOTTKernel.R10369

namespace NOTTKernel.R10369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10369

namespace NOTTKernel.R10369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10369

namespace NOTTKernel.R10369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10369

namespace NOTTKernel.R10369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 19, 33849552063981227222130944877199617215496725171176334196447245769265665521778107305442497622986226472063034308032147390969685267987427199245848223081645239455148941159291729630082995024717108254805664536296958851427323496012353555199161145554722764688014779013563867047413066286422378448916029434647015731373545651275350576077982303529519639019003769095653409854901875714574302153423259908909107444816649695226624109538301576931421391619878667290848159155875525417985153102673501184567772112086108445630844506298304353104252809927836710914992235133788763244338663667378720463205946166222076760872198281838785394236295456395955122416706908157112117277622294)] 9 39318956891692153039593945091)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 19, 33849552063981227222130944877199617215496725171176334196447245769265665521778107305442497622986226472063034308032147390969685267987427199245848223081645239455148941159291729630082995024717108254805664536296958851427323496012353555199161145554722764688014779013563867047413066286422378448916029434647015731373545651275350576077982303529519639019003769095653409854901875714574302153423259908909107444816649695226624109538301576931421391619878667290848159155875525417985153102673501184567772112086108445630844506298304353104252809927836710914992235133788763244338663667378720463205946166222076760872198281838785394236295456395955122416706908157112117277622294)] 6 4577329020445718551)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 116 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 20 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10369

namespace NOTTKernel.R10369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10369

namespace NOTTKernel.R10369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 19, 123143953038306706797860071160896710680132737586043589217615142766964889869759050249378430900520990615829074952865445580773933930939292047138169112349081844101255923167420978890820859916335272243826242224209973300238802285740281768968422474277807896243380102778687727085126692526239092028629878736496442662716694233734591348367963301515561491764614937784918885594804692753953120164973089169378167251930761740513959045909091057393381404162868656398241524837005898190355234510060128224014055515393230922411977840574592273640709903990162012224918496154513644914040718847763067968852979285469783351367416648956496932287380319422511072521236375142422)] 9 39318956891692153039593945093)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 19, 123143953038306706797860071160896710680132737586043589217615142766964889869759050249378430900520990615829074952865445580773933930939292047138169112349081844101255923167420978890820859916335272243826242224209973300238802285740281768968422474277807896243380102778687727085126692526239092028629878736496442662716694233734591348367963301515561491764614937784918885594804692753953120164973089169378167251930761740513959045909091057393381404162868656398241524837005898190355234510060128224014055515393230922411977840574592273640709903990162012224918496154513644914040718847763067968852979285469783351367416648956496932287380319422511072521236375142422)] 6 4577329020445718551)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 116 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 20 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10369

namespace NOTTKernel.R10369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10369

namespace NOTTKernel.R10369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10369

namespace NOTTKernel.R10369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10369

namespace NOTTKernel.R10369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003))
end NOTTKernel.R10369

namespace NOTTKernel.R10369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,15,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10369
