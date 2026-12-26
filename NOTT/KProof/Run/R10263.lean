import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,15,207],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10081817456644,[],[[2500000000000000000000,5,7,8],[629286002420000,28,4,7,3],[4370713997580000,28,5,7,3],[12500000000000000000,32,8,200,1849,9245,3],[90908285160000000,1,0],[90908285160000000,1,1],[90908285160000000,1,2],[90908285160000000,1,3],[90908285160000000,1,4],[90908285160000000,1,5],[90908285160000000,1,6],[90908285160000000,1,7],[90908285160000000,1,8]]⟩
def wire : List Int := (([9,7,-16249353991983,27,0,0,0,2581817456644,0,0,1,1,0,2572726628128,0,1,0,9090828516,2,1,0,2572726628128,0,1,0,9090828516,3,2,1,2563635799612,0,2,2,18181657032,1,18181657032,5,2,1,2563635799612,0,1,1,18181657032,7,3,1,2554544971096] ++ ([0,2,5,27272485548,3,27272485548,15,4,1,5045454142580,0,1,7,-9963636685936,23,4,1,1916168140160,0,1,7,2553507323744,31,5,1,4407077311644,0,2,23,-12454545857420,15,3191884154680,47,5,1,665649316484,0,1,15,21899024130480,63,6,1,27272485548,0,2,47,3830260985616] ++ [31,26278828956576,79,5,1,5036363314064,0,1,15,45454142580,95,6,1,4397986483128,0,2,79,3830260985616,31,54544971096,111,6,1,656558487968,0,2,79,26278828956576,47,54544971096,127,7,1,18181657032,0,3,111,4468637816552,95,30658633782672,63,63635799612,143,5,1,5036363314064,0,1])) ++ ([15,45454142580,159,6,1,4397986483128,0,2,143,3830260985616,31,54544971096,175,6,1,656558487968,0,2,143,26278828956576,47,54544971096,191,7,1,18181657032,0,3,175,4468637816552,159,30658633782672,63,63635799612,207,6,1,5027272485548,0,2,143,54544971096,79,54544971096,223,7,1,4388895654612] ++ ([0,3,207,4468637816552,159,63635799612,95,63635799612,239,7,1,647467659452,0,3,207,30658633782672,175,63635799612,111,63635799612,255,8,1,9090828516,0,4,239,5107014647488,223,35038438608768,191,72726628128,127,72726628128,463,7,1,5018181657032,0,1,207,63635799612,479,8,1,4379804826096,0,2] ++ [463,5107014647488,223,72726628128,495,8,1,638376830936,0,2,463,35038438608768,239,72726628128,511,9,1,0,0,3,495,5745391478424,479,39418243434864,255,81817456644])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511],27,511,-16249353991983,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2581817456644,0,16038373285640,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩] (HAppend.hAppend [⟨1,2572726628128,0,16029282457124,[(0, 9090828516)],[1,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩] [⟨2,2572726628128,0,16029282457124,[(0, 9090828516)],[2,3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩])) (HAppend.hAppend [⟨3,2563635799612,0,16011100800092,[(2, 18181657032),(1, 18181657032)],[3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2563635799612,0,16011100800092,[(1, 18181657032)],[5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2554544971096,0,15983828314544,[(5, 27272485548),(3, 27272485548)],[7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,5045454142580,0,25947465000480,[(7, -9963636685936)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1916168140160,0,14042462983540,[(7, 2553507323744)],[23,31,63,95,127,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4407077311644,0,26497008840960,[(23, -12454545857420),(15, 3191884154680)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,665649316484,0,4048440870000,[(15, 21899024130480)],[47,63,111,127,175,191,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,27272485548,0,218179884384,[(47, 3830260985616),(31, 26278828956576)],[63,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,5036363314064,0,30902010857900,[(15, 45454142580)],[79,95,111,127,207,223,239,255,463,479,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4397986483128,0,30813177867444,[(79, 3830260985616),(31, 54544971096)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,656558487968,0,4623181901324,[(79, 26278828956576),(47, 54544971096)],[111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,18181657032,0,154544084772,[(111, 4468637816552),(95, 30658633782672),(63, 63635799612)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,5036363314064,0,30902010857900,[(15, 45454142580)],[143,159,175,191,207,223,239,255,463,479,495,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,4397986483128,0,30813177867444,[(143, 3830260985616),(31, 54544971096)],[159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,656558487968,0,4623181901324,[(143, 26278828956576),(47, 54544971096)],[175,191,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,18181657032,0,154544084772,[(175, 4468637816552),(159, 30658633782672),(63, 63635799612)],[191,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,5027272485548,0,35847465886804,[(143, 54544971096),(79, 54544971096)],[207,223,239,255,463,479,495,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4388895654612,0,35120256065412,[(207, 4468637816552),(159, 63635799612),(95, 63635799612)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,647467659452,0,5188832104132,[(207, 30658633782672),(175, 63635799612),(111, 63635799612)],[239,255,495,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,9090828516,0,81817456644,[(239, 5107014647488),(223, 35038438608768),(191, 72726628128),(127, 72726628128)],[255,511]⟩] (List.replicate 207 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,5018181657032,0,40783830087192,[(207, 63635799612)],[463,479,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,4379804826096,0,39418243434864,[(463, 5107014647488),(223, 72726628128)],[479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,638376830936,0,5745391478424,[(463, 35038438608768),(239, 72726628128)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(495, 5745391478424),(479, 39418243434864),(255, 81817456644)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495]⟩
def initial : Sparse.Cells := [(26, 144, 1266141569734848),(25, 24, 59701363652712),(24, 30, -679391044526610),(23, 6, -155968864761210),(22, 90, 558030980982690),(21, 18, 4130517455010),(20, 24, -555809706725400),(19, 6, -156350679558882),(18, 24, 86685250918860),(17, 6, -12117117638742),(16, 9, -213708149229423),(15, 3, -78338974692729),(14, 24, 86685250918860),(13, 6, -12117117638742),(12, 9, -213708149229423),(11, 3, -78338974692729),(10, 9, 9198264647157),(9, 3, -12778264729029),(8, 6, -147187227320118),(7, 3, -40923905091429),(6, 3, -78475337120469),(5, 3, -48584427062661),(4, 1, -16222081506435),(3, 2, -32444163012870),(2, 1, -16240263163467),(1, 1, -16240263163467),(0, 1, -16249353991983)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨463,0,[]⟩,⟨479,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10263

namespace NOTTKernel.R10263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10263

namespace NOTTKernel.R10263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10263

namespace NOTTKernel.R10263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10263

namespace NOTTKernel.R10263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10263

namespace NOTTKernel.R10263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10263

namespace NOTTKernel.R10263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,15,207],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10263
