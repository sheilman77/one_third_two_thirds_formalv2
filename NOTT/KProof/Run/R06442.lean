import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,7],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002997712905,[],[[313532042242600000,0,3,4],[322201076690300000,0,5,6],[173590025946600000,0,6,7],[71850790864300000,4,1,2],[4697527339200000,7,6,7],[718507908643000000,27,8688],[3747141130000000,1,0],[3747141130000000,1,1],[3747141130000000,1,2],[3747141130000000,1,3],[3747141130000000,1,4],[3747141130000000,1,5],[3747141130000000,1,6],[3747141130000000,1,7]]⟩
def wire : List Int := (([8,6,-8426899308922,24,0,0,0,773812997294,-4311047451858,0,1,1,0,825745658931,-4311047451858,1,0,-51932661637,2,1,1,2622998789,0,1,0,771189998505,3,2,1,54555660426,0,2,2,-103865323274,1,1542379997010,5,2,1,1491571477712,-4311047451858,1,1,-1331651637562,7,3,1,837138521223] ++ [0,2,5,1963298869467,3,-2347748582391,9,2,1,825370944818,-4311047451858,1,1,749428226,11,3,1,54180946313,0,2,9,2313569995515,3,1124142339,13,3,1,1491196763599,-4311047451858,2,9,-1997477456343,5,1124142339,15,4,1,836763807110,0,3,13,2617731825956,11,-3130331443188,7,1498856452,23,4]) ++ ([1,836763807110,0,1,7,3136819278878,31,5,1,836389092997,0,2,23,1873570565,15,1873570565,55,5,1,836389092997,0,1,23,1873570565,63,6,1,836014378884,0,2,55,2248284678,31,2248284678,95,6,1,249504602949,0,1,31,6743317707191,127,7,1,249129888836,0,2] ++ ([95,2622998791,63,4108191430336,135,4,1,588008632387,0,1,7,2732419814810,143,5,1,587633918274,0,2,135,1873570565,15,2981549703646,151,5,1,587633918274,0,2,135,3137193992991,23,2981549703646,159,6,1,587259204161,0,3,151,2248284678,143,2248284678,31,3230679592482,183,6,1,587259204161] ++ [0,2,151,2248284678,55,3230679592482,191,7,1,586884490048,0,3,183,2622998791,159,2622998791,63,3479809481318,223,7,1,374714113,0,2,159,7330202197239,95,1743909221852,255,8,1,0,0,3,223,2997712904,191,4695075920384,127,1993039110688])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255],24,255,-8426899308922,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,773812997294,-4311047451858,3643469770649,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255]⟩] [⟨1,825745658931,-4311047451858,4518525092428,[(0, -51932661637)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255]⟩]) (HAppend.hAppend [⟨2,2622998789,0,2872279772144,[(0, 771189998505)],[2,3,7,11,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255]⟩] (HAppend.hAppend [⟨3,54555660426,0,2976145095418,[(2, -103865323274),(1, 1542379997010)],[3,7,11,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1491571477712,-4311047451858,8070150122186,[(1, -1331651637562)],[5,7,13,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,837138521223,0,6106851252719,[(5, 1963298869467),(3, -2347748582391)],[7,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,825370944818,-4311047451858,5288590948594,[(1, 749428226)],[9,11,13,15,31,63,95,127,143,159,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,54180946313,0,2975020953079,[(9, 2313569995515),(3, 1124142339)],[11,15,31,63,95,127,143,159,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1491196763599,-4311047451858,8723084222223,[(9, -1997477456343),(5, 1124142339)],[13,15,31,63,95,127,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,836763807110,0,6105352396267,[(13, 2617731825956),(11, -3130331443188),(7, 1498856452)],[15,31,63,95,127,143,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,836763807110,0,6105352396267,[(7, 3136819278878)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,836389092997,0,6103478825702,[(23, 1873570565),(15, 1873570565)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,836389092997,0,6103478825702,[(23, 1873570565)],[55,63,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,836014378884,0,6101230541024,[(55, 2248284678),(31, 2248284678)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,249504602949,0,1746906934756,[(31, 6743317707191)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,249129888836,0,1993039110688,[(95, 2622998791),(63, 4108191430336)],[127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,588008632387,0,4701820774418,[(7, 2732419814810)],[135,143,151,159,183,191,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,587633918274,0,4699947203853,[(135, 1873570565),(15, 2981549703646)],[143,159,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,587633918274,0,4699947203853,[(135, 3137193992991),(23, 2981549703646)],[151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,587259204161,0,4697698919175,[(151, 2248284678),(143, 2248284678),(31, 3230679592482)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,587259204161,0,4697698919175,[(151, 2248284678),(55, 3230679592482)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,586884490048,0,4695075920384,[(183, 2622998791),(159, 2622998791),(63, 3479809481318)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,374714113,0,2997712904,[(159, 7330202197239),(95, 1743909221852)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 2997712904),(191, 4695075920384),(127, 1993039110688)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,95,127,135,143,151,159,183,191,223]⟩
def initial : Sparse.Cells := [(23, 115, 62966573608204),(22, 39, 67269813069149),(21, 51, -226942685083362),(20, 9, -26630570127210),(19, 28, -140994750322379),(18, 6, -18513468650377),(17, 11, -67716383678193),(16, 3, -19041449066246),(15, 25, -66752314887623),(14, 11, -16164099571536),(13, 14, -108131748327492),(12, 3, -17822629962347),(11, 11, -90340594350637),(10, 3, -17828250674042),(9, 8, -72532952952810),(8, 2, -28907014368174),(7, 3, -20858290869380),(6, 1, -12789129994191),(5, 3, -27238708510676),(4, 1, -14121531059979),(3, 2, -14696026607240),(2, 1, -7655709310417),(1, 1, -12789879422417),(0, 1, -12737946760780)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,65,[62]⟩,⟨3,29,[]⟩]
def batchB002 : List Choice := [⟨5,27,[]⟩,⟨7,8,[]⟩]
def hB004P00000_1 : List Nat := [1,38,39,43,56,57,61,74,78,86,95]
def hB004P00000_2 : List Nat := [97,98,101,102]
def batchB004 : List Choice := [⟨9,105,(HAppend.hAppend hB004P00000_1 hB004P00000_2)⟩]
def batchB005 : List Choice := [⟨11,18,[15]⟩,⟨13,16,[13]⟩,⟨15,8,[5]⟩,⟨23,4,[]⟩,⟨31,4,[]⟩,⟨55,4,[3]⟩,⟨63,4,[2,3]⟩,⟨95,2,[]⟩,⟨127,2,[1]⟩,⟨135,2,[]⟩,⟨143,2,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 batchB005))⟩
end NOTTKernel.R06442

namespace NOTTKernel.R06442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06442

namespace NOTTKernel.R06442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06442

namespace NOTTKernel.R06442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06442

namespace NOTTKernel.R06442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06442

namespace NOTTKernel.R06442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06442

namespace NOTTKernel.R06442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB004P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 13, 173552752128808165690625007923066615989349269942889903875722528908724657273731204495537748627467134140810346793766934721521869125124664512155961460186737422626324796977453092557706362814079306214439142442481177234685308911834798260233494004588725896257965870099130333684334405841953511631674289083647781125830556352956930994665737738913140581163328995021835015250350884154827614715214765305876721783224136887175840562650347031588180525711383)] 10 100822498273258109253762192267273)]
theorem rootB004 : Sparse.beginGate view 9 = some sB004P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB004P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 4, 2941487259374275789326558409086906332336881650934715216044424259832444919259477907218161147060017827441763936886632371334189363469226007)] 1 127),(Sparse.frame 127 [(2251799813685248, 13, 173552752128808165690625007923066615989349269942889903875722528908724657273731204495537748627467134140810346793766934721521869125124664512155961460186737422626324796977453092557706362814079306214439142442481177234685308911834798260233494004588725896257965870099130333684334405841953511631674289083647781125830556352956930994665737738913140581163328995021835015250350884154827614715214765305876721783224136887175840562650347031588180525711383)] 4 1366399645791)]
theorem passB004P00000_1 : Sparse.Segment view sB004P00000_0 0 hB004P00000_1 sB004P00000_1 96 :=
  FilterStep.segment view sB004P00000_0 0 hB004P00000_1 sB004P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB004P00000_2 : Sparse.Segment view sB004P00000_1 96 hB004P00000_2 [] 105 :=
  FilterStep.segment view sB004P00000_1 96 hB004P00000_2 [] 9 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06442

namespace NOTTKernel.R06442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 9 rootB004 (Sparse.join passB004P00000_1 passB004P00000_2)
end NOTTKernel.R06442

namespace NOTTKernel.R06442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06442

namespace NOTTKernel.R06442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 passB005))
end NOTTKernel.R06442

namespace NOTTKernel.R06442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,7],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06442
