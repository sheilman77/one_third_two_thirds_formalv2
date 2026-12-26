import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,11,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033186904144,[],[[41240855985640000,7,4,5],[17559771658890000000,1,6],[27429378773540000000,1,7],[1385296084229000000000,5,5,7],[41483630180000000,1,0],[41483630180000000,1,1],[41483630180000000,1,2],[41483630180000000,1,3],[41483630180000000,1,4],[41483630180000000,1,5]]⟩
def wire : List Int := (([8,2,-39100894797342,28,0,0,0,4523805221350,0,0,1,1,0,4519656858332,0,1,0,4148363018,2,1,1,4519656858332,0,1,0,4148363018,3,2,1,6925846055067,0,2,2,-4812378393470,1,-4812378393470,5,2,1,4515508495314,0,1,1,8296726036,7,3,1,6921697692049] ++ ([0,2,5,-7218567590205,3,12445089054,9,2,1,4515508495314,0,1,1,8296726036,11,3,1,6921697692049,0,2,9,-7218567590205,3,12445089054,13,3,1,4511360132296,0,2,9,12445089054,5,12445089054,15,4,1,6917549329031,0,3,13,-9624756786940,11,16593452072,7,16593452072,23,4] ++ [1,1768422254944,0,1,7,20613101748420,31,5,1,1764273891926,0,2,23,20741815090,15,25766377185525,35,3,1,8275191122155,0,1,3,-4048035201264,39,4,1,8271042759137,0,2,35,16593452072,7,-5397380268352,43,4,1,8271042759137,0,2,35,16593452072,11,-5397380268352,47,5,1,8266894396119])) ++ ([0,3,43,20741815090,39,20741815090,15,-6746725335440,55,5,1,3117767322032,0,2,39,25766377185525,23,-6746725335440,63,6,1,3113618959014,0,3,55,24890178108,47,30919652622630,31,-8096070402528,75,4,1,5165720526160,0,1,11,7023908663556,79,5,1,5161572163142,0,2,75,20741815090,15,8779885829445] ++ ([95,6,1,8296726037,0,2,79,30919652622630,31,10535862995334,107,5,1,6515065593248,0,2,75,-6746725335440,43,8779885829445,111,6,1,6510917230230,0,3,107,24890178108,79,-8096070402528,47,10535862995334,127,7,1,1357641793125,0,3,111,36072928059735,95,-9445415469616,63,12291840161223,175,6,1,6909252602994] ++ [0,1,47,8145850758750,191,7,1,1755977165889,0,2,175,36072928059735,63,9503492551875,239,7,1,5153275437105,0,2,175,12291840161223,111,9503492551875,255,8,1,0,0,3,239,41226203496840,191,14047817327112,127,10861134345000])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,175,191,239,255],28,255,-39100894797342,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4523805221350,0,25379302933077,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,4519656858332,0,25375154570059,[(0, 4148363018)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,175,191,239,255]⟩] [⟨2,4519656858332,0,27785492129812,[(0, 4148363018)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,6925846055067,0,32597870523282,[(2, -4812378393470),(1, -4812378393470)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4515508495314,0,25366857844023,[(1, 8296726036)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6921697692049,0,32585425434228,[(5, -7218567590205),(3, 12445089054)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4515508495314,0,28105647358357,[(1, 8296726036)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6921697692049,0,37734552508315,[(9, -7218567590205),(3, 12445089054)],[11,15,31,43,47,63,75,79,95,107,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4511360132296,0,28093202269303,[(9, 12445089054),(5, 12445089054)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6917549329031,0,37717959056243,[(13, -9624756786940),(11, 16593452072),(7, 16593452072)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1768422254944,0,11972323685808,[(7, 20613101748420)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1764273891926,0,11951581870718,[(23, 20741815090),(15, 25766377185525)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,8275191122155,0,48960835321928,[(3, -4048035201264)],[35,39,43,47,55,63,107,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,8271042759137,0,48944241869856,[(35, 16593452072),(7, -5397380268352)],[39,47,55,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,8271042759137,0,54093368943943,[(35, 16593452072),(11, -5397380268352)],[43,47,63,107,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,8266894396119,0,54072627128853,[(43, 20741815090),(39, 20741815090),(15, -6746725335440)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,3117767322032,0,23177864684331,[(39, 25766377185525),(23, -6746725335440)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3113618959014,0,23152974506223,[(55, 24890178108),(47, 30919652622630),(31, -8096070402528)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨18,5165720526160,0,32356113313104,[(11, 7023908663556)],[75,79,95,107,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,5161572163142,0,32335371498014,[(75, 20741815090),(15, 8779885829445)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,8296726037,0,1415718875384,[(79, 30919652622630),(31, 10535862995334)],[95,127,255]⟩] (List.replicate 11 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6515065593248,0,46958952582843,[(75, -6746725335440),(43, 8779885829445)],[107,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,6510917230230,0,46934062404735,[(107, 24890178108),(79, -8096070402528),(47, 10535862995334)],[111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,1357641793125,0,10861134345000,[(111, 36072928059735),(95, -9445415469616),(63, 12291840161223)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,6909252602994,0,50120745386847,[(47, 8145850758750)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,1755977165889,0,14047817327112,[(175, 36072928059735),(63, 9503492551875)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨26,5153275437105,0,41226203496840,[(175, 12291840161223),(111, 9503492551875)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 41226203496840),(191, 14047817327112),(127, 10861134345000)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(27, 206, 644618525241930),(26, 55, -1746710364152749),(25, 55, -649383022549981),(24, 18, -764991087996984),(23, 96, -1042028130492700),(22, 37, -1554601623477154),(21, 8, -335543048379401),(20, 22, -183789926811838),(19, 11, -408230054356337),(18, 3, -113028650785305),(17, 37, -885333864047602),(16, 8, -209843012344409),(15, 18, -911616401654484),(14, 5, -246173650735001),(13, 5, -246173650735001),(12, 2, -95914320058116),(11, 11, -231570544253105),(10, 3, -72261071530713),(9, 8, -365502715651862),(8, 2, -78152009238468),(7, 3, -134100376775973),(6, 1, -39088449708288),(5, 3, -134100376775973),(4, 1, -39088449708288),(3, 2, -87818249655588),(2, 1, -39096746434324),(1, 1, -39096746434324),(0, 1, -39100894797342)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,15,[]⟩,⟨3,14,[]⟩,⟨5,13,[]⟩,⟨7,11,[]⟩,⟨9,10,[]⟩,⟨11,8,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,15,[10,11]⟩,⟨31,10,[5,6]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,4,[1]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R04294

namespace NOTTKernel.R04294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04294

namespace NOTTKernel.R04294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04294

namespace NOTTKernel.R04294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04294

namespace NOTTKernel.R04294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04294

namespace NOTTKernel.R04294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04294

namespace NOTTKernel.R04294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R04294

namespace NOTTKernel.R04294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,11,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04294
