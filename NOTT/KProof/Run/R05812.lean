import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,9,137],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028024859394,[],[[223009896729300000,4,6,7],[587189452073000000000,5,3,7],[39106911061670000000,1,8],[1010466630051000000000,5,7,8],[2264667717682000,12,5,7],[31138732660000000,1,0],[31138732660000000,1,1],[31138732660000000,1,2],[31138732660000000,1,3],[31138732660000000,1,4],[31138732660000000,1,5],[31138732660000000,1,6],[31138732660000000,1,7]]⟩
def wire : List Int := ((([9,6,-36703087192700,38,0,0,0,3935602092293,0,0,1,1,0,4519677671100,0,1,0,-584075578807,2,1,1,3932488219027,0,1,0,3113873266,3,2,1,4516563797834,0,2,2,-1168151157614,1,6227746532,5,2,1,4516563797834,0,1,1,6227746532,7,3,1,4513449924568] ++ [0,2,5,9341619798,3,9341619798,9,2,1,4515002728558,0,1,1,9349885084,11,3,1,4511888855292,0,2,9,9341619798,3,14024827626,13,3,1,4511888855292,0,2,9,9341619798,5,14024827626,15,4,1,4508774982026,0,3,13,12455493064,11,12455493064,7,18699770168,23,4]) ++ ([1,4672687256121,0,1,7,-636949326212,31,5,1,4668012313579,0,2,23,23374712710,15,-796186657765,39,4,1,2245668333620,0,1,7,9071126363792,47,5,1,2240993391078,0,2,39,23374712710,15,11338907954740,55,5,1,2404905665173,0,2,39,-796186657765,23,11338907954740,63,6,1,2400230722631] ++ [0,3,55,28049655252,47,-955423989318,31,13606689545688,87,5,1,2277123210744,0,1,23,11977820226885,95,6,1,2272448268202,0,2,87,28049655252,31,14373384272262,119,6,1,9341619796,0,2,87,13606689545688,55,14373384272262,127,7,1,4666677254,0,3,119,32724597794,95,15874471136636,63,16768948317639])) ++ (([137,3,1,7410560527420,0,1,9,-8686673396586,139,4,1,7407446654154,0,2,137,12455493064,11,-11582231195448,141,4,1,7407446654154,0,2,137,12455493064,13,-11582231195448,143,5,1,7404332780888,0,3,141,15569366330,139,15569366330,15,-14477788994310,159,6,1,7563570112441,0,2,143,-955423989318] ++ [31,-17373346793172,175,6,1,5136551189940,0,2,143,13606689545688,47,-17373346793172,191,7,1,5295788521493,0,3,175,-1114661320871,159,15874471136636,63,-20268904592034,223,7,1,5168006067064,0,2,159,16768948317639,95,-20268904592034,255,8,1,2900224476116,0,3,223,18142252727584,191,19164512363016,127,-23164462390896,393,4]) ++ ([1,4510336051304,0,1,137,11600897904464,395,5,1,4507222178038,0,2,393,15569366330,139,14501122380580,397,5,1,4507222178038,0,2,393,15569366330,141,14501122380580,399,6,1,4504108304772,0,3,397,18683239596,395,18683239596,143,17401346856696,415,7,1,4663345636325,0,2,399,-1114661320871,159,20301571332812] ++ [431,7,1,2236326713824,0,2,399,15874471136636,175,20301571332812,447,8,1,2395564045377,0,3,431,-1273898652424,415,18142252727584,191,23201795808928,479,8,1,2267781590948,0,2,415,19164512363016,223,23201795808928,511,9,1,0,0,3,479,20410034318532,447,21560076408393,255,26102020285044])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,137,139,141,143,159,175,191,223,255,393,395,397,399,415,431,447,479,511],38,511,-36703087192700,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3935602092293,0,24462910805681,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,137,139,141,143,159,175,191,223,255,393,395,397,399,415,431,447,479,511]⟩] [⟨1,4519677671100,0,25634175836561,[(0, -584075578807)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,137,139,141,143,159,175,191,223,255,393,395,397,399,415,431,447,479,511]⟩]) (HAppend.hAppend [⟨2,3932488219027,0,24459796932415,[(0, 3113873266)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩] [⟨3,4516563797834,0,25627948090029,[(2, -1168151157614),(1, 6227746532)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4516563797834,0,25627948090029,[(1, 6227746532)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4513449924568,0,25618606470231,[(5, 9341619798),(3, 9341619798)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4515002728558,0,30111787290071,[(1, 9349885084)],[9,11,13,15,31,47,63,95,127,137,139,141,143,159,175,191,223,255,393,395,397,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4511888855292,0,30102445670273,[(9, 9341619798),(3, 14024827626)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4511888855292,0,30102445670273,[(9, 9341619798),(5, 14024827626)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,4508774982026,0,30089990177209,[(13, 12455493064),(11, 12455493064),(7, 18699770168)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4672687256121,0,28554792264515,[(7, -636949326212)],[23,31,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4668012313579,0,33185413303046,[(23, 23374712710),(15, -796186657765)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2245668333620,0,16547480106439,[(7, 9071126363792)],[39,47,55,63,119,127,175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2240993391078,0,18751082222469,[(39, 23374712710),(15, 11338907954740)],[47,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,2404905665173,0,17343666764204,[(39, -796186657765),(23, 11338907954740)],[55,63,119,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2400230722631,0,19706506211787,[(55, 28049655252),(47, -955423989318),(31, 13606689545688)],[63,127,191,255,447,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨16,2277123210744,0,16576972037630,[(23, 11977820226885)],[87,95,119,127,223,255,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2272448268202,0,18812029030784,[(87, 28049655252),(31, 14373384272262)],[95,127,223,255,479,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,9341619796,0,2970282491942,[(87, 13606689545688),(55, 14373384272262)],[119,127,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,4666677254,0,2937557894148,[(119, 32724597794),(95, 15874471136636),(63, 16768948317639)],[127,255,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨20,7410560527420,0,47795799402995,[(9, -8686673396586)],[137,139,141,143,159,175,191,223,255,393,395,397,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,7407446654154,0,50680454512781,[(137, 12455493064),(11, -11582231195448)],[139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,7407446654154,0,50680454512781,[(137, 12455493064),(13, -11582231195448)],[141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,7404332780888,0,53561995749301,[(141, 15569366330),(139, 15569366330),(15, -14477788994310)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,7563570112441,0,59876118014360,[(143, -955423989318),(31, -17373346793172)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,5136551189940,0,40587749088781,[(143, 13606689545688),(47, -17373346793172)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨26,5295788521493,0,44761872217321,[(175, -1114661320871),(159, 15874471136636),(63, -20268904592034)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨27,5168006067064,0,43611830127460,[(159, 16768948317639),(95, -20268904592034)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,2900224476116,0,26102020285044,[(223, 18142252727584),(191, 19164512363016),(127, -23164462390896)],[255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 137 (default : Site)) [⟨29,4510336051304,0,36194901498531,[(137, 11600897904464)],[393,395,397,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨30,4507222178038,0,36179332132201,[(393, 15569366330),(139, 14501122380580)],[395,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨31,4507222178038,0,36179332132201,[(393, 15569366330),(141, 14501122380580)],[397,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨32,4504108304772,0,36160648892605,[(397, 18683239596),(395, 18683239596),(143, 17401346856696)],[399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨33,4663345636325,0,39574546681548,[(399, -1114661320871),(159, 20301571332812)],[415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨34,2236326713824,0,20286177755969,[(399, 15874471136636),(175, 20301571332812)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨35,2395564045377,0,21560076408393,[(431, -1273898652424),(415, 18142252727584),(191, 23201795808928)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨36,2267781590948,0,20410034318532,[(415, 19164512363016),(223, 23201795808928)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨37,0,0,0,[(479, 20410034318532),(447, 21560076408393),(255, 26102020285044)],[511]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,137,139,141,143,159,175,191,223,255,393,395,397,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(37, 441, 1277734444573664),(36, 90, -1348637326891671),(35, 180, -3223485969963843),(34, 50, -917857601352230),(33, 50, -1670233467327540),(32, 24, -794401771481886),(31, 4, -134496526515290),(30, 5, -169431734979580),(29, 1, -34363588378545),(28, 171, -4331304569491966),(27, 40, -1564701310072051),(26, 80, -3334956269756313),(25, 26, -1032283991802720),(24, 26, -1376920678797862),(23, 15, -751661861993820),(22, 3, -143651874644815),(21, 4, -193088205489685),(20, 1, -45964486283009),(19, 51, -509110505872546),(18, 9, -119192227026492),(17, 14, -340008623244327),(16, 3, -78379356965585),(15, 28, -741977325788669),(14, 6, -167873244331543),(13, 11, -293615658269328),(12, 3, -85188590576228),(11, 11, -419820642239380),(10, 3, -114312817646240),(9, 8, -299208455469150),(8, 2, -74535381463974),(7, 3, -112389481113396),(6, 1, -37277812886423),(5, 3, -112401969667604),(4, 1, -37280935024975),(3, 2, -75149059502023),(2, 1, -36699973319434),(1, 1, -37287162771507),(0, 1, -36703087192700)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,85,[]⟩]
def batchB001 : List Choice := [⟨3,74,[]⟩]
def batchB002 : List Choice := [⟨5,81,[]⟩]
def batchB003 : List Choice := [⟨7,63,[]⟩,⟨9,14,[]⟩,⟨11,12,[]⟩]
def batchB006 : List Choice := [⟨13,12,[]⟩,⟨15,11,[]⟩,⟨23,34,[]⟩,⟨31,6,[]⟩,⟨39,27,[]⟩]
def batchB011 : List Choice := [⟨47,8,[]⟩,⟨55,14,[]⟩,⟨63,4,[]⟩,⟨87,14,[]⟩,⟨95,4,[]⟩,⟨119,4,[]⟩,⟨127,1,[]⟩,⟨137,0,[]⟩,⟨139,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨393,0,[]⟩,⟨395,0,[]⟩,⟨397,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB011)))⟩
end NOTTKernel.R05812

namespace NOTTKernel.R05812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05812

namespace NOTTKernel.R05812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05812

namespace NOTTKernel.R05812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05812

namespace NOTTKernel.R05812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05812

namespace NOTTKernel.R05812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05812

namespace NOTTKernel.R05812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05812

namespace NOTTKernel.R05812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05812

namespace NOTTKernel.R05812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05812

namespace NOTTKernel.R05812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05812

namespace NOTTKernel.R05812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB006 passB011)))
end NOTTKernel.R05812

namespace NOTTKernel.R05812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,9,137],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05812
