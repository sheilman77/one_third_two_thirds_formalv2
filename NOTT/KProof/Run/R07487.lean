import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,7,3,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004225283490,[],[[276102012711000000,0,1,2],[448841197519800000,0,3,4],[28500123386400000,0,4,5],[3927405974200000,0,5,6],[29547159034300000,2,1,2],[6744964690700000,7,4,5],[5699097736450000,7,5,6],[59094318068600000,6,6],[6036119270000000,1,0],[6036119270000000,1,1],[6036119270000000,1,2],[6036119270000000,1,3],[6036119270000000,1,4],[6036119270000000,1,5],[6036119270000000,1,6]]⟩
def wire : List Int := (([7,3,-7012917025349,28,0,0,0,595168464172,0,0,1,1,1,791173642289,0,1,0,-196005178117,2,1,1,3621671559,0,1,0,591546792613,3,2,1,367272947064,0,2,2,-727302551010,1,847801390450,5,2,1,1381513211048,0,1,1,1580340989592,7,3,1,957612515823] ++ ([0,2,5,1271702085675,3,-1771018706277,13,3,1,1380909599121,0,1,5,1810835781,15,4,1,957008903896,0,2,13,1695602780900,7,2414447708,23,4,1,114866337439,0,1,7,7859396688734,31,5,1,114262725512,0,2,23,3018059635,15,4213730891920,35,3,1,329604956323,0,1] ++ [3,398005206087,39,4,1,919944525082,0,2,35,-2361358275036,7,435673196828,47,5,1,919340913155,0,2,39,3018059635,15,473341187569,55,5,1,77198346698,0,2,39,8702142867118,23,188339953705,63,6,1,76594734771,0,3,55,3621671562,47,5056477070304,31,226007944446,65,2,1,714578907518])) ++ ([0,1,1,192463529284,67,3,1,290678212293,0,2,65,1271702085675,3,269058264055,69,3,1,1304918476277,0,2,65,990001420833,5,269058264055,71,4,1,881017781052,0,3,69,1695602780900,67,-2361358275036,7,345652998826,77,4,1,1304314864350,0,2,69,2414447708,13,345652998826,79,5] ++ ([1,880414169125,0,3,77,2119503476125,71,3018059635,15,422247733597,87,5,1,38271602668,0,2,71,8702142867118,23,422247733597,95,6,1,37667990741,0,3,87,3621671562,79,5056477070304,31,498842468368,99,4,1,253010221552,0,2,67,435673196828,35,306378939084,103,5,1,843349790311,0,3] ++ [99,-2951697843795,71,473341187569,39,382973673855,111,6,1,842746178384,0,3,103,3621671562,79,511009178310,47,459568408626,119,6,1,603611927,0,3,103,9544889045502,87,226007944446,55,459568408626,127,7,1,0,0,4,119,4225283489,111,5899223248688,95,263675935187,63,536163143397])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,65,67,69,71,77,79,87,95,99,103,111,119,127],28,127,-7012917025349,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,595168464172,0,3071541962797,[],[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,65,67,69,71,77,79,87,95,99,103,111,119,127]⟩] (HAppend.hAppend [⟨1,791173642289,0,4055099111644,[(0, -196005178117)],[1,3,5,7,13,15,23,31,35,39,47,55,63,65,67,69,71,77,79,87,95,99,103,111,119,127]⟩] [⟨2,3621671559,0,2479995170184,[(0, 591546792613)],[2,3,7,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,367272947064,0,3207297721194,[(2, -727302551010),(1, 847801390450)],[3,7,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1381513211048,0,6250018513146,[(1, 1580340989592)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,957612515823,0,4978316427471,[(5, 1271702085675),(3, -1771018706277)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1380909599121,0,6671504760663,[(5, 1810835781)],[13,15,31,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,957008903896,0,4975901979763,[(13, 1695602780900),(7, 2414447708)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,114866337439,0,652133645820,[(7, 7859396688734)],[23,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,114262725512,0,762171087843,[(23, 3018059635),(15, 4213730891920)],[31,63,95,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,329604956323,0,3234299998300,[(3, 398005206087)],[35,39,47,55,63,99,103,111,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,919944525082,0,5595658273336,[(35, -2361358275036),(7, 435673196828)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,919340913155,0,5592640213701,[(39, 3018059635),(15, 473341187569)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,77198346698,0,463793692115,[(39, 8702142867118),(23, 188339953705)],[55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,76594734771,0,536163143397,[(55, 3621671562),(47, 5056477070304),(31, 226007944446)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,714578907518,0,4233514875765,[(1, 192463529284)],[65,67,69,71,77,79,87,95,99,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨16,290678212293,0,2961812790090,[(65, 1271702085675),(3, 269058264055)],[67,71,79,87,95,99,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,1304918476277,0,7018773846026,[(65, 990001420833),(5, 269058264055)],[69,71,77,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,881017781052,0,5323171065126,[(69, 1695602780900),(67, -2361358275036),(7, 345652998826)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,1304314864350,0,7439656481616,[(69, 2414447708),(13, 345652998826)],[77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,880414169125,0,5320153005491,[(77, 2119503476125),(71, 3018059635),(15, 422247733597)],[79,95,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,38271602668,0,230233227935,[(71, 8702142867118),(23, 422247733597)],[87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,37667990741,0,263675935187,[(87, 3621671562),(79, 5056477070304),(31, 498842468368)],[95,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,253010221552,0,2951147076455,[(67, 435673196828),(35, 306378939084)],[99,103,111,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,843349790311,0,5902844920250,[(99, -2951697843795),(71, 473341187569),(39, 382973673855)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,842746178384,0,5899223248688,[(103, 3621671562),(79, 511009178310),(47, 459568408626)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,603611927,0,4225283489,[(103, 9544889045502),(87, 226007944446),(55, 459568408626)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(119, 4225283489),(111, 5899223248688),(95, 263675935187),(63, 536163143397)],[127]⟩]))))))).toArray,[1,2,3,5,7,13,15,23,31,35,39,47,55,63,65,67,69,71,77,79,87,95,99,103,111,119]⟩
def initial : Sparse.Cells := [(27, 136, 69766153555264),(26, 37, 75291437853795),(25, 42, -267458772956462),(24, 18, -130272555268606),(23, 5, -29510439373095),(22, 33, 3875755302324),(21, 11, 18886331801750),(20, 15, -88090291503432),(19, 3, -16662268687019),(18, 8, -54167034264672),(17, 2, -11385980203168),(16, 3, -18716433657159),(15, 1, -7016458674182),(14, 24, -11435199881081),(13, 8, 8707023843701),(12, 9, -60962369624824),(11, 5, -37538190281691),(10, 2, -12713783184588),(9, 7, -6299176716312),(8, 3, 2169479928687),(7, 4, -25332634391584),(6, 1, -5626770378093),(5, 3, -21408710137515),(4, 1, -5628581213874),(3, 2, -13509793596762),(2, 1, -6421370232736),(1, 1, -7208922203466),(0, 1, -7012917025349)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,38,[]⟩]
def batchB001 : List Choice := [⟨2,69,[]⟩]
def batchB002 : List Choice := [⟨3,32,[]⟩,⟨5,3,[]⟩,⟨7,7,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨35,8,[]⟩,⟨39,3,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨65,11,[]⟩,⟨67,7,[]⟩,⟨69,0,[]⟩,⟨71,2,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩]
def batchB021 : List Choice := [⟨95,0,[]⟩,⟨99,3,[]⟩,⟨103,1,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB021))⟩
end NOTTKernel.R07487

namespace NOTTKernel.R07487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07487

namespace NOTTKernel.R07487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07487

namespace NOTTKernel.R07487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07487

namespace NOTTKernel.R07487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07487

namespace NOTTKernel.R07487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07487

namespace NOTTKernel.R07487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07487

namespace NOTTKernel.R07487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB021 : batchB021.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07487

namespace NOTTKernel.R07487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB021))
end NOTTKernel.R07487

namespace NOTTKernel.R07487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,7,3,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07487
