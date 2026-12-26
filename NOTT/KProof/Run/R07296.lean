import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10077786620504,[],[[52239946508740000,7,6,7],[477600534912600000,6,7],[97233275630000000,1,0],[97233275630000000,1,1],[97233275630000000,1,2],[97233275630000000,1,3],[97233275630000000,1,4],[97233275630000000,1,5],[97233275630000000,1,6],[97233275630000000,1,7]]⟩
def wire : List Int := (([8,3,-41733154899956,26,0,0,0,4853791969628,0,0,1,1,1,6586661010009,0,1,0,-1732869040381,2,1,1,4844068642065,0,1,0,9723327563,3,2,1,6576937682446,0,2,2,-3465738080762,1,19446655126,5,2,1,6576937682446,0,1,1,19446655126,7,3,1,6567214354883] ++ ([0,2,5,29169982689,3,29169982689,11,3,1,6567214354883,0,1,3,29169982689,15,4,1,6557491027320,0,2,11,38893310252,7,38893310252,21,3,1,6567214354883,0,1,5,29169982689,23,4,1,6557491027320,0,2,21,38893310252,7,38893310252,31,5,1,6547767699757,0,2] ++ [23,48616637815,15,48616637815,47,5,1,6547767699757,0,1,15,48616637815,63,6,1,6538044372194,0,2,47,58339965378,31,58339965378,127,7,1,5902523283,0,1,63,45724992942377,129,2,1,6580758486726,0,1,1,11805046566,131,3,1,6571035159163,0,2,129,29169982689,3,17707569849])) ++ ([133,3,1,6571035159163,0,2,129,29169982689,5,17707569849,135,4,1,6561311831600,0,3,133,38893310252,131,38893310252,7,23610093132,139,4,1,6561311831600,0,2,131,38893310252,11,23610093132,143,5,1,6551588504037,0,3,139,48616637815,135,48616637815,15,29512616415,149,4,1,6561311831600] ++ ([0,2,133,38893310252,21,23610093132,151,5,1,6551588504037,0,3,149,48616637815,135,48616637815,23,29512616415,159,6,1,6541865176474,0,3,151,58339965378,143,58339965378,31,35415139698,175,6,1,6541865176474,0,2,143,58339965378,47,35415139698,191,7,1,6532141848911,0,3,175,68063292941] ++ [159,68063292941,63,41317662981,255,8,1,0,0,2,191,52257134791288,127,47220186264])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,129,131,133,135,139,143,149,151,159,175,191,255],26,255,-41733154899956,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4853791969628,0,42491218271576,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,129,131,133,135,139,143,149,151,159,175,191,255]⟩] (HAppend.hAppend [⟨1,6586661010009,0,45966679679901,[(0, -1732869040381)],[1,3,5,7,11,15,21,23,31,47,63,127,129,131,133,135,139,143,149,151,159,175,191,255]⟩] [⟨2,4844068642065,0,42481494944013,[(0, 9723327563)],[2,3,7,11,15,23,31,47,63,127,131,135,139,143,151,159,175,191,255]⟩])) (HAppend.hAppend [⟨3,6576937682446,0,45947233024775,[(2, -3465738080762),(1, 19446655126)],[3,7,11,15,23,31,47,63,127,131,135,139,143,151,159,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6576937682446,0,45947233024775,[(1, 19446655126)],[5,7,15,21,23,31,47,63,127,133,135,143,149,151,159,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6567214354883,0,45918063042086,[(5, 29169982689),(3, 29169982689)],[7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,6567214354883,0,45918063042086,[(3, 29169982689)],[11,15,31,47,63,127,139,143,159,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6557491027320,0,45879169731834,[(11, 38893310252),(7, 38893310252)],[15,31,47,63,127,143,159,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,6567214354883,0,45918063042086,[(5, 29169982689)],[21,23,31,63,127,149,151,159,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6557491027320,0,45879169731834,[(21, 38893310252),(7, 38893310252)],[23,31,63,127,151,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6547767699757,0,45830553094019,[(23, 48616637815),(15, 48616637815)],[31,63,127,159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,6547767699757,0,45830553094019,[(15, 48616637815)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,6538044372194,0,45772213128641,[(47, 58339965378),(31, 58339965378)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,5902523283,0,47220186264,[(63, 45724992942377)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,6580758486726,0,52500217980363,[(1, 11805046566)],[129,131,133,135,139,143,149,151,159,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,6571035159163,0,52471047997674,[(129, 29169982689),(3, 17707569849)],[131,135,139,143,151,159,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,6571035159163,0,52471047997674,[(129, 29169982689),(5, 17707569849)],[133,135,143,149,151,159,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,6561311831600,0,52432154687422,[(133, 38893310252),(131, 38893310252),(7, 23610093132)],[135,143,151,159,175,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,6561311831600,0,52432154687422,[(131, 38893310252),(11, 23610093132)],[139,143,159,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,6551588504037,0,52383538049607,[(139, 48616637815),(135, 48616637815),(15, 29512616415)],[143,159,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨20,6561311831600,0,52432154687422,[(133, 38893310252),(21, 23610093132)],[149,151,159,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,6551588504037,0,52383538049607,[(149, 48616637815),(135, 48616637815),(23, 29512616415)],[151,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,6541865176474,0,52325198084229,[(151, 58339965378),(143, 58339965378),(31, 35415139698)],[159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,6541865176474,0,52325198084229,[(143, 58339965378),(47, 35415139698)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,6532141848911,0,52257134791288,[(175, 68063292941),(159, 68063292941),(63, 41317662981)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 52257134791288),(127, 47220186264)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,127,129,131,133,135,139,143,149,151,159,175,191]⟩
def initial : Sparse.Cells := [(25, 93, 696562968257544),(24, 79, -3458046898768384),(23, 23, -1009553356103203),(22, 42, -1838981338701282),(21, 15, -655382560851777),(20, 3, -130169929215330),(19, 18, -790645879670334),(18, 5, -220438887565718),(17, 8, -350608816781048),(16, 2, -86853918626444),(15, 3, -132025380709750),(14, 1, -43454218893771),(13, 14, 25635135906480),(12, 14, -614514765286798),(11, 5, -220134671508163),(10, 9, -395196853293927),(9, 4, -175256648337024),(8, 1, -43417407302522),(7, 5, -220377754697238),(6, 2, -88577406972988),(5, 3, -131994814275510),(4, 1, -43446577285211),(3, 2, -88635746938366),(2, 1, -41723431572393),(1, 1, -43466023940337),(0, 1, -41733154899956)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07296

namespace NOTTKernel.R07296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07296

namespace NOTTKernel.R07296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07296

namespace NOTTKernel.R07296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07296

namespace NOTTKernel.R07296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07296

namespace NOTTKernel.R07296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07296

namespace NOTTKernel.R07296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07296
