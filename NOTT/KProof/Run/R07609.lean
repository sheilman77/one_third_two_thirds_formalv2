import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨65520000000000,655280061612518160,[1,1,1,2,1,3,3,1,4,7,3,10,3,10,6,26,3,13,9,48],([[20106526664152656000000,0,1,2],[6598601868464424000000,0,3,4],[16114617917654256000000,0,4,5],[3922238567074464000000,0,6,7],[4195553949290340000000000,11,1],[997899592743144000000000,25,7,20,173],[100077015729600000000,1,0],[100077015729600000000,1,1],[100077015729600000000,1,2],[100077015729600000000,1,3],[100077015729600000000,1,4],[100077015729600000000,1,5],[100077015729600000000,1,6],[100077015729600000000,1,7],[1,33,1,1,4195553949290340000000000],[1,34,1,1,163626604022323260000000000],[1,33,3,1,4195553949290340000000000],[1,34,3,0,2097776974645170000000000],[1,33,5,1,4195553949290340000000000],[1,34,5,0,4195553949290340000000000],[1,33,7,1,8391107898580680000000000],[1,34,7,0,2797035966193560000000000],[1,33,15,1,8391107898580680000000000],[1,34,15,0,2797035966193560000000000],[1,33,21,1,4195553949290340000000000],[1,34,21,0,4195553949290340000000000],[1,33,23,1,12586661847871020000000000],[1,34,23,0,3146665461967755000000000],[1,33,31,1,20977769746451700000000000],[1,34,31,0,2996824249493100000000000],[1,33,47,1,8391107898580680000000000],[1,34,47,0,2797035966193560000000000],[1,33,63,1,29368877645032380000000000],[1,34,63,0,2936887764503238000000000],[1,33,79,1,8391107898580680000000000],[1,34,79,0,2797035966193560000000000],[1,33,95,1,29368877645032380000000000],[1,34,95,0,2936887764503238000000000],[1,33,111,1,16782215797161360000000000],[1,34,111,0,2797035966193560000000000],[1,33,127,1,75519971087226120000000000],[1,34,127,0,2904614272585620000000000],[1,33,175,1,8391107898580680000000000],[1,34,175,0,2797035966193560000000000],[1,33,191,1,37759985543613060000000000],[1,34,191,0,2904614272585620000000000],[1,33,239,1,25173323695742040000000000],[1,34,239,0,2797035966193560000000000]] ++ [[1,33,255,1,138453280326581220000000000],[1,34,255,0,2884443340137108750000000]])⟩
def wire : List Int := (([8,1,-5022646447688,20,0,0,0,305831096878,0,0,1,1,1,305678354180,-2497353541245,1,0,152742698,2,1,1,305678354180,0,1,0,152742698,3,2,1,305525611482,32017353092,2,2,305485396,1,305485396,5,2,1,305525611482,64034706185,1,1,3069067186274,7,3,1,305372868784] ++ [42689804123,2,5,458228094,3,458228094,15,4,1,305220126086,42689804123,1,7,610970792,21,3,1,305372868784,64034706185,1,5,1007570845381,23,4,1,305220126086,48026029639,2,21,610970792,7,1007723588079,31,5,1,305067383388,45739075846,2,23,763713490,15,763713490,47,5,1,305067383388,42689804123,1]) ++ ([15,2460259732668,63,6,1,304914640690,44824294330,2,47,916456188,31,916456188,79,5,1,305067383388,42689804123,1,15,763713490,95,6,1,304914640690,44824294330,2,79,916456188,31,916456188,111,6,1,304914640690,42689804123,2,79,2460412475366,47,916456188,127,7,1,304761897992,44331719667,3,111,1069198886] ++ [95,1069198886,63,1069198886,175,6,1,305485396,42689804123,1,47,2427203647884,191,7,1,152742698,44331719667,2,175,1069198886,63,2731965545876,239,7,1,152742698,42689804123,2,175,1069198886,111,2133333285944,255,8,1,0,44023860502,3,239,1221941584,191,1221941584,127,2438095183936]))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255],20,255,-5022646447688,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,305831096878,0,2442371979480,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255]⟩] [⟨1,305678354180,-2497353541245,2442219236782,[(0, 152742698)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,305678354180,0,2442219236782,[(0, 152742698)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255]⟩] [⟨3,305525611482,32017353092,2441913751386,[(2, 305485396),(1, 305485396)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,305525611482,64034706185,2441913751386,[(1, 3069067186274)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,305372868784,42689804123,2441455523292,[(5, 458228094),(3, 458228094)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,305220126086,42689804123,2440844552500,[(7, 610970792)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨7,305372868784,64034706185,2441455523292,[(5, 1007570845381)],[21,23,31,63,95,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,305220126086,48026029639,2440844552500,[(21, 610970792),(7, 1007723588079)],[23,31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨9,305067383388,45739075846,2440080839010,[(23, 763713490),(15, 763713490)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,305067383388,42689804123,2135471683716,[(15, 2460259732668)],[47,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,304914640690,44824294330,2439164382822,[(47, 916456188),(31, 916456188)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,305067383388,42689804123,2440080839010,[(15, 763713490)],[79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,304914640690,44824294330,2439164382822,[(79, 916456188),(31, 916456188)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,304914640690,42689804123,2134555227528,[(79, 2460412475366),(47, 916456188)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,304761897992,44331719667,2438095183936,[(111, 1069198886),(95, 1069198886),(63, 1069198886)],[127,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨16,305485396,42689804123,2291140470,[(47, 2427203647884)],[175,191,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,152742698,44331719667,1221941584,[(175, 1069198886),(63, 2731965545876)],[191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨18,152742698,42689804123,1221941584,[(175, 1069198886),(111, 2133333285944)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,44023860502,0,[(239, 1221941584),(191, 1221941584),(127, 2438095183936)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(19, 48, 5659997124312),(18, 9, 6633076740483),(17, 13, 4054567011393),(16, 3, 2795864192779),(15, 26, -68445004124724),(14, 6, -8965994764618),(13, 10, -33442648294340),(12, 3, -11864234808407),(11, 10, -26064160236806),(10, 3, -4485746750873),(9, 7, -21587578047822),(8, 4, -9726398093372),(7, 1, -881820967150),(6, 3, -11866525948877),(5, 3, -11868358861253),(4, 1, -1889391812531),(3, 2, -9980341733004),(2, 1, -5022493704990),(1, 1, -7519847246235),(0, 1, -5022646447688)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,101,[]⟩]
def batchB001 : List Choice := [⟨2,79,[]⟩]
def batchB002 : List Choice := [⟨3,45,[]⟩,⟨5,17,[]⟩,⟨7,16,[]⟩,⟨15,8,[]⟩]
def batchB006 : List Choice := [⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R07609

namespace NOTTKernel.R07609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07609

namespace NOTTKernel.R07609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07609

namespace NOTTKernel.R07609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07609

namespace NOTTKernel.R07609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 367830599128834712989864477952273247074965665714043919141453834047787695045538771701126743586607321354932158220534070549983392156381826147702513355085216775885343498518688354993507401113674871257030084136107345576640397341207622618897478007483224995951047126726949267222719121852610774804482517087007600858614848011666039268986692629617008004170697834068715582016021118173430423915506230675228121518271987554252331600147539411671493569084668459449367720191539618963840762086185024754507536482473868591321954361673750854182549710180035490680365667817984980040535030983790282079782484364778194135879699)] 14 1416701914246253163833096697240484057626712065)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 367830599128834712989864477952273247074965665714043919141453834047787695045538771701126743586607321354932158220534070549983392156381826147702513355085216775885343498518688354993507401113674871257030084136107345576640397341207622618897478007483224995951047126726949267222719121852610774804482517087007600858614848011666039268986692629617008004170697834068715582016021118173430423915506230675228121518271987554252331600147539411671493569084668459449367720191539618963840762086185024754507536482473868591321954361673750854182549710180035490680365667817984980040535030983790282079782484364778194135879699)] 5 2235161509001279)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 101 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 5 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07609

namespace NOTTKernel.R07609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07609

namespace NOTTKernel.R07609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07609

namespace NOTTKernel.R07609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07609

namespace NOTTKernel.R07609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07609

namespace NOTTKernel.R07609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB006))
end NOTTKernel.R07609

namespace NOTTKernel.R07609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07609
