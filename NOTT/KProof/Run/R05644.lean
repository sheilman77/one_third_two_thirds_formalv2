import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,5,119],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10064682655985,[],[[34460682364930000,7,4,5],[27570751552070000,7,5,6],[1638482940877000000000,5,6,7],[519890726547000,12,3,6],[1638482940877000000,27,8688],[80853319980000000,1,0],[80853319980000000,1,1],[80853319980000000,1,2],[80853319980000000,1,3],[80853319980000000,1,4],[80853319980000000,1,5],[80853319980000000,1,6],[80853319980000000,1,7]]⟩
def wire : List Int := (([8,6,-11375093387944,28,0,0,0,1703165596859,-9830897645262,0,1,1,0,1695080264861,-9830897645262,1,0,8085331998,2,1,1,1695080264861,0,1,0,8085331998,3,2,1,1686994932863,0,2,2,16170663996,1,16170663996,5,2,1,4010748903567,-9830897645262,1,1,-4631337277412,7,3,1,4859183831750] ++ ([0,2,5,-2545304784549,3,-9516566696661,9,2,1,1167104206316,-9830897645262,1,1,1055952117090,11,3,1,1159018874318,0,2,9,24255995994,3,1583928175635,13,3,1,3482772845022,-9830897645262,2,9,-6947005916118,5,1583928175635,15,4,1,4331207773205,0,3,13,-3393739712732,11,-12688755595548,7,2111904234180,23,4] ++ [1,548510003079,0,1,7,17242695314684,31,5,1,20533944534,0,2,23,2639880292725,15,21553369143355,39,4,1,4854820551212,0,1,7,17453122152,47,5,1,4326844492667,0,2,39,2639880292725,15,21816402690,55,5,1,544146722541,0,2,39,21553369143355,23,21816402690,63,6,1,16170663996])) ++ ([0,3,55,3167856351270,47,25864042972026,31,26179683228,69,3,1,4002663571569,-9830897645262,1,5,24255995994,71,4,1,4851098499752,0,2,69,-3393739712732,7,32341327992,77,4,1,3474687513024,-9830897645262,2,69,2111904234180,13,32341327992,79,5,1,4323122441207,0,3,77,-4242174640915,71,2639880292725,15,40426659990] ++ ([87,5,1,540424671081,0,2,71,21553369143355,23,40426659990,95,6,1,12448612536,0,3,87,3167856351270,79,25864042972026,31,48511991988,103,5,1,4846735219214,0,2,71,21816402690,39,40426659990,111,6,1,4318759160669,0,3,103,3167856351270,79,26179683228,47,48511991988,119,6,1,536061390543] ++ [0,3,103,25864042972026,87,26179683228,55,48511991988,127,7,1,8085331998,0,4,119,3695832409815,111,30174716800697,95,30542963766,63,56597323986,247,7,1,527976058545,0,1,119,56597323986,255,8,1,0,0,2,247,4223808468360,127,64682655984])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,247,255],28,255,-11375093387944,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1703165596859,-9830897645262,10096644604627,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend [⟨1,1695080264861,-9830897645262,10088559272629,[(0, 8085331998)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,247,255]⟩] [⟨2,1695080264861,0,10525917186482,[(0, 8085331998)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩])) (HAppend.hAppend [⟨3,1686994932863,0,10509746522486,[(2, 16170663996),(1, 16170663996)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4010748903567,-9830897645262,17481008434598,[(1, -4631337277412)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4859183831750,0,20026313219147,[(5, -2545304784549),(3, -9516566696661)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1167104206316,-9830897645262,9032607155539,[(1, 1055952117090)],[9,11,13,15,31,47,63,77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1159018874318,0,9008351159545,[(9, 24255995994),(3, 1583928175635)],[11,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3482772845022,-9830897645262,18303367042361,[(9, -6947005916118),(5, 1583928175635)],[13,15,31,47,63,77,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4331207773205,0,21697106755093,[(13, -3393739712732),(11, -12688755595548),(7, 2111904234180)],[15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,548510003079,0,2783617904463,[(7, 17242695314684)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,20533944534,0,143737611738,[(23, 2639880292725),(15, 21553369143355)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,4854820551212,0,24842505474595,[(7, 17453122152)],[39,47,55,63,103,111,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4326844492667,0,25985322951996,[(39, 2639880292725),(15, 21816402690)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,544146722541,0,3289136331240,[(39, 21553369143355),(23, 21816402690)],[55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,16170663996,0,121279979970,[(55, 3167856351270),(47, 25864042972026),(31, 26179683228)],[63,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨16,4002663571569,-9830897645262,21422711401643,[(5, 24255995994)],[69,71,77,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,4851098499752,0,24816451114375,[(69, -3393739712732),(7, 32341327992)],[71,79,87,95,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨18,3474687513024,-9830897645262,21717093950861,[(69, 2111904234180),(13, 32341327992)],[77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4323122441207,0,25959268591776,[(77, -4242174640915),(71, 2639880292725),(15, 40426659990)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,540424671081,0,3263081971020,[(71, 21553369143355),(23, 40426659990)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,12448612536,0,95225619750,[(87, 3167856351270),(79, 25864042972026),(31, 48511991988)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,4846735219214,0,29624558037825,[(71, 21816402690),(39, 40426659990)],[103,111,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4318759160669,0,30239399456681,[(103, 3167856351270),(79, 26179683228),(47, 48511991988)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,536061390543,0,3760515065799,[(103, 25864042972026),(87, 26179683228),(55, 48511991988)],[119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,8085331998,0,64682655984,[(119, 3695832409815),(111, 30174716800697),(95, 30542963766),(63, 56597323986)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 119 (default : Site)) [⟨26,527976058545,0,4223808468360,[(119, 56597323986)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(247, 4223808468360),(127, 64682655984)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,247]⟩
def initial : Sparse.Cells := [(27, 134, 853589879534668),(26, 20, 37271966518683),(25, 114, 724467920866609),(24, 20, 36140020038963),(23, 33, -616039434587835),(22, 7, -139566816699192),(21, 33, 133258600787307),(20, 7, -1764879158936),(19, 15, -287152423485957),(18, 3, -74962674395683),(17, 4, -79549263361249),(16, 1, -25804986982626),(15, 28, 98833789132987),(14, 6, -4050914641615),(13, 11, -212421516021864),(12, 3, -60226098928673),(11, 11, 11506632481052),(10, 3, -8550372351077),(9, 8, -160289589192886),(8, 2, -51334274303221),(7, 3, -29820618375492),(6, 1, -20141953584118),(5, 3, -60278458295129),(4, 1, -25829242978620),(3, 2, -22701674783900),(2, 1, -11367008055946),(1, 1, -21197905701208),(0, 1, -21205991033206)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,3,[]⟩,⟨7,0,[]⟩,⟨9,6,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,1,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05644

namespace NOTTKernel.R05644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05644

namespace NOTTKernel.R05644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05644

namespace NOTTKernel.R05644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05644

namespace NOTTKernel.R05644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05644

namespace NOTTKernel.R05644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05644

namespace NOTTKernel.R05644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,5,119],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05644
