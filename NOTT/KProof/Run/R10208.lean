import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,5,69],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10095145068920,[],[[40000640010240000,7,5,6],[25118931336150000000,1,7],[2500000000000000000000,5,6,7],[999935998976000,28,4,6,3],[118931336150000000,1,0],[118931336150000000,1,1],[118931336150000000,1,2],[118931336150000000,1,3],[118931336150000000,1,4],[118931336150000000,1,5],[118931336150000000,1,6]]⟩
def wire : List Int := (([8,7,-20427202796410,25,0,0,0,2595145068919,0,0,1,1,0,2583251935304,0,1,0,11893133615,2,1,0,2583251935304,0,1,0,11893133615,3,2,1,2571358801689,0,2,2,23786267230,1,23786267230,5,2,1,6065574709144,0,1,1,-6964645547680,7,3,1,6053681575529] ++ ([0,2,5,35679400845,3,-10446968321520,15,4,1,6041788441914,0,1,7,47572534460,23,4,1,5041852442938,0,1,7,4047316530364,31,5,1,5029959309323,0,2,23,59465668075,15,5059145662955,47,5,1,1035615399821,0,1,15,25030865210465,63,6,1,23786267230,0,2,47,6070974795546] ++ [31,30037038252558,69,3,1,6053681575529,0,1,5,35679400845,71,4,1,6041788441914,0,2,69,47572534460,7,47572534460,79,5,1,6029895308299,0,2,71,59465668075,15,59465668075,87,5,1,5029959309323,0,2,71,5059145662955,23,59465668075,95,6,1,5018066175708,0,3,87,71358801690])) ++ ([79,6070974795546,31,71358801690,111,6,1,1023722266206,0,2,79,30037038252558,47,71358801690,127,7,1,11893133615,0,3,111,7082803928137,95,35043211294651,63,83251935305,197,4,1,6041788441914,0,1,69,47572534460,199,5,1,6029895308299,0,2,197,59465668075,71,59465668075,207,6,1,6018002174684] ++ ([0,2,199,71358801690,79,71358801690,215,6,1,5018066175708,0,2,199,6070974795546,87,71358801690,223,7,1,5006173042093,0,3,215,83251935305,207,7082803928137,95,83251935305,239,7,1,1011829132591,0,2,207,35043211294651,111,83251935305,255,8,1,0,0,3,239,8094633060728,223,40049384336744] ++ [127,95145068920])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,197,199,207,215,223,239,255],25,255,-20427202796410,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2595145068919,0,20916520624021,[],[0,1,2,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,197,199,207,215,223,239,255]⟩] [⟨1,2583251935304,0,20904627490406,[(0, 11893133615)],[1,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,197,199,207,215,223,239,255]⟩]) (HAppend.hAppend [⟨2,2583251935304,0,20904627490406,[(0, 11893133615)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend [⟨3,2571358801689,0,20880841223176,[(2, 23786267230),(1, 23786267230)],[3,7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6065574709144,0,31363488945541,[(1, -6964645547680)],[5,7,15,23,31,47,63,69,71,79,87,95,111,127,197,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6053681575529,0,31327809544696,[(5, 35679400845),(3, -10446968321520)],[7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,6041788441914,0,31280237010236,[(7, 47572534460)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5041852442938,0,30274900924858,[(7, 4047316530364)],[23,31,63,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5029959309323,0,30215435256783,[(23, 59465668075),(15, 5059145662955)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1035615399821,0,6249371799771,[(15, 25030865210465)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,23786267230,0,178397004225,[(47, 6070974795546),(31, 30037038252558)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,6053681575529,0,37322025452150,[(5, 35679400845)],[69,71,79,87,95,111,127,197,199,207,215,223,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,6041788441914,0,37274452917690,[(69, 47572534460),(7, 47572534460)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6029895308299,0,37214987249615,[(71, 59465668075),(15, 59465668075)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,5029959309323,0,35209715165261,[(71, 5059145662955),(23, 59465668075)],[87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5018066175708,0,35138356363571,[(87, 71358801690),(79, 6070974795546),(31, 71358801690)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,1023722266206,0,7177948997057,[(79, 30037038252558),(47, 71358801690)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,11893133615,0,95145068920,[(111, 7082803928137),(95, 35043211294651),(63, 83251935305)],[127,255]⟩] (HAppend.hAppend (List.replicate 69 (default : Site)) [⟨18,6041788441914,0,43268668825144,[(69, 47572534460)],[197,199,207,215,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,6029895308299,0,43209203157069,[(197, 59465668075),(71, 59465668075)],[199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,6018002174684,0,43137844355379,[(199, 71358801690),(79, 71358801690)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5018066175708,0,40132636272049,[(199, 6070974795546),(87, 71358801690)],[215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,5006173042093,0,40049384336744,[(215, 83251935305),(207, 7082803928137),(95, 83251935305)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,1011829132591,0,8094633060728,[(207, 35043211294651),(111, 83251935305)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 8094633060728),(223, 40049384336744),(127, 95145068920)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,197,199,207,215,223,239]⟩
def initial : Sparse.Cells := [(24, 105, 1296381971956662),(23, 22, 66445085063738),(22, 44, -1028512572316248),(21, 12, -284959809173078),(20, 12, -346955841109590),(19, 5, -143174619850385),(18, 1, -27296703275170),(17, 39, 314483963368540),(16, 10, -7950128715534),(15, 20, -484254631100984),(14, 7, -172639574912253),(13, 7, -204637526879485),(12, 4, -116175244915590),(11, 1, -27344275809630),(10, 9, 34247190592923),(9, 3, -13785946009025),(8, 6, -150402017300038),(7, 3, -76879309652708),(6, 3, -88878541640420),(5, 3, -89021259243800),(4, 1, -27379955210475),(3, 2, -40783046791130),(2, 1, -20415309662795),(1, 1, -20415309662795),(0, 1, -20427202796410)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨197,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10208

namespace NOTTKernel.R10208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10208

namespace NOTTKernel.R10208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10208

namespace NOTTKernel.R10208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10208

namespace NOTTKernel.R10208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10208

namespace NOTTKernel.R10208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10208

namespace NOTTKernel.R10208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,5,69],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10208
