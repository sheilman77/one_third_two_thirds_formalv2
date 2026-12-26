import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022665424248,[],[[14845072838500000,4,5,6],[4851549271615000,12,4,6],[5000000000000000000,27,8688],[28331780310000000,1,0],[28331780310000000,1,1],[28331780310000000,1,2],[28331780310000000,1,3],[28331780310000000,1,4],[28331780310000000,1,5],[28331780310000000,1,6],[28331780310000000,1,7]]⟩
def wire : List Int := (([8,6,-36894662771802,22,0,0,0,5022665424246,-30000000000000,0,1,1,0,5019832246215,-30000000000000,1,0,2833178031,2,1,1,5019832246215,0,1,0,2833178031,3,2,1,5016999068184,0,2,2,5666356062,1,5666356062,5,2,1,5016999068184,-30000000000000,1,1,5666356062,7,3,1,5024973103180] ++ [0,2,5,-23922104988,3,-23922104988,9,2,1,5016999068184,-30000000000000,1,1,5666356062,11,3,1,5024973103180,0,2,9,-23922104988,3,-23922104988,13,3,1,5014165890153,-30000000000000,2,9,8499534093,5,8499534093,15,4,1,5032947138176,0,3,13,-75124992092,11,-31896139984,7,-31896139984,23,4]) ++ ([1,170590653534,0,1,7,19417529798584,31,5,1,178564688530,0,2,23,-39870174980,15,24271912248230,39,4,1,4862881983738,0,1,7,648364477768,47,5,1,4870856018734,0,2,39,-39870174980,15,810455597210,55,5,1,8499534092,0,2,39,24271912248230,23,810455597210,63,6,1,16473569088] ++ ([0,3,55,-47844209976,47,29126294697876,31,972546716652,75,4,1,10011332712123,0,1,11,-19945438435772,79,5,1,10019306747119,0,2,75,-39870174980,15,-24931798044715,95,6,1,5164924297473,0,2,79,29126294697876,31,-29918157653658,111,6,1,9857215627677,0,2,79,972546716652,47,-29918157653658,127,7] ++ [1,5002833178031,0,3,111,33980677147522,95,1134637836094,63,-34904517262601,255,8,1,0,0,1,127,40022665424248])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,255],22,255,-36894662771802,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5022665424246,-30000000000000,25282866776570,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] [⟨1,5019832246215,-30000000000000,25280033598539,[(0, 2833178031)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,5019832246215,0,25280033598539,[(0, 2833178031)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,5016999068184,0,25274367242477,[(2, 5666356062),(1, 5666356062)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5016999068184,-30000000000000,25274367242477,[(1, 5666356062)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5024973103180,0,25298289347465,[(5, -23922104988),(3, -23922104988)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,5016999068184,-30000000000000,30295981668530,[(1, 5666356062)],[9,11,13,15,31,47,63,75,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5024973103180,0,30330710986545,[(9, -23922104988),(3, -23922104988)],[11,15,31,47,63,75,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5014165890153,-30000000000000,30287482134437,[(9, 8499534093),(5, 8499534093)],[13,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5032947138176,0,30362607126529,[(13, -75124992092),(11, -31896139984),(7, -31896139984)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,170590653534,0,5880759548881,[(7, 19417529798584)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,178564688530,0,6090694878299,[(23, -39870174980),(15, 24271912248230)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,4862881983738,0,29342216199901,[(7, 648364477768)],[39,47,55,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,4870856018734,0,34244442859523,[(39, -39870174980),(15, 810455597210)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,8499534092,0,5070303951671,[(39, 24271912248230),(23, 810455597210)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,16473569088,0,5118148161647,[(55, -47844209976),(47, 29126294697876),(31, 972546716652)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨16,10011332712123,0,70243727783238,[(11, -19945438435772)],[75,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,10019306747119,0,70283597958218,[(75, -39870174980),(15, -24931798044715)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,5164924297473,0,41157303260342,[(79, 29126294697876),(31, -29918157653658)],[95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,9857215627677,0,74003342571770,[(79, 972546716652),(47, -29918157653658)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,5002833178031,0,40022665424248,[(111, 33980677147522),(95, 1134637836094),(63, -34904517262601)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(127, 40022665424248)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127]⟩
def initial : Sparse.Cells := [(21, 72, 159202463432940),(20, 72, -2722429447112916),(19, 22, -1382078347442184),(18, 22, -828387970478112),(17, 11, -665698032505569),(16, 3, -170566571335407),(15, 28, -307173575479344),(14, 6, -86015725690806),(13, 11, -397978594629549),(12, 3, -108785162594787),(11, 11, -153979445458941),(10, 3, -52477666632339),(9, 8, -295557466287502),(8, 2, -133755327407232),(7, 3, -110730256028091),(6, 1, -66886163237709),(5, 3, -110730256028091),(4, 1, -66886163237709),(3, 2, -73772326475418),(2, 1, -36891829593771),(1, 1, -66891829593771),(0, 1, -66894662771802)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,75,[]⟩]
def batchB001 : List Choice := [⟨3,53,[]⟩]
def batchB002 : List Choice := [⟨5,150,[]⟩]
def batchB003 : List Choice := [⟨7,38,[]⟩]
def batchB004 : List Choice := [⟨9,67,[]⟩,⟨11,7,[]⟩]
def batchB006 : List Choice := [⟨13,20,[]⟩,⟨15,6,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB006)))⟩
end NOTTKernel.R05731

namespace NOTTKernel.R05731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05731

namespace NOTTKernel.R05731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05731

namespace NOTTKernel.R05731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05731

namespace NOTTKernel.R05731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05731

namespace NOTTKernel.R05731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05731

namespace NOTTKernel.R05731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 15, 8040750995378645553682545237201722091907778634967098705828201817051620989643760126011852382937632169954418373837727711162274904681321059178420576451948512440452994506178506984168953409408471739347419678865340583556123493497287809819247530471306759732650412109108054716270902251589248363275386773935126440400099209850608327097337326265072569983917498055669838385673764466115932657597661567285240961906905189453991930195585144467277533595084016503139821198762512975051482303289223371170395534897305555606716508540288355434114128325150183477886997)] 10 39948022688047399734827875842053)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(18014398509481984, 4, 736450018469846183306466378298502502333204845257386993014379355435160024491878790644695187697277046783507279424210317414839890108479119381)] 1 63),(Sparse.frame 125 [(36028797018963968, 7, 35546904371222459947436408546284767451514567932981700055398041920386329590267384943031676460890137145016045084163633462579836586883432956497459239561070399792704434633961041849208959844489121326666230142004042219260355638075882899523633112152908259349)] 1 63),(Sparse.frame 126 [(72057594037927936, 13, 12402437238311626853834072854364525849079611535228834219080731009006050768995429644015725391129164386156514534450878478691426788542116069144352420646021652598481313166952159861737253239804562299771927313231769325005254683738922209300863963906978350790231954259378603448827578375385196650055911569945324787665148980872534537965920930076264384427085310341310976861529050369016015419277408971199675653095906602717897648123636077484829719118480077200558252542243889533474274260484117)] 5 1108780364412959),(Sparse.frame 127 [(36028797018963968, 15, 8040750995378645553682545237201722091907778634967098705828201817051620989643760126011852382937632169954418373837727711162274904681321059178420576451948512440452994506178506984168953409408471739347419678865340583556123493497287809819247530471306759732650412109108054716270902251589248363275386773935126440400099209850608327097337326265072569983917498055669838385673764466115932657597661567285240961906905189453991930195585144467277533595084016503139821198762512975051482303289223371170395534897305555606716508540288355434114128325150183477886997)] 8 9524350807201242383677453)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 150 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 54 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05731

namespace NOTTKernel.R05731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R05731

namespace NOTTKernel.R05731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05731

namespace NOTTKernel.R05731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05731

namespace NOTTKernel.R05731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05731

namespace NOTTKernel.R05731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB006)))
end NOTTKernel.R05731

namespace NOTTKernel.R05731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05731
