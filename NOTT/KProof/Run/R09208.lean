import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,47,75],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007087190364,[],[[6579459018830000,7,0,1],[176827688807400000,4,4,5],[37485926981940000,7,5,6],[3829590682800000,4,7,8],[1360665815064000000000,5,6,8],[4852445579914000000,32,8,500,5119,10238,5],[7874655960000000,1,0],[7874655960000000,1,1],[7874655960000000,1,2],[7874655960000000,1,3],[7874655960000000,1,4],[7874655960000000,1,5],[7874655960000000,1,6],[7874655960000000,1,7],[7874655960000000,1,8]]⟩
def wire : List Int := (([9,7,-22714128969749,29,0,0,0,2596842434229,0,0,1,1,0,1774576612837,0,1,0,822265821392,2,1,0,3254000870516,0,1,0,-657158436287,3,2,1,2431735049124,0,2,2,1644531642784,1,-1314316872574,5,2,1,1902519704693,0,1,1,-255886183712,7,3,1,2559678140980] ++ ([0,2,5,-1971475308861,3,-383829275568,11,3,1,4723326113729,0,1,3,-6874773193815,15,4,1,4979999763037,0,2,11,-1026694597232,7,-9681286488228,21,3,1,4724793572,0,1,5,5693384733363,23,4,1,661883229859,0,2,21,-2628633745148,7,7591179644484,31,5,1,3082204851916,0,2] ++ [23,-12101608110285,15,9488974555605,47,5,1,1941241156752,0,1,15,15193793031425,63,6,1,43446245631,0,2,47,11386769466726,31,18232551637710,75,4,1,5752587658217,0,1,11,-4117046177952,79,5,1,6009261307525,0,2,75,-1283368246540,15,-5146307722440,95,6,1,4111466396404,0,2,79,11386769466726])) ++ ([31,-6175569266928,111,6,1,2970502701240,0,2,79,18232551637710,47,-6175569266928,127,7,1,1072707790119,0,3,111,13284564377847,95,21271310243995,63,-7204830811416,175,6,1,1899369842311,0,1,47,251227886646,191,7,1,1574931190,0,2,175,13284564377847,63,293099201087,239,7,1,2928631386799,0,2] ++ ([175,-7204830811416,111,293099201087,255,8,1,1030836475678,0,3,239,15182359288968,191,-8234092355904,127,334970515528,331,5,1,4721751182539,0,1,75,5154182378390,335,6,1,4978424831847,0,2,331,-1540041895848,79,6185018854068,351,7,1,3080629920726,0,2,335,13284564377847,95,7215855329746,367,7,1,1939666225562] ++ [0,2,335,21271310243995,111,7215855329746,383,8,1,41871314441,0,3,367,15182359288968,351,24310068850280,127,8246691805424,495,8,1,1897794911121,0,2,367,334970515528,239,8246691805424,511,9,1,0,0,3,495,17080154200089,383,376841829969,255,9277528281102])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,175,191,239,255,331,335,351,367,383,495,511],29,511,-22714128969749,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2596842434229,0,11098609279605,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,175,191,239,255,331,335,351,367,383,495,511]⟩] (HAppend.hAppend [⟨1,1774576612837,0,10276343458213,[(0, 822265821392)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,175,191,239,255,331,335,351,367,383,495,511]⟩] [⟨2,3254000870516,0,16319360665410,[(0, -657158436287)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,175,191,239,255,331,335,351,367,383,495,511]⟩])) (HAppend.hAppend [⟨3,2431735049124,0,14674829022626,[(2, 1644531642784),(1, -1314316872574)],[3,7,11,15,23,31,47,63,75,79,95,111,127,175,191,239,255,331,335,351,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1902519704693,0,10532229641925,[(1, -255886183712)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2559678140980,0,15058658298194,[(5, -1971475308861),(3, -383829275568)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4723326113729,0,26890403027204,[(3, -6874773193815)],[11,15,31,47,63,75,79,95,111,127,175,191,239,255,331,335,351,367,383,495,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4979999763037,0,27917097624436,[(11, -1026694597232),(7, -9681286488228)],[15,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4724793572,0,4838844908562,[(5, 5693384733363)],[21,23,31,63,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,661883229859,0,7467478653710,[(21, -2628633745148),(7, 7591179644484)],[23,31,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3082204851916,0,19569086763995,[(23, -12101608110285),(15, 9488974555605)],[31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1941241156752,0,12723304593011,[(15, 15193793031425)],[47,63,111,127,175,191,239,255,367,383,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,43446245631,0,1336535126285,[(47, 11386769466726),(31, 18232551637710)],[63,127,191,255,383,511]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,5752587658217,0,38857281404410,[(11, -4117046177952)],[75,79,95,111,127,239,255,331,335,351,367,383,495,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,6009261307525,0,40140649650950,[(75, -1283368246540),(15, -5146307722440)],[79,95,111,127,239,255,335,351,367,383,495,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4111466396404,0,29894843879388,[(79, 11386769466726),(31, -6175569266928)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,2970502701240,0,21908098013240,[(79, 18232551637710),(47, -6175569266928)],[111,127,239,255,367,383,495,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,1072707790119,0,8623533635393,[(111, 13284564377847),(95, 21271310243995),(63, -7204830811416)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1899369842311,0,14328000303045,[(47, 251227886646)],[175,191,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1574931190,0,1043435925198,[(175, 13284564377847),(63, 293099201087)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨20,2928631386799,0,24459887570070,[(175, -7204830811416),(111, 293099201087)],[239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,1030836475678,0,9277528281102,[(239, 15182359288968),(191, -8234092355904),(127, 334970515528)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 75 (default : Site)) (HAppend.hAppend [⟨22,4721751182539,0,35290469467084,[(75, 5154182378390)],[331,335,351,367,383,495,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,4978424831847,0,36830511362932,[(331, -1540041895848),(79, 6185018854068)],[335,351,367,383,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,3080629920726,0,24686910680249,[(335, 13284564377847),(95, 7215855329746)],[351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1939666225562,0,15559201118937,[(335, 21271310243995),(111, 7215855329746)],[367,383,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,41871314441,0,376841829969,[(367, 15182359288968),(351, 24310068850280),(127, 8246691805424)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨27,1897794911121,0,17080154200089,[(367, 334970515528),(239, 8246691805424)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(495, 17080154200089),(383, 376841829969),(255, 9277528281102)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,175,191,239,255,331,335,351,367,383,495]⟩
def initial : Sparse.Cells := [(28, 204, 385183208506861),(27, 38, -444218710135976),(26, 88, 155022978791263),(25, 21, -234870473832419),(24, 25, -493570320780258),(23, 9, -271207561024364),(22, 2, -56608209770937),(21, 78, -731476206715036),(20, 17, -356576377821853),(19, 19, -101142394946443),(18, 5, -82374445216855),(17, 42, -389478548749196),(16, 12, -241694968960962),(15, 16, -457377524432453),(14, 7, -254814399440207),(13, 2, -66916574527717),(12, 14, -89294160434041),(11, 5, -83630584650085),(10, 9, -226690387856976),(9, 4, -66129278386651),(8, 1, -16454364598706),(7, 5, -159599549807210),(6, 2, -58682482171813),(5, 3, -69819818976249),(4, 1, -22147749332069),(3, 2, -44932935784183),(2, 1, -23371287406036),(1, 1, -21891863148357),(0, 1, -22714128969749)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,26,[]⟩]
def batchB001 : List Choice := [⟨5,75,[]⟩]
def batchB002 : List Choice := [⟨7,25,[]⟩,⟨11,12,[]⟩,⟨15,11,[]⟩]
def batchB005 : List Choice := [⟨21,63,[41,42,52,58,59]⟩]
def batchB006 : List Choice := [⟨23,36,[21,22,33]⟩,⟨31,8,[]⟩,⟨47,10,[]⟩,⟨63,21,[1,2,3,13,18]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,2,[]⟩,⟨191,2,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨331,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩]
def batchB023 : List Choice := [⟨383,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB005 (HAppend.hAppend batchB006 batchB023)))⟩
end NOTTKernel.R09208

namespace NOTTKernel.R09208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09208

namespace NOTTKernel.R09208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09208

namespace NOTTKernel.R09208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09208

namespace NOTTKernel.R09208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09208

namespace NOTTKernel.R09208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09208

namespace NOTTKernel.R09208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09208

namespace NOTTKernel.R09208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09208

namespace NOTTKernel.R09208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09208

namespace NOTTKernel.R09208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB023 : batchB023.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09208

namespace NOTTKernel.R09208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB005 (Sparse.both passB006 passB023)))
end NOTTKernel.R09208

namespace NOTTKernel.R09208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,47,75],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09208
