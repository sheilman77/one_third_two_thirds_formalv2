import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,23,43,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨15989173200000000000,159943709066618600323200,[1,1,1,2,1,3,2,5,1,4,9,2,7,16,4,13,29,2,9,25,54,9,34,88],[[1611652925832879809880000000,0,6,7],[4529251874814043497120000000,15],[78976464972498969876000000000,32,8,100,997,9970,5],[57752296242889248000000000,1,0],[57752296242889248000000000,1,1],[57752296242889248000000000,1,2],[57752296242889248000000000,1,3],[57752296242889248000000000,1,4],[57752296242889248000000000,1,5],[57752296242889248000000000,1,6],[57752296242889248000000000,1,7],[57752296242889248000000000,1,8],[1,33,5,0,135877556244421304913600000000000],[1,34,5,1,135877556244421304913600000000000],[1,33,7,0,135877556244421304913600000000000],[1,34,7,1,45292518748140434971200000000000],[1,33,15,0,135877556244421304913600000000000],[1,34,15,1,27175511248884260982720000000000],[1,33,21,0,135877556244421304913600000000000],[1,34,21,1,135877556244421304913600000000000],[1,33,23,0,271755112488842609827200000000000],[1,34,23,1,67938778122210652456800000000000],[1,33,31,0,407632668733263914740800000000000],[1,34,31,1,45292518748140434971200000000000],[1,33,47,0,135877556244421304913600000000000],[1,34,47,1,19411079463488757844800000000000],[1,33,63,0,543510224977685219654400000000000],[1,34,63,1,33969389061105326228400000000000],[1,33,87,0,271755112488842609827200000000000],[1,34,87,1,67938778122210652456800000000000],[1,33,95,0,679387781222106524568000000000000],[1,34,95,1,52260598555546655736000000000000],[1,33,127,0,1222898006199791744222400000000000],[1,34,127,1,42168896765510060145600000000000],[1,33,175,0,135877556244421304913600000000000],[1,34,175,1,15097506249380144990400000000000],[1,33,191,0,679387781222106524568000000000000],[1,34,191,1,27175511248884260982720000000000],[1,33,255,0,1902285787421898268790400000000000],[1,34,255,1,35227514581887004977600000000000],[1,33,431,0,135877556244421304913600000000000],[1,34,431,1,15097506249380144990400000000000],[1,33,447,0,815265337466527829481600000000000],[1,34,447,1,23978392278427289102400000000000],[1,33,511,0,2717551124888426098272000000000000],[1,34,511,1,30881262782823023844000000000000]]⟩
def wire : List Int := (([9,7,-2455118848036,24,0,0,0,497187907369,0,0,1,1,0,496826711105,0,1,0,361196264,2,1,0,496826711105,0,1,0,361196264,3,2,1,496465514841,0,2,2,722392528,1,722392528,5,2,1,496465514841,-8498097715548,1,1,722392528,7,3,1,496104318577] ++ [-2832699238516,2,5,1083588792,3,1083588792,11,3,1,496104318577,0,1,3,1083588792,15,4,1,495743122313,-1699619543110,2,11,1444785056,7,1444785056,21,3,1,496104318577,-8498097715548,1,5,1083588792,23,4,1,495743122313,-4249048857774,2,21,1444785056,7,1444785056,31,5,1,495381926049,-2832699238516,2]) ++ ([23,1805981320,15,1805981320,43,4,1,495743122313,0,1,11,1444785056,47,5,1,495381926049,-1214013959364,2,43,1805981320,15,1805981320,63,6,1,495020729785,-2124524428887,2,47,2167177584,31,2167177584,87,5,1,495381926049,-4249048857774,1,23,1805981320,95,6,1,495020729785,-3268499121365,2,87,2167177584] ++ ([31,2167177584,127,7,1,494659533521,-2637340670343,2,95,2528373848,63,2528373848,171,5,1,495381926049,0,1,43,1009771124779,175,6,1,495020729785,-944233079506,2,171,2167177584,47,1010132321043,191,7,1,494659533521,-1699619543110,2,175,2528373848,63,1010493517307,255,8,1,494298337257,-2203210518846,2,191,2889570112] ++ [127,2889570112,431,7,1,722392528,-944233079506,1,175,3460088360799,447,8,1,361196264,-1499664302744,2,431,2889570112,191,3954386698056,511,9,1,0,-1931385844443,2,447,3250766376,255,4448685035313])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,171,175,191,255,431,447,511],24,511,-2455118848036,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,497187907369,0,4461688100817,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,171,175,191,255,431,447,511]⟩] [⟨1,496826711105,0,4461326904553,[(0, 361196264)],[1,3,5,7,11,15,21,23,31,43,47,63,87,95,127,171,175,191,255,431,447,511]⟩]) (HAppend.hAppend [⟨2,496826711105,0,4461326904553,[(0, 361196264)],[2,3,7,11,15,23,31,43,47,63,87,95,127,171,175,191,255,431,447,511]⟩] (HAppend.hAppend [⟨3,496465514841,0,4460604512025,[(2, 722392528),(1, 722392528)],[3,7,11,15,23,31,43,47,63,87,95,127,171,175,191,255,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,496465514841,-8498097715548,4460604512025,[(1, 722392528)],[5,7,15,21,23,31,47,63,87,95,127,175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,496104318577,-2832699238516,4459520923233,[(5, 1083588792),(3, 1083588792)],[7,15,23,31,47,63,87,95,127,175,191,255,431,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,496104318577,0,4459520923233,[(3, 1083588792)],[11,15,31,43,47,63,95,127,171,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,495743122313,-1699619543110,4458076138177,[(11, 1444785056),(7, 1444785056)],[15,31,47,63,95,127,175,191,255,431,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,496104318577,-8498097715548,4459520923233,[(5, 1083588792)],[21,23,31,63,87,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,495743122313,-4249048857774,4458076138177,[(21, 1444785056),(7, 1444785056)],[23,31,63,87,95,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,495381926049,-2832699238516,4456270156857,[(23, 1805981320),(15, 1805981320)],[31,63,95,127,191,255,447,511]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨11,495743122313,0,4458076138177,[(11, 1444785056)],[43,47,63,127,171,175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,495381926049,-1214013959364,4456270156857,[(43, 1805981320),(15, 1805981320)],[47,63,127,175,191,255,431,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,495020729785,-2124524428887,4454102979273,[(47, 2167177584),(31, 2167177584)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨14,495381926049,-4249048857774,4456270156857,[(23, 1805981320)],[87,95,127,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,495020729785,-3268499121365,4454102979273,[(87, 2167177584),(31, 2167177584)],[95,127,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,494659533521,-2637340670343,4451574605425,[(95, 2528373848),(63, 2528373848)],[127,255,511]⟩])) (HAppend.hAppend (List.replicate 43 (default : Site)) (HAppend.hAppend [⟨17,495381926049,0,3468395874871,[(43, 1009771124779)],[171,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,495020729785,-944233079506,3466228697287,[(171, 2167177584),(47, 1010132321043)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,494659533521,-1699619543110,3957637464432,[(175, 2528373848),(63, 1010493517307)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,494298337257,-2203210518846,4448685035313,[(191, 2889570112),(127, 2889570112)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 175 (default : Site)) (HAppend.hAppend [⟨21,722392528,-944233079506,6140336488,[(175, 3460088360799)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,361196264,-1499664302744,3250766376,[(431, 2889570112),(191, 3954386698056)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,-1931385844443,0,[(447, 3250766376),(255, 4448685035313)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,87,95,127,171,175,191,255,431,447]⟩
def initial : Sparse.Cells := [(23, 88, 44846786335126),(22, 34, 30155760059381),(21, 9, 9686580284340),(20, 54, -225648491687937),(19, 25, -78416493807375),(18, 9, -21454214962851),(17, 2, -2883471521234),(16, 29, -147388034666623),(15, 13, -74308427022141),(14, 4, -26794999047400),(13, 16, -73152930486064),(12, 7, -25646004044080),(11, 2, -4903013770792),(10, 9, -47541601283328),(9, 4, -26802222972680),(8, 1, -10951049386000),(7, 5, -20755632142530),(6, 2, -4905903340904),(5, 3, -15856952726904),(4, 1, -10952132974792),(3, 2, -4908070518488),(2, 1, -2454757651772),(1, 1, -2454757651772),(0, 1, -2455118848036)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩]
def batchB001 : List Choice := [⟨5,93,[]⟩]
def batchB002 : List Choice := [⟨7,9,[]⟩,⟨11,4,[]⟩,⟨15,3,[]⟩,⟨21,29,[]⟩,⟨23,10,[]⟩,⟨31,4,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨87,3,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R08859

namespace NOTTKernel.R08859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08859

namespace NOTTKernel.R08859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08859

namespace NOTTKernel.R08859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08859

namespace NOTTKernel.R08859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08859

namespace NOTTKernel.R08859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08859

namespace NOTTKernel.R08859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08859

namespace NOTTKernel.R08859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R08859

namespace NOTTKernel.R08859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,23,43,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08859
