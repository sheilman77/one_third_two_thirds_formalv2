import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,23,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004163061241,[],[[611136241739500000,0,3,4],[78460965439600000,0,5,6],[117366003972100000,0,6,7],[9886247574250000,7,6,7],[94174313106400000,6,7],[5203826550000000,1,0],[5203826550000000,1,1],[5203826550000000,1,2],[5203826550000000,1,3],[5203826550000000,1,4],[5203826550000000,1,5],[5203826550000000,1,6],[5203826550000000,1,7]]⟩
def wire : List Int := (([8,3,-11316595443748,32,0,0,0,945906192302,0,0,1,1,1,1278690604294,0,1,0,-332784411992,2,1,1,945385809647,0,1,0,520382655,3,2,1,1278170221639,0,2,2,-665568823984,1,1040765310,5,2,1,1278170221639,0,1,1,1040765310,7,3,1,1277649838984] ++ ([0,2,5,1561147965,3,1561147965,11,3,1,1277649838984,0,1,3,1561147965,15,4,1,1277129456329,0,2,11,2081530620,7,2081530620,21,3,1,1277649838984,0,1,5,6112923565360,23,4,1,1277129456329,0,2,21,2081530620,7,6113443948015,31,5,1,1276609073674,0,2] ++ [23,2601913275,15,2601913275,43,4,1,1277129456329,0,1,11,2081530620,47,5,1,1276609073674,0,2,43,2601913275,15,2601913275,63,6,1,1276088691019,0,2,47,3122295930,31,3122295930,87,5,1,42261632792,0,1,23,6958948772081,95,6,1,41741250137,0,2,87,3122295930])) ++ (([31,8193816595618,127,7,1,41220867482,0,2,95,3642678585,63,8644074764759,129,2,1,1237469736812,0,1,1,1256101774685,131,3,1,1236949354157,0,2,129,1561147965,3,1297322642167,133,3,1,1236949354157,0,2,129,1561147965,5,1297322642167,135,4,1,1236428971502,0,3,133,2081530620] ++ [131,2081530620,7,1338543509649,139,4,1,1236428971502,0,2,131,2081530620,11,1338543509649,143,5,1,1235908588847,0,3,139,2601913275,135,2601913275,15,1379764377131,149,4,1,1236428971502,0,2,133,6113443948015,21,1338543509649,151,5,1,1235908588847,0,3,149,2601913275,135,6113964330670,23,1379764377131]) ++ ([159,6,1,1235388206192,0,3,151,3122295930,143,3122295930,31,1420985244613,171,5,1,1235908588847,0,2,139,2601913275,43,1379764377131,175,6,1,1235388206192,0,3,171,3122295930,143,3122295930,47,1420985244613,191,7,1,1234867823537,0,3,175,3642678585,159,3642678585,63,1462206112095,215,6] ++ [1,1040765310,0,2,151,8193816595618,87,247325204892,223,7,1,520382655,0,3,215,3642678585,159,9428684419155,95,288546072374,255,8,1,0,0,3,223,4163061240,191,9878942588296,127,329766939856])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,129,131,133,135,139,143,149,151,159,171,175,191,215,223,255],32,255,-11316595443748,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,945906192302,0,7827721879763,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,129,131,133,135,139,143,149,151,159,171,175,191,215,223,255]⟩] (HAppend.hAppend [⟨1,1278690604294,0,8493811086402,[(0, -332784411992)],[1,3,5,7,11,15,21,23,31,43,47,63,87,95,127,129,131,133,135,139,143,149,151,159,171,175,191,215,223,255]⟩] [⟨2,945385809647,0,7827201497108,[(0, 520382655)],[2,3,7,11,15,23,31,43,47,63,87,95,127,131,135,139,143,151,159,171,175,191,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1278170221639,0,8492770321092,[(2, -665568823984),(1, 1040765310)],[3,7,11,15,23,31,43,47,63,87,95,127,131,135,139,143,151,159,171,175,191,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1278170221639,0,8492770321092,[(1, 1040765310)],[5,7,15,21,23,31,47,63,87,95,127,133,135,143,149,151,159,175,191,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,1277649838984,0,8491209173127,[(5, 1561147965),(3, 1561147965)],[7,15,23,31,47,63,87,95,127,135,143,151,159,175,191,215,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,1277649838984,0,8491209173127,[(3, 1561147965)],[11,15,31,43,47,63,95,127,139,143,159,171,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1277129456329,0,8489127642507,[(11, 2081530620),(7, 2081530620)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,1277649838984,0,7216161247418,[(5, 6112923565360)],[21,23,31,63,87,95,127,149,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1277129456329,0,7214079716798,[(21, 2081530620),(7, 6113443948015)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1276609073674,0,8486525729232,[(23, 2601913275),(15, 2601913275)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,1277129456329,0,8979565913820,[(11, 2081530620)],[43,47,63,127,171,175,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1276609073674,0,8976964000545,[(43, 2601913275),(15, 2601913275)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1276088691019,0,8973841704615,[(47, 3122295930),(31, 3122295930)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨14,42261632792,0,255130944717,[(23, 6958948772081)],[87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,41741250137,0,292709133614,[(87, 3122295930),(31, 8193816595618)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,41220867482,0,329766939856,[(95, 3642678585),(63, 8644074764759)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,1237469736812,0,9442214368185,[(1, 1256101774685)],[129,131,133,135,139,143,149,151,159,171,175,191,215,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,1236949354157,0,9440653220220,[(129, 1561147965),(3, 1297322642167)],[131,135,139,143,151,159,171,175,191,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,1236949354157,0,9440653220220,[(129, 1561147965),(5, 1297322642167)],[133,135,143,149,151,159,175,191,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1236428971502,0,9438571689600,[(133, 2081530620),(131, 2081530620),(7, 1338543509649)],[135,143,151,159,175,191,215,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨21,1236428971502,0,9438571689600,[(131, 2081530620),(11, 1338543509649)],[139,143,159,171,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,1235908588847,0,9435969776325,[(139, 2601913275),(135, 2601913275),(15, 1379764377131)],[143,159,175,191,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨23,1236428971502,0,8204224248718,[(133, 6113443948015),(21, 1338543509649)],[149,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,1235908588847,0,8201622335443,[(149, 2601913275),(135, 6113964330670),(23, 1379764377131)],[151,159,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1235388206192,0,9432847480395,[(151, 3122295930),(143, 3122295930),(31, 1420985244613)],[159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨26,1235908588847,0,9885707562811,[(139, 2601913275),(43, 1379764377131)],[171,175,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,1235388206192,0,9882585266881,[(171, 3122295930),(143, 3122295930),(47, 1420985244613)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,1234867823537,0,9878942588296,[(175, 3642678585),(159, 3642678585),(63, 1462206112095)],[191,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨29,1040765310,0,7805739825,[(151, 8193816595618),(87, 247325204892)],[215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,520382655,0,4163061240,[(215, 3642678585),(159, 9428684419155),(95, 288546072374)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(223, 4163061240),(191, 9878942588296),(127, 329766939856)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,129,131,133,135,139,143,149,151,159,171,175,191,215,223]⟩
def initial : Sparse.Cells := [(31, 193, 219829847161872),(30, 74, 142380270253818),(29, 19, 65107535244622),(28, 90, -793893858202045),(27, 32, -333435781782354),(26, 7, -73220742990382),(25, 42, -320344998087959),(24, 15, -64158168825093),(23, 3, -12712717500744),(22, 18, -187745417028582),(21, 5, -52370583692682),(20, 8, -83417388445611),(19, 2, -20742733381353),(18, 3, -31427054624263),(17, 1, -10393278081055),(16, 29, -27632705624125),(15, 13, -2207322341332),(14, 4, 5369154315877),(13, 16, -163777934340542),(12, 7, -82494575873931),(11, 2, -23622697618337),(10, 9, -81333315201491),(9, 4, -22466640772447),(8, 1, -5535415525070),(7, 5, -58890091648519),(6, 2, -23626860679577),(5, 3, -35273638622042),(4, 1, -11648339090430),(3, 2, -23629982975507),(2, 1, -11316075061093),(1, 1, -11649379855740),(0, 1, -11316595443748)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,8,[]⟩,⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨11,47,[7,8,9,10,12,13,14,16,17,18,19,21,22,23,24,25,26,28,29,30,31,32,33,34,35,37,38,39,40,41,42,43,44,45,46]⟩]
def batchB006 : List Choice := [⟨15,20,[5,7,8,9,10,11,13,14,15,16,17,18,19]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,17,[4,5,6,7,8,9,10,11,12,13,14,15,16]⟩,⟨47,15,[3,4,5,6,7,8,9,10,11,12,13,14]⟩,⟨63,10,[2,3,4,5,6,7,8,9]⟩,⟨87,6,[3,4,5]⟩,⟨95,10,[2,3,4,5,6,7,8,9]⟩]
def batchB015 : List Choice := [⟨127,15,[1,2,3,4,5,6,7,8,9,10,11,12,13,14]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB006 batchB015))⟩
end NOTTKernel.R07030

namespace NOTTKernel.R07030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07030

namespace NOTTKernel.R07030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07030

namespace NOTTKernel.R07030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07030

namespace NOTTKernel.R07030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07030

namespace NOTTKernel.R07030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07030

namespace NOTTKernel.R07030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07030

namespace NOTTKernel.R07030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB006 passB015))
end NOTTKernel.R07030

namespace NOTTKernel.R07030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,23,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07030
