import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,23,23,439],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017952250950,[],[[72140853922800000,4,5,6],[237861253775200000,4,6,7],[34499894615100000,7,7,8],[23804077628470000000,1,9],[1071376923758000000000,5,8,9],[17952250950000000,1,0],[17952250950000000,1,1],[17952250950000000,1,2],[17952250950000000,1,3],[17952250950000000,1,4],[17952250950000000,1,5],[17952250950000000,1,6],[17952250950000000,1,7],[17952250950000000,1,8]]⟩
def wire : List Int := ((([10,5,-24789228694459,42,0,0,0,2396564788698,0,0,1,1,0,2394769563603,0,1,0,1795225095,2,1,0,2394769563603,0,1,0,1795225095,3,2,0,2392974338508,0,2,2,3590450190,1,3590450190,5,2,1,2392974338508,0,1,1,3590450190,7,3,1,2443697655069] ++ [0,2,5,-152169949683,3,-152169949683,9,2,1,2392974338508,0,1,1,3590450190,11,3,1,2616860647818,0,2,9,-671658927930,3,-671658927930,13,3,1,2391179113413,0,2,9,5385675285,5,5385675285,15,4,1,2667583964379,0,3,13,-1105619403864,11,-202893266244,7,-895545237240,23,4]) ++ ([1,4543937227140,0,1,7,-8400958288284,31,5,1,4767823536450,0,2,23,-1119431546550,15,-10501197860355,39,4,1,1667975349091,0,1,7,3102889223912,47,5,1,1891861658401,0,2,39,-1119431546550,15,3878611529890,55,5,1,3768214921162,0,2,39,-10501197860355,23,3878611529890,63,6,1,3992101230472] ++ [0,3,55,-1343317855860,47,-12601437432426,31,4654333835868,75,4,1,732179889795,0,1,11,7538723032092,79,5,1,782903206356,0,2,75,-253616582805,15,9423403790115,95,6,1,2883142778427,0,2,79,-12601437432426,31,11308084548138,111,6,1,7180900378,0,2,79,4654333835868,47,11308084548138,127,7])) ++ (([1,2107420472449,0,3,111,-14701677004497,95,5430056141846,63,13192765306161,151,5,1,2440107204881,0,1,23,10519150111295,159,6,1,2663993514191,0,2,151,-1343317855860,31,12622980133554,183,6,1,1664384898903,0,2,151,4654333835868,55,12622980133554,191,7,1,1888271208213,0,3,183,-1567204165170,159,5430056141846] ++ [63,14726810155813,223,7,1,779312756168,0,2,159,13192765306161,95,14726810155813,255,8,1,3590450190,0,3,223,6205778447824,191,15077446064184,127,16830640178072,279,5,1,5849377616039,0,1,23,-6527201944495,287,6,1,6073263925349,0,2,279,-1343317855860,31,-7832642333394,311,6,1,5073655310061,0,2]) ++ ([279,4654333835868,55,-7832642333394,319,7,1,5297541619371,0,3,311,-1567204165170,287,5430056141846,63,-9138082722293,351,7,1,4188583167326,0,2,287,13192765306161,95,-9138082722293,383,8,1,3412860861348,0,3,351,6205778447824,319,15077446064184,127,-10443523111192,407,6,1,3745547593780,0,2,279,12622980133554,151,-7832642333394] ++ ([415,7,1,3969433903090,0,3,407,-1567204165170,287,14726810155813,159,-9138082722293,439,7,1,2969825287802,0,3,407,5430056141846,311,14726810155813,183,-9138082722293,447,8,1,3193711597112,0,4,439,-1791090474480,415,6205778447824,319,16830640178072,191,-10443523111192,479,8,1,2084753145067,0,3,415,15077446064184,351,16830640178072] ++ [223,-10443523111192,511,9,1,1309030839089,0,4,479,6981500753802,447,16962126822207,383,18934470200331,255,-11748963500091,951,8,1,1660794448713,0,1,439,10472246712712,959,9,1,1884680758023,0,2,951,-2014976783790,447,11781277551801,1023,10,1,0,0,2,959,18846807580230,511,13090308390890]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,951,959,1023],42,1023,-24789228694459,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2396564788698,0,14743475096884,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,951,959,1023]⟩] [⟨1,2394769563603,0,14741679871789,[(0, 1795225095)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,951,959,1023]⟩]) (HAppend.hAppend [⟨2,2394769563603,0,14741679871789,[(0, 1795225095)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,951,959,1023]⟩] (HAppend.hAppend [⟨3,2392974338508,0,14738089421599,[(2, 3590450190),(1, 3590450190)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,951,959,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2392974338508,0,16447811961778,[(1, 3590450190)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,951,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2443697655069,0,16652500453117,[(5, -152169949683),(3, -152169949683)],[7,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,951,959,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2392974338508,0,14738089421599,[(1, 3590450190)],[9,11,13,15,31,47,63,75,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2616860647818,0,15409748349529,[(9, -671658927930),(3, -671658927930)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2391179113413,0,16442426286493,[(9, 5385675285),(5, 5385675285)],[13,15,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2667583964379,0,17548045690357,[(13, -1105619403864),(11, -202893266244),(7, -895545237240)],[15,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,4543937227140,0,29915720900219,[(7, -8400958288284)],[23,31,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,951,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4767823536450,0,33362868778338,[(23, -1119431546550),(15, -10501197860355)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1667975349091,0,13658961065962,[(7, 3102889223912)],[39,47,55,63,111,127,183,191,255,311,319,383,439,447,511,951,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,1891861658401,0,14778392612512,[(39, -1119431546550),(15, 3878611529890)],[47,63,111,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,3768214921162,0,27474566923367,[(39, -10501197860355),(23, 3878611529890)],[55,63,127,183,191,255,311,319,383,439,447,511,951,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,3992101230472,0,31145601110796,[(55, -1343317855860),(47, -12601437432426),(31, 4654333835868)],[63,127,191,255,319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨16,732179889795,0,7871025317437,[(11, 7538723032092)],[75,79,95,111,127,223,255,351,383,479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,782903206356,0,8124641900242,[(75, -253616582805),(15, 9423403790115)],[79,95,111,127,223,255,351,383,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,2883142778427,0,22273933494436,[(79, -12601437432426),(31, 11308084548138)],[95,127,223,255,351,383,479,511,1023]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,7180900378,0,3470308064374,[(79, 4654333835868),(47, 11308084548138)],[111,127,255,383,511,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,2107420472449,0,18171985068871,[(111, -14701677004497),(95, 5430056141846),(63, 13192765306161)],[127,255,383,511,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,2440107204881,0,19396570788924,[(23, 10519150111295)],[151,159,183,191,223,255,407,415,439,447,479,511,951,959,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,2663993514191,0,20739888644784,[(151, -1343317855860),(31, 12622980133554)],[159,191,223,255,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨23,1664384898903,0,14851586789813,[(151, 4654333835868),(55, 12622980133554)],[183,191,255,439,447,511,951,959,1023]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1888271208213,0,16418790954983,[(183, -1567204165170),(159, 5430056141846),(63, 14726810155813)],[191,255,447,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,779312756168,0,7547123338623,[(159, 13192765306161),(95, 14726810155813)],[223,255,479,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,3590450190,0,1341344890799,[(223, 6205778447824),(191, 15077446064184),(127, 16830640178072)],[255,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨27,5849377616039,0,45357113784552,[(23, -6527201944495)],[279,287,311,319,351,383,407,415,439,447,479,511,951,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨28,6073263925349,0,49876065364689,[(279, -1343317855860),(31, -7832642333394)],[287,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨29,5073655310061,0,42030887664965,[(279, 4654333835868),(55, -7832642333394)],[311,319,383,439,447,511,951,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨30,5297541619371,0,46883075391169,[(311, -1567204165170),(287, 5430056141846),(63, -9138082722293)],[319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,4188583167326,0,36902449322764,[(287, 13192765306161),(95, -9138082722293)],[351,383,479,511,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,3412860861348,0,32024778591221,[(351, 6205778447824),(319, 15077446064184),(127, -10443523111192)],[383,511,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨33,3745547593780,0,32734133650998,[(279, 12622980133554),(151, -7832642333394)],[407,415,439,447,479,511,951,959,1023]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨34,3969433903090,0,35149255208876,[(407, -1567204165170),(287, 14726810155813),(159, -9138082722293)],[415,447,479,511,959,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨35,2969825287802,0,27304077509152,[(407, 5430056141846),(311, 14726810155813),(183, -9138082722293)],[439,447,511,951,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨36,3193711597112,0,30052435213097,[(439, -1791090474480),(415, 6205778447824),(319, 16830640178072),(191, -10443523111192)],[447,511,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨37,2084753145067,0,20071809144692,[(415, 15077446064184),(351, 16830640178072),(223, -10443523111192)],[479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨38,1309030839089,0,13090308390890,[(479, 6981500753802),(447, 16962126822207),(383, 18934470200331),(255, -11748963500091)],[511,1023]⟩] (List.replicate 439 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨39,1660794448713,0,16831830796440,[(439, 10472246712712)],[951,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨40,1884680758023,0,18846807580230,[(951, -2014976783790),(447, 11781277551801)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨41,0,0,0,[(959, 18846807580230),(511, 13090308390890)],[1023]⟩])))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,951,959]⟩
def initial : Sparse.Cells := [(41, 768, 1668059078027476),(40, 184, -2629152823244556),(39, 24, -341596206005706),(38, 584, -6815340793770048),(37, 106, -1917620080209118),(36, 160, -4124201582716050),(35, 24, -592930127110794),(34, 34, -1035481795035060),(33, 6, -173674969641966),(32, 159, -4626576532974067),(31, 36, -1212943106193062),(30, 51, -2053891810839698),(29, 9, -338003416095321),(28, 14, -603398343887576),(27, 3, -119592519604908),(26, 159, -743417534665105),(25, 36, -411764559570932),(24, 51, -935651115979874),(23, 9, -164130625126263),(22, 14, -327247440583778),(21, 3, -68453463437538),(20, 72, -1600165725330531),(19, 22, -253842155091512),(18, 22, -593205656701294),(17, 11, -185361969926372),(16, 3, -53750336745036),(15, 28, -918539683131911),(14, 6, -185378043997653),(13, 11, -244066787389206),(12, 3, -65499371234835),(11, 11, -393616805047754),(10, 3, -100010913771423),(9, 8, -206238013753841),(8, 2, -49556914687778),(7, 3, -76366505841312),(6, 1, -24783843019174),(5, 3, -74808038906571),(4, 1, -24783843019174),(3, 2, -49567686038348),(2, 1, -24787433469364),(1, 1, -24787433469364),(0, 1, -24789228694459)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,67,[]⟩]
def batchB001 : List Choice := [⟨7,48,[]⟩]
def batchB002 : List Choice := [⟨9,78,[]⟩]
def batchB003 : List Choice := [⟨11,56,[]⟩]
def batchB004 : List Choice := [⟨13,39,[]⟩,⟨15,31,[]⟩,⟨23,12,[]⟩,⟨31,10,[]⟩]
def batchB008 : List Choice := [⟨39,17,[]⟩,⟨47,13,[]⟩,⟨55,6,[]⟩,⟨63,4,[]⟩]
def batchB012 : List Choice := [⟨75,54,[]⟩,⟨79,23,[]⟩,⟨95,6,[]⟩,⟨111,8,[]⟩]
def batchB016 : List Choice := [⟨127,2,[]⟩,⟨151,8,[]⟩,⟨159,6,[]⟩,⟨183,3,[]⟩,⟨191,2,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨951,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB008) (HAppend.hAppend batchB012 batchB016)))⟩
end NOTTKernel.R01424

namespace NOTTKernel.R01424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01424

namespace NOTTKernel.R01424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01424

namespace NOTTKernel.R01424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01424

namespace NOTTKernel.R01424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01424

namespace NOTTKernel.R01424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01424

namespace NOTTKernel.R01424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01424

namespace NOTTKernel.R01424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01424

namespace NOTTKernel.R01424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01424

namespace NOTTKernel.R01424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01424

namespace NOTTKernel.R01424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01424

namespace NOTTKernel.R01424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01424

namespace NOTTKernel.R01424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB008) (Sparse.both passB012 passB016)))
end NOTTKernel.R01424

namespace NOTTKernel.R01424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,23,23,439],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01424
