import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,5,21],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003457161897,[],[[509694465126200000,0,1,2],[343733041592800000,0,3,4],[84991996507300000,0,5,6],[163356407180000000,1,5],[6004570875610000000,1,6],[4938802710000000,1,0],[4938802710000000,1,1],[4938802710000000,1,2],[4938802710000000,1,3],[4938802710000000,1,4]]⟩
def wire : List Int := (([7,6,-8282324049872,30,0,0,0,619262129634,0,0,1,1,0,618768249363,0,1,0,493880271,2,1,1,618768249363,0,1,0,493880271,3,2,1,618274369092,0,2,2,987760542,1,987760542,5,2,1,618274369092,0,1,1,5097932411804,7,3,1,617780488821] ++ ([0,2,5,1481640813,3,1481640813,9,2,1,618274369092,0,1,1,987760542,11,3,1,617780488821,0,2,9,1481640813,3,1481640813,13,3,1,617780488821,0,2,9,5098426292075,5,1481640813,15,4,1,617286608550,0,3,13,1975521084,11,1975521084,7,1975521084,21,3] ++ [1,617780488821,0,1,5,3438812056741,23,4,1,617286608550,0,2,21,1975521084,7,3439305937012,29,4,1,617286608550,0,2,21,1975521084,13,1975521084,31,5,1,616792728279,0,3,29,2469401355,23,2469401355,15,2469401355,37,3,1,601938728374,0,1,5,49006922154,39,4])) ++ (([1,601444848103,0,2,37,1975521084,7,65342562872,45,4,1,601444848103,0,2,37,1975521084,13,65342562872,47,5,1,600950967832,0,3,45,2469401355,39,2469401355,15,81678203590,53,4,1,601444848103,0,2,37,3439305937012,21,65342562872,55,5,1,600950967832,0,3,53,2469401355] ++ [39,3439799817283,23,81678203590,61,5,1,600950967832,0,3,53,2469401355,45,2469401355,29,81678203590,63,6,1,600457087561,0,4,61,2963281626,55,2963281626,47,2963281626,31,98013844308,85,4,1,17323401260,0,1,21,3251748315317,87,5,1,16829520989,0,2,85,2469401355,23,3852205402878]) ++ ([93,5,1,16829520989,0,2,85,2469401355,29,3852205402878,95,6,1,16335640718,0,3,93,2963281626,87,2963281626,31,4452662490439,117,5,1,987760542,0,2,85,81678203590,53,3002285437805,119,6,1,493880271,0,3,117,2963281626,87,98013844308,55,3602742525366,125,6,1,493880271] ++ [0,3,117,2963281626,93,98013844308,61,3602742525366,127,7,1,0,0,4,125,3457161897,119,3457161897,95,114349485026,63,4203199612927])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,85,87,93,95,117,119,125,127],30,127,-8282324049872,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,619262129634,0,4276938140406,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,85,87,93,95,117,119,125,127]⟩] (HAppend.hAppend [⟨1,618768249363,0,4276444260135,[(0, 493880271)],[1,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,85,87,93,95,117,119,125,127]⟩] [⟨2,618768249363,0,4276444260135,[(0, 493880271)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,618274369092,0,4275456499593,[(2, 987760542),(1, 987760542)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,618274369092,0,3659651531856,[(1, 5097932411804)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63,85,87,93,95,117,119,125,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,617780488821,0,4273974858780,[(5, 1481640813),(3, 1481640813)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,618274369092,0,4291298260040,[(1, 987760542)],[9,11,13,15,29,31,45,47,61,63,93,95,125,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,617780488821,0,4289816619227,[(9, 1481640813),(3, 1481640813)],[11,15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,617780488821,0,3674011651490,[(9, 5098426292075),(5, 1481640813)],[13,15,29,31,45,47,61,63,93,95,125,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,617286608550,0,4287841098143,[(13, 1975521084),(11, 1975521084),(7, 1975521084)],[15,31,47,63,95,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,617780488821,0,3074048444200,[(5, 3438812056741)],[21,23,29,31,53,55,61,63,85,87,93,95,117,119,125,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,617286608550,0,3687877890853,[(21, 1975521084),(7, 3439305937012)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,617286608550,0,3687877890853,[(21, 1975521084),(13, 1975521084)],[29,31,61,63,93,95,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,616792728279,0,4301213457235,[(29, 2469401355),(23, 2469401355),(15, 2469401355)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,601938728374,0,3610644609702,[(5, 49006922154)],[37,39,45,47,53,55,61,63,117,119,125,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,601444848103,0,4208632295908,[(37, 1975521084),(7, 65342562872)],[39,47,55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,601444848103,0,3608669088618,[(37, 1975521084),(13, 65342562872)],[45,47,61,63,125,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,600950967832,0,4206162894553,[(45, 2469401355),(39, 2469401355),(15, 81678203590)],[47,63,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,601444848103,0,3008705881328,[(37, 3439305937012),(21, 65342562872)],[53,55,61,63,117,119,125,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,600950967832,0,3606199687263,[(53, 2469401355),(39, 3439799817283),(23, 81678203590)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,600950967832,0,3606199687263,[(53, 2469401355),(45, 2469401355),(29, 81678203590)],[61,63,125,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,600457087561,0,4203199612927,[(61, 2963281626),(55, 2963281626),(47, 2963281626),(31, 98013844308)],[63,127]⟩]) (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨22,17323401260,0,88098647113,[(21, 3251748315317)],[85,87,93,95,117,119,125,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,16829520989,0,101471006205,[(85, 2469401355),(23, 3852205402878)],[87,95,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,16829520989,0,101471006205,[(85, 2469401355),(29, 3852205402878)],[93,95,125,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨25,16335640718,0,114349485026,[(93, 2963281626),(87, 2963281626),(31, 4452662490439)],[95,127]⟩] (List.replicate 21 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,987760542,0,6420443523,[(85, 81678203590),(53, 3002285437805)],[117,119,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,493880271,0,3457161897,[(117, 2963281626),(87, 98013844308),(55, 3602742525366)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨28,493880271,0,3457161897,[(117, 2963281626),(93, 98013844308),(61, 3602742525366)],[125,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,0,0,0,[(125, 3457161897),(119, 3457161897),(95, 114349485026),(63, 4203199612927)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,85,87,93,95,117,119,125]⟩
def initial : Sparse.Cells := [(29, 105, 118546509811231),(28, 15, 33813225720337),(27, 18, 39366759128996),(26, 3, 10217583656646),(25, 24, 19368458951044),(24, 4, 8961756852478),(23, 5, 9751623604716),(22, 1, 3506662614261),(21, 48, -178613989392867),(20, 8, -14589000213825),(19, 10, -17128832452444),(18, 2, 624671963185),(17, 15, -82302624287507),(16, 3, -9367062422783),(15, 4, -22678025279419),(14, 1, -3134890835643),(13, 15, -66161528397369),(12, 3, -6103991371772),(11, 4, -9166330022412),(10, 1, 254914298944),(9, 8, -50928248023510),(8, 2, -6364832233968),(7, 3, -24838082304738),(6, 1, -8280842409059),(5, 3, -19741137653476),(4, 1, -3183897757797),(3, 2, -16561684818118),(2, 1, -8281830169601),(1, 1, -8281830169601),(0, 1, -8282324049872)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,69,[46,47,52,53,55,62]⟩]
def batchB001 : List Choice := [⟨3,31,[15,16,24]⟩,⟨5,8,[]⟩,⟨7,8,[]⟩,⟨9,11,[]⟩,⟨11,15,[1,10]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨37,4,[]⟩]
def batchB013 : List Choice := [⟨39,2,[]⟩,⟨45,2,[]⟩,⟨47,1,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩,⟨125,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB013))⟩
end NOTTKernel.R03364

namespace NOTTKernel.R03364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03364

namespace NOTTKernel.R03364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03364

namespace NOTTKernel.R03364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03364

namespace NOTTKernel.R03364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03364

namespace NOTTKernel.R03364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03364

namespace NOTTKernel.R03364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03364

namespace NOTTKernel.R03364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB013))
end NOTTKernel.R03364

namespace NOTTKernel.R03364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,5,21],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03364
