import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,27,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002107319705,[],[[294660148754000000,0,2,3],[308305916718200000,0,3,4],[379654260479800000,0,4,5],[41089061180000000,1,6],[1702146642890000000,1,7],[2634149630000000,1,0],[2634149630000000,1,1],[2634149630000000,1,2],[2634149630000000,1,3],[2634149630000000,1,4],[2634149630000000,1,5]]⟩
def wire : List Int := (([8,2,-4914244930917,26,0,0,0,175904060185,0,0,1,1,0,175640645222,0,1,0,263414963,2,1,1,175640645222,0,1,0,263414963,3,2,1,175377230259,0,2,2,526829926,1,526829926,5,2,1,175377230259,0,1,1,526829926,7,3,1,175113815296] ++ ([0,2,5,790244889,3,790244889,9,2,1,175377230259,0,1,1,2947128317466,11,3,1,175113815296,0,2,9,790244889,3,2947391732429,13,3,1,175113815296,0,2,9,790244889,5,790244889,15,4,1,174850400333,0,3,13,1053659852,11,1053659852,7,1053659852,19,3] ++ [1,175113815296,0,1,3,3083849412071,23,4,1,174850400333,0,2,19,1053659852,7,3084112827034,27,4,1,174850400333,0,2,19,2947655147392,11,1053659852,31,5,1,174586985370,0,3,27,1317074815,23,1317074815,15,1317074815,37,3,1,175113815296,0,1,5,3797332849687,39,4])) ++ ([1,174850400333,0,2,37,1053659852,7,3797596264650,45,4,1,174850400333,0,2,37,1053659852,13,3797596264650,47,5,1,174586985370,0,3,45,1317074815,39,1317074815,15,3797859679613,55,5,1,174586985370,0,2,39,3084376241997,23,1317074815,63,6,1,174323570407,0,3,55,1580489778] ++ ([47,1580489778,31,1580489778,91,5,1,170741494215,0,1,27,20544530590,95,6,1,170478079252,0,2,91,1580489778,31,24653436708,127,7,1,170214664289,0,2,95,1843904741,63,28762342826,175,6,1,4372321081,0,1,47,1021287985734,191,7,1,4108906118,0,2,175,1843904741] ++ [63,1191502650023,255,8,1,0,0,2,191,32871248944,127,1361717314312])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,175,191,255],26,255,-4914244930917,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,175904060185,0,1229905613190,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,175,191,255]⟩] (HAppend.hAppend [⟨1,175640645222,0,1229642198227,[(0, 263414963)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,175,191,255]⟩] [⟨2,175640645222,0,1229642198227,[(0, 263414963)],[2,3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,175,191,255]⟩])) (HAppend.hAppend [⟨3,175377230259,0,1229115368301,[(2, 526829926),(1, 526829926)],[3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,175377230259,0,1229115368301,[(1, 526829926)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,175113815296,0,1228325123412,[(5, 790244889),(3, 790244889)],[7,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,175377230259,0,1229115368301,[(1, 2947128317466)],[9,11,13,15,27,31,45,47,63,91,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,175113815296,0,1228325123412,[(9, 790244889),(3, 2947391732429)],[11,15,27,31,47,63,91,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,175113815296,0,1228325123412,[(9, 790244889),(5, 790244889)],[13,15,31,45,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,174850400333,0,1227271463560,[(13, 1053659852),(11, 1053659852),(7, 1053659852)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,175113815296,0,1228325123412,[(3, 3083849412071)],[19,23,27,31,55,63,91,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,174850400333,0,1227271463560,[(19, 1053659852),(7, 3084112827034)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,174850400333,0,1227271463560,[(19, 2947655147392),(11, 1053659852)],[27,31,63,91,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,174586985370,0,1225954388745,[(27, 1317074815),(23, 1317074815),(15, 1317074815)],[31,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,175113815296,0,1058373874086,[(5, 3797332849687)],[37,39,45,47,55,63,127,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,174850400333,0,1057320214234,[(37, 1053659852),(7, 3797596264650)],[39,47,55,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,174850400333,0,1057320214234,[(37, 1053659852),(13, 3797596264650)],[45,47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,174586985370,0,1056003139419,[(45, 1317074815),(39, 1317074815),(15, 3797859679613)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,174586985370,0,1225954388745,[(39, 3084376241997),(23, 1317074815)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,174323570407,0,1224373898967,[(55, 1580489778),(47, 1580489778),(31, 1580489778)],[63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 27 (default : Site)) (HAppend.hAppend [⟨20,170741494215,0,1365141708831,[(27, 20544530590)],[91,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,170478079252,0,1363561219053,[(91, 1580489778),(31, 24653436708)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,170214664289,0,1361717314312,[(95, 1843904741),(63, 28762342826)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨23,4372321081,0,34715153685,[(47, 1021287985734)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,4108906118,0,32871248944,[(175, 1843904741),(63, 1191502650023)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 32871248944),(127, 1361717314312)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,175,191]⟩
def initial : Sparse.Cells := [(25, 122, 24762988849327),(24, 57, 19966552461167),(23, 15, 13346060698600),(22, 65, -85588850231928),(21, 23, -43389000330149),(20, 5, -3556205481421),(19, 42, -43450278109514),(18, 9, -1258940434418),(17, 15, -1973259087410),(16, 3, -398603041927),(15, 4, -4460272705956),(14, 1, -1116121836341),(13, 18, -40284459158362),(12, 5, -3658928134371),(11, 5, -9142758070525),(10, 2, -3659210547914),(9, 8, -27506480300136),(8, 2, -6878727394738),(7, 3, -5898188860797),(6, 1, -1966853198488),(5, 3, -14737993323417),(4, 1, -4913454686028),(3, 2, -9826909372056),(2, 1, -4913981515954),(1, 1, -4913981515954),(0, 1, -4914244930917)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,88,[]⟩]
def batchB001 : List Choice := [⟨3,61,[]⟩]
def hB002P00000_1 : List Nat := [1,92]
def hB002P00000_2 : List Nat := [119,143,150,160,171]
def batchB002 : List Choice := [⟨5,177,(HAppend.hAppend hB002P00000_1 hB002P00000_2)⟩]
def batchB003 : List Choice := [⟨7,40,[34]⟩,⟨9,43,[39]⟩]
def batchB005 : List Choice := [⟨11,21,[]⟩,⟨13,30,[24]⟩,⟨15,16,[10]⟩,⟨19,4,[]⟩,⟨23,8,[]⟩,⟨27,4,[]⟩,⟨31,5,[1]⟩,⟨37,0,[]⟩]
def batchB013 : List Choice := [⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨91,2,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB013)))⟩
end NOTTKernel.R02473

namespace NOTTKernel.R02473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02473

namespace NOTTKernel.R02473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02473

namespace NOTTKernel.R02473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02473

namespace NOTTKernel.R02473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02473

namespace NOTTKernel.R02473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02473

namespace NOTTKernel.R02473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 17, 93053815757085732144775127792253085973059330614327858483851457999682042653666773998222355489965911607992486709953211061720438128290248275180778987549428315682967313903353307001284616044723111984670240581274985025241385534731671225966894393931029823022081727564390851754092202524550877207603479081800046396080659774608812530625129547448866139573697445764040335135628582302724290066921313005087663484775602823439654178621243121288542574780283545013662455772958199787128628419829669627723667656063399502137321351116130083007694964652637869545529024430480451599336161305)] 7 7010880045466400077829)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 6, 455001599213088812987937245091539801585205620278928016249950500268136728478058598038685798594135224470208010928220207922360069176860888935878871425954715027194850752036258056853924351061250974808232100991001)] 1 95),(Sparse.frame 126 [(2251799813685248, 17, 769739588572239483067083353703164114835695872796155693679675729652555824432533019188567017848104280784043092059889266821796745943868768585635025109492931748629863581912411233935338832327708347855673019725174397107087890750337756806065075490460751731973999914334520579852498185314931289714621499523273581762375461862916481849354663226658367450236060230574758380730643751512836192825290511020385814577934381603392321014772120038508313858576742473340312931837539677029675412313212701989774841384509465092821562844175351635917786955425895018684564893183172852125845775830830354457)] 1 95),(Sparse.frame 127 [(1125899906842624, 17, 93053815757085732144775127792253085973059330614327858483851457999682042653666773998222355489965911607992486709953211061720438128290248275180778987549428315682967313903353307001284616044723111984670240581274985025241385534731671225966894393931029823022081727564390851754092202524550877207603479081800046396080659774608812530625129547448866139573697445764040335135628582302724290066921313005087663484775602823439654178621243121288542574780283545013662455772958199787128628419829669627723667656063399502137321351116130083007694964652637869545529024430480451599336161305)] 6 3423281272200390663)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 hB002P00000_2 [] 177 :=
  FilterStep.segment view sB002P00000_1 96 hB002P00000_2 [] 81 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02473

namespace NOTTKernel.R02473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R02473

namespace NOTTKernel.R02473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02473

namespace NOTTKernel.R02473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02473

namespace NOTTKernel.R02473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02473

namespace NOTTKernel.R02473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB013)))
end NOTTKernel.R02473

namespace NOTTKernel.R02473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,27,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02473
