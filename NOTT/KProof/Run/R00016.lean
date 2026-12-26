import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,0,1,1,7],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002123877901,[],[[206863649364300000,0,0,1],[335920457475000000,0,1,2],[190221591627400000,0,2,3],[130997478562000000,0,3,4],[119785076897600000,0,4,5],[329709373390000000,1,4],[289506235260000,7,3,4],[1009038591730000000,1,5],[3539796500000000,1,0],[3539796500000000,1,1],[3539796500000000,1,2],[3539796500000000,1,3]]⟩
def wire : List Int := (([6,3,-4231069523912,24,0,0,0,135290715111,0,0,1,1,1,142132412939,0,1,0,-6841697828,2,1,1,134936735461,0,1,0,2068990473293,3,2,1,141778433289,0,2,2,-13683395656,1,707959300,4,1,1,134936735461,0,1,0,3359558554400,5,2,1,141778433289] ++ ([0,2,4,-13683395656,1,3359912534050,6,2,1,134582755811,0,2,4,2069344452943,2,707959300,7,3,1,141424453639,0,3,6,-20525093484,5,1061938950,3,1061938950,9,2,1,105632132286,0,1,1,1975216477580,11,3,1,105278152636,0,2,9,1061938950,3,2011716758233,13,3] ++ [1,105278152636,0,2,9,3360266513700,5,109500841959,15,4,1,104924172986,0,3,13,1415918600,11,1415918600,7,146001122612,17,2,1,138112099126,0,1,1,1318015413246,19,3,1,137758119476,0,2,17,1061938950,3,1322035727059,21,3,1,137758119476,0,2,17,3360266513700,5,1322035727059])) ++ ([23,4,1,137404139826,0,3,21,1415918600,19,1415918600,7,1326056040872,25,3,1,101611818473,0,2,17,2011716758233,9,12060941439,27,4,1,101257838823,0,3,25,1415918600,19,2048217038886,11,16081255252,29,4,1,101257838823,0,3,25,3360620493350,21,146001122612,13,16081255252,31,5] ++ ([1,100903859173,0,4,29,1769898250,27,1769898250,23,182501403265,15,20101569065,39,4,1,40520594466,0,1,7,1601466205668,47,5,1,4020313813,0,2,39,182501403265,15,1702370064841,55,5,1,36500280653,0,2,39,1330076354685,23,504519295865,63,6,1,0,0,3,55,219001683918] ++ [47,24121882878,31,605423155038])))
def view : Image := ⟨[0,1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63],24,63,-4231069523912,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,135290715111,0,766454047137,[],[0,1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63]⟩] [⟨1,142132412939,0,773295744965,[(0, -6841697828)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63]⟩]) (HAppend.hAppend [⟨2,134936735461,0,751708712531,[(0, 2068990473293)],[2,3,6,7,11,15,19,23,27,31,39,47,55,63]⟩] (HAppend.hAppend [⟨3,141778433289,0,772587785665,[(2, -13683395656),(1, 707959300)],[3,7,11,15,19,23,27,31,39,47,55,63]⟩] [⟨4,134936735461,0,719091754843,[(0, 3359558554400)],[4,5,6,7,13,15,21,23,29,31,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨5,141778433289,0,732775150499,[(4, -13683395656),(1, 3359912534050)],[5,7,13,15,21,23,29,31,39,47,55,63]⟩] [⟨6,134582755811,0,751000753231,[(4, 2069344452943),(2, 707959300)],[6,7,15,23,31,39,47,55,63]⟩]) (HAppend.hAppend [⟨7,141424453639,0,771525846715,[(6, -20525093484),(5, 1061938950),(3, 1061938950)],[7,15,23,31,39,47,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,105632132286,0,620669913327,[(1, 1975216477580)],[9,11,13,15,25,27,29,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,105278152636,0,623274308540,[(9, 1061938950),(3, 2011716758233)],[11,15,27,31,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨10,105278152636,0,623274308540,[(9, 3360266513700),(5, 109500841959)],[13,15,29,31,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,104924172986,0,625524724103,[(13, 1415918600),(11, 1415918600),(7, 146001122612)],[15,31,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨12,138112099126,0,725998837333,[(1, 1318015413246)],[17,19,21,23,25,27,29,31,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,137758119476,0,724936898383,[(17, 1061938950),(3, 1322035727059)],[19,23,27,31,55,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,137758119476,0,724936898383,[(17, 3360266513700),(5, 1322035727059)],[21,23,29,31,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,137404139826,0,723520979783,[(21, 1415918600),(19, 1415918600),(7, 1326056040872)],[23,31,55,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨16,101611818473,0,608608971888,[(17, 2011716758233),(9, 12060941439)],[25,27,29,31,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨17,101257838823,0,607193053288,[(25, 1415918600),(19, 2048217038886),(11, 16081255252)],[27,31,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,101257838823,0,607193053288,[(25, 3360620493350),(21, 146001122612),(13, 16081255252)],[29,31,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,100903859173,0,605423155038,[(29, 1769898250),(27, 1769898250),(23, 182501403265),(15, 20101569065)],[31,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,40520594466,0,206623286143,[(7, 1601466205668)],[39,47,55,63]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨21,4020313813,0,24121882878,[(39, 182501403265),(15, 1702370064841)],[47,63]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,36500280653,0,219001683918,[(39, 1330076354685),(23, 504519295865)],[55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,0,0,[(55, 219001683918),(47, 24121882878),(31, 605423155038)],[63]⟩]))))))).toArray,[1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55]⟩
def initial : Sparse.Cells := [(23, 76, 24160911282770),(22, 18, 7888842050397),(21, 18, 8565966480845),(20, 6, 432298433379),(19, 40, -20887047652320),(18, 8, 4923304774376),(17, 8, -8301979254968),(16, 2, -3158812852982),(15, 12, -6578146061472),(14, 3, 1321249106466),(13, 3, -6687728124141),(12, 1, -2919895808494),(11, 12, -13389781150216),(10, 3, -446619599400),(9, 3, -4651164997459),(8, 1, -2262694744160),(7, 6, -9176498800629),(6, 2, -963537607888),(5, 2, -1763193052858),(4, 1, -871510969512),(3, 2, -6412965708715),(2, 1, -2162079050619),(1, 1, -4237911221740),(0, 1, -4231069523912)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [44,45,46,83]
def hB000P00000_2 : List Nat := [114,115,131,132]
def batchB000 : List Choice := [⟨1,141,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,42,[]⟩]
def batchB002 : List Choice := [⟨3,61,[1,32,39,46,49,51,54]⟩,⟨4,6,[]⟩,⟨5,4,[]⟩,⟨6,3,[]⟩,⟨7,4,[]⟩]
def batchB007 : List Choice := [⟨9,29,[12,13]⟩,⟨11,20,[1,2,5,8,11,14,17]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨17,14,[4,5]⟩,⟨19,10,[1,2]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,4,[]⟩,⟨27,1,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R00016

namespace NOTTKernel.R00016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00016

namespace NOTTKernel.R00016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00016

namespace NOTTKernel.R00016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00016

namespace NOTTKernel.R00016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 20, 4657119901773311907868760411126842964007507344774766266281742520507195572377309520556065517015244542713205750599085509415217946108677900018546612931413342056912923028291124956015273158537940632873909621752107481025405311782662705647439918625797658838699705274243439237541006270966045676640738418404183300566261818247266060919821016951296401746128628556560074012249736927329660805124799250024823389168746478913575045940784297740840706178218528103485468406764038180982369090884347646681058464002382192641698654285347826858126566603330058189909766649861631283930973359299830319397533855378165347497138858768400724595934979819291084427175491371031)] 12 71810775675695514840165021663830743041)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 12, 1631821286324372450352355004089269902121333594338760330210767096132737625031136800609829120269110996743906263716465370839998113605315054789671760666014645282807388089771306146791690005980324585791224790010156647981121845146989905619671925493256016961939467137449655422472070855869558331735877318085308430537230727286512409356528645011156753727094628099949950674892558370786076772557928132678076735511)] 2 63515),(Sparse.frame 127 [(281474976710656, 20, 4657119901773311907868760411126842964007507344774766266281742520507195572377309520556065517015244542713205750599085509415217946108677900018546612931413342056912923028291124956015273158537940632873909621752107481025405311782662705647439918625797658838699705274243439237541006270966045676640738418404183300566261818247266060919821016951296401746128628556560074012249736927329660805124799250024823389168746478913575045940784297740840706178218528103485468406764038180982369090884347646681058464002382192641698654285347826858126566603330058189909766649861631283930973359299830319397533855378165347497138858768400724595934979819291084427175491371031)] 10 17121023100780371389428382316549)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 141 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 45 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00016

namespace NOTTKernel.R00016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00016

namespace NOTTKernel.R00016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00016

namespace NOTTKernel.R00016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00016

namespace NOTTKernel.R00016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00016

namespace NOTTKernel.R00016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB007))
end NOTTKernel.R00016

namespace NOTTKernel.R00016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,0,1,1,7],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00016
