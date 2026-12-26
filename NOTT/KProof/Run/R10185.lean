import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,3,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030502277417,[],[[143551680631500000,4,4,5],[32449143276940000,7,5,6],[27106076362460000,7,6,7],[260896122974600000,6,7],[38127846770000000,1,0],[38127846770000000,1,1],[38127846770000000,1,2],[38127846770000000,1,3],[38127846770000000,1,4],[38127846770000000,1,5],[38127846770000000,1,6],[38127846770000000,1,7]]⟩
def wire : List Int := (([8,7,-22837194134080,32,0,0,0,2639463507158,0,0,1,1,0,2635650722481,0,1,0,3812784677,2,1,0,2635650722481,0,1,0,3812784677,3,2,1,4354716316309,0,2,2,-3438131187656,1,-3438131187656,5,2,1,2631837937804,0,1,1,7625569354,7,3,1,4455409155132] ++ ([0,2,5,-5470713651984,3,-302078516469,15,4,1,4556101993955,0,1,7,-402771355292,23,4,1,2911573940641,0,1,7,6175340857964,31,5,1,3012266779464,0,2,23,-503464194115,15,7719176072455,47,5,1,1831862608251,0,1,15,13621196928520,63,6,1,288027393760,0,2,47,9263011286946] ++ [31,16345436314224,67,3,1,4211488695092,0,1,3,429682863651,71,4,1,4312181533915,0,2,67,-402771355292,7,572910484868,79,5,1,4412874372738,0,2,71,-503464194115,15,716138106085,87,5,1,2768346319424,0,2,71,7719176072455,23,716138106085,95,6,1,2869039158247,0,3,87,-604157032938])) ++ (([79,9263011286946,31,859365727302,111,6,1,1688634987034,0,2,79,16345436314224,47,859365727302,127,7,1,144799772543,0,3,111,10806846501437,95,19069675699928,63,1002593348519,131,3,1,4209916543766,0,1,3,434399317629,135,4,1,4310609382589,0,2,131,-402771355292,7,579199090172,143,5,1,4411302221412] ++ [0,2,135,-503464194115,15,723998862715,151,5,1,2766774168098,0,2,135,7719176072455,23,723998862715,159,6,1,2867467006921,0,3,151,-604157032938,143,9263011286946,31,868798635258,175,6,1,1687062835708,0,2,143,16345436314224,47,868798635258,191,7,1,143227621217,0,3,175,10806846501437,159,19069675699928]) ++ ([63,1013598407801,195,4,1,4066688922549,0,2,131,572910484868,67,579199090172,199,5,1,4167381761372,0,3,195,-503464194115,135,716138106085,71,723998862715,207,6,1,4268074600195,0,3,199,-604157032938,143,859365727302,79,868798635258,215,6,1,2623546546881,0,3,199,9263011286946,151,859365727302,87,868798635258] ++ [223,7,1,2724239385704,0,4,215,-704849871761,207,10806846501437,159,1002593348519,95,1013598407801,239,7,1,1543835214491,0,3,207,19069675699928,175,1002593348519,111,1013598407801,255,8,1,0,0,4,239,12350681715928,223,21793915085632,191,1145820969736,127,1158398180344])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,131,135,143,151,159,175,191,195,199,207,215,223,239,255],32,255,-22837194134080,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2639463507158,0,18717457057657,[],[0,1,2,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,131,135,143,151,159,175,191,195,199,207,215,223,239,255]⟩] (HAppend.hAppend [⟨1,2635650722481,0,18713644272980,[(0, 3812784677)],[1,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,131,135,143,151,159,175,191,195,199,207,215,223,239,255]⟩] [⟨2,2635650722481,0,20436522651485,[(0, 3812784677)],[2,3,7,15,23,31,47,63,67,71,79,87,95,111,127,131,135,143,151,159,175,191,195,199,207,215,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4354716316309,0,23874653839141,[(2, -3438131187656),(1, -3438131187656)],[3,7,15,23,31,47,63,67,71,79,87,95,111,127,131,135,143,151,159,175,191,195,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2631837937804,0,18706018703626,[(1, 7625569354)],[5,7,15,23,31,47,63,71,79,87,95,111,127,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4455409155132,0,24176732355610,[(5, -5470713651984),(3, -302078516469)],[7,15,23,31,47,63,71,79,87,95,111,127,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,4556101993955,0,25043627593003,[(7, -402771355292)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2911573940641,0,18001391497646,[(7, 6175340857964)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,3012266779464,0,18504855691761,[(23, -503464194115),(15, 7719176072455)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1831862608251,0,11422430664483,[(15, 13621196928520)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,288027393760,0,2159419377537,[(47, 9263011286946),(31, 16345436314224)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,4211488695092,0,26940321564497,[(3, 429682863651)],[67,71,79,87,95,111,127,195,199,207,215,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,4312181533915,0,27343092919789,[(67, -402771355292),(7, 572910484868)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4412874372738,0,28310680996005,[(71, -503464194115),(15, 716138106085)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2768346319424,0,19623916847334,[(71, 7719176072455),(23, 716138106085)],[87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2869039158247,0,20228073880272,[(87, -604157032938),(79, 9263011286946),(31, 859365727302)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1688634987034,0,11965244681781,[(79, 16345436314224),(47, 859365727302)],[111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,144799772543,0,1158398180344,[(111, 10806846501437),(95, 19069675699928),(63, 1002593348519)],[127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,4209916543766,0,26927744353889,[(3, 434399317629)],[131,135,143,151,159,175,191,195,199,207,215,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,4310609382589,0,27330515709181,[(131, -402771355292),(7, 579199090172)],[135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4411302221412,0,28298103785397,[(135, -503464194115),(15, 723998862715)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,2766774168098,0,19611339636726,[(135, 7719176072455),(23, 723998862715)],[151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,2867467006921,0,20215496669664,[(151, -604157032938),(143, 9263011286946),(31, 868798635258)],[159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨23,1687062835708,0,11952667471173,[(143, 16345436314224),(47, 868798635258)],[175,191,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,143227621217,0,1145820969736,[(175, 10806846501437),(159, 19069675699928),(63, 1013598407801)],[191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,4066688922549,0,29848612306702,[(131, 572910484868),(67, 579199090172)],[195,199,207,215,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,4167381761372,0,30352076500817,[(195, -503464194115),(135, 716138106085),(71, 723998862715)],[199,207,215,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,4268074600195,0,31420357415856,[(199, -604157032938),(143, 859365727302),(79, 868798635258)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,2623546546881,0,21089065213871,[(199, 9263011286946),(151, 859365727302),(87, 868798635258)],[215,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,2724239385704,0,21793915085632,[(215, -704849871761),(207, 10806846501437),(159, 1002593348519),(95, 1013598407801)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,1543835214491,0,12350681715928,[(207, 19069675699928),(175, 1002593348519),(111, 1013598407801)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(239, 12350681715928),(223, 21793915085632),(191, 1145820969736),(127, 1158398180344)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,131,135,143,151,159,175,191,195,199,207,215,223,239]⟩
def initial : Sparse.Cells := [(31, 240, 695692568600952),(30, 52, -438332778503960),(29, 104, -1801459404328176),(28, 30, -525482343069580),(27, 30, -785317775493192),(26, 14, -360266784127958),(25, 4, -101053666635596),(24, 42, -34877743158920),(23, 11, -123601601805251),(22, 22, -418957521929736),(21, 8, -154335575432794),(20, 8, -215183113405412),(19, 5, -132185823418017),(18, 2, -51674226438860),(17, 42, -35217327845336),(16, 11, -123681781522877),(15, 22, -419117881364988),(14, 8, -154387456426552),(13, 8, -215234994399170),(12, 5, -132214122141885),(11, 2, -51683659346816),(10, 9, -39849182008365),(9, 3, -41788374819405),(8, 6, -123922458935142),(7, 3, -62917628965197),(6, 3, -82651965604965),(5, 3, -81443651539089),(4, 1, -22825755780049),(3, 2, -52543025074118),(2, 1, -22833381349403),(1, 1, -22833381349403),(0, 1, -22837194134080)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,6,[2]⟩,⟨63,15,[1,2,3,4,10,12]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨195,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10185

namespace NOTTKernel.R10185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10185

namespace NOTTKernel.R10185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10185

namespace NOTTKernel.R10185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10185

namespace NOTTKernel.R10185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10185

namespace NOTTKernel.R10185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10185

namespace NOTTKernel.R10185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,3,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10185
