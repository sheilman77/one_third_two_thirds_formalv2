import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,11,303],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10072813354521,[],[[41703255553900000,4,6,7],[47914837222310000,7,7,8],[32760095103860000000,1,9],[1522755547297000000000,5,8,9],[72813354520000000,1,0],[72813354520000000,1,1],[72813354520000000,1,2],[72813354520000000,1,3],[72813354520000000,1,4],[72813354520000000,1,5],[72813354520000000,1,6],[72813354520000000,1,7],[72813354520000000,1,8]]⟩
def wire : List Int := ((([10,2,-35873784926420,43,0,0,0,3341541529451,0,0,1,1,0,3334260193999,0,1,0,7281335452,2,1,1,3334260193999,0,1,0,7281335452,3,2,1,3326978858547,0,2,2,14562670904,1,14562670904,5,2,1,3326978858547,0,1,1,14562670904,7,3,1,3319697523095] ++ [0,2,5,21844006356,3,21844006356,9,2,1,3326978858547,0,1,1,14562670904,11,3,1,6033376349553,0,2,9,-8119192473018,3,-8119192473018,13,3,1,3319697523095,0,2,9,21844006356,5,21844006356,15,4,1,6026095014101,0,3,13,-10825589964024,11,29125341808,7,-10825589964024,23,4]) ++ ([1,3342776157687,0,1,7,-92314538368,31,5,1,6079533618737,0,2,23,-13683787305250,15,-267193023180,35,3,1,3319697523095,0,1,3,21844006356,39,4,1,3312416187643,0,2,35,29125341808,7,29125341808,43,4,1,6026095014101,0,2,35,-10825589964024,11,29125341808,47,5,1,6018813678649] ++ ([0,3,43,36406677260,39,-13531987455030,15,36406677260,55,5,1,3335494822235,0,2,39,-115393172960,23,36406677260,63,6,1,6072252283285,0,3,55,-16420544766300,47,-320631627816,31,43688012712,87,5,1,2888102296653,0,1,23,2273369305170,95,6,1,5624859757703,0,2,87,-16420544766300,31,2728043166204] ++ [119,6,1,2880820961201,0,2,87,43688012712,55,2728043166204,127,7,1,5617578422251,0,3,119,-19157302227350,95,50969348164,63,3182717027238,159,6,1,476517867390,0,1,31,33618094508082,191,7,1,469236531938,0,2,159,50969348164,63,39221110259429,223,7,1,21844006356,0,2,159,3182717027238]))) ++ (([95,39221110259429,255,8,1,14562670904,0,3,223,58250683616,191,3637390888272,127,44824126010776,267,4,1,7772067641738,0,1,11,-6954765168740,271,5,1,7764786306286,0,2,267,36406677260,15,-8693456460925,287,6,1,7818224910922,0,2,271,-320631627816,31,-10432147753110,299,5,1,7764786306286,0,2] ++ [267,36406677260,43,-8693456460925,303,6,1,7757504970834,0,3,299,43688012712,271,43688012712,47,-10432147753110,319,7,1,7810943575470,0,3,303,-374070232452,287,50969348164,63,-12170839045295,351,7,1,7363551049888,0,2,287,3182717027238,95,-12170839045295,383,8,1,7356269714436,0,3,351,58250683616,319,3637390888272]) ++ ([127,-13909530337480,415,7,1,2215209159575,0,2,287,39221110259429,159,-12170839045295,447,8,1,2207927824123,0,3,415,58250683616,319,44824126010776,191,-13909530337480,479,8,1,1760535298541,0,3,415,3637390888272,351,44824126010776,223,-13909530337480,511,9,1,1753253963089,0,4,479,65532019068,447,4092064749306,383,50427141762123] ++ ([255,-15648221629665,815,7,1,6004251007745,0,1,303,12272777741623,831,8,1,6057689612381,0,2,815,-427508837088,319,14026031704712,895,9,1,5603015751347,0,2,831,4092064749306,383,15779285667801,959,9,1,454673861034,0,2,831,50427141762123,447,15779285667801,1023,10,1,0,0,3,959,4546738610340] ++ [895,56030157513470,511,17532539630890]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,815,831,895,959,1023],43,1023,-35873784926420,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3341541529451,0,25010966389255,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩] [⟨1,3334260193999,0,25003685053803,[(0, 7281335452)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩]) (HAppend.hAppend [⟨2,3334260193999,0,25003685053803,[(0, 7281335452)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩] (HAppend.hAppend [⟨3,3326978858547,0,24989122382899,[(2, 14562670904),(1, 14562670904)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3326978858547,0,24989122382899,[(1, 14562670904)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3319697523095,0,24967278376543,[(5, 21844006356),(3, 21844006356)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3326978858547,0,27672441239313,[(1, 14562670904)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6033376349553,0,38505312538789,[(9, -8119192473018),(3, -8119192473018)],[11,15,31,43,47,63,95,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3319697523095,0,27650597232957,[(9, 21844006356),(5, 21844006356)],[13,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6026095014101,0,38476187196981,[(13, -10825589964024),(11, 29125341808),(7, -10825589964024)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,3342776157687,0,25059592914911,[(7, -92314538368)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6079533618737,0,38743380220161,[(23, -13683787305250),(15, -267193023180)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3319697523095,0,28236006551474,[(3, 21844006356)],[35,39,43,47,55,63,119,127,191,255,299,303,319,383,447,511,815,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,3312416187643,0,28206881209666,[(35, 29125341808),(7, 29125341808)],[39,47,55,63,119,127,191,255,303,319,383,447,511,815,831,895,959,1023]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,6026095014101,0,44458594198370,[(35, -10825589964024),(11, 29125341808)],[43,47,63,127,191,255,299,303,319,383,447,511,815,831,895,959,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,6018813678649,0,44422187521110,[(43, 36406677260),(39, -13531987455030),(15, 36406677260)],[47,63,127,191,255,303,319,383,447,511,815,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3335494822235,0,28322274382626,[(39, -115393172960),(23, 36406677260)],[55,63,119,127,191,255,319,383,447,511,831,895,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,6072252283285,0,44742819148926,[(55, -16420544766300),(47, -320631627816),(31, 43688012712)],[63,127,191,255,319,383,447,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,2888102296653,0,24743134177970,[(23, 2273369305170)],[87,95,119,127,223,255,351,383,479,511,895,1023]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5624859757703,0,41163678944270,[(87, -16420544766300),(31, 2728043166204)],[95,127,223,255,351,383,479,511,895,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,2880820961201,0,27551141784651,[(87, 43688012712),(55, 2728043166204)],[119,127,255,383,511,895,1023]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,5617578422251,0,46708444012001,[(119, -19157302227350),(95, 50969348164),(63, 3182717027238)],[127,255,383,511,895,1023]⟩] (List.replicate 31 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,476517867390,0,5125285712079,[(31, 33618094508082)],[159,191,223,255,415,447,479,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,469236531938,0,5521708889497,[(159, 50969348164),(63, 39221110259429)],[191,255,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,21844006356,0,1942568684841,[(159, 3182717027238),(95, 39221110259429)],[223,255,479,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,14562670904,0,1884318001225,[(223, 58250683616),(191, 3637390888272),(127, 44824126010776)],[255,511,1023]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨26,7772067641738,0,59321160270630,[(11, -6954765168740)],[267,271,287,299,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,7764786306286,0,59284753593370,[(267, 36406677260),(15, -8693456460925)],[271,287,303,319,351,383,415,447,479,511,815,831,895,959,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨28,7818224910922,0,59605385221186,[(271, -320631627816),(31, -10432147753110)],[287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨29,7764786306286,0,64819768069177,[(267, 36406677260),(43, -8693456460925)],[299,303,319,383,447,511,815,831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,7757504970834,0,64776080056465,[(299, 43688012712),(271, 43688012712),(47, -10432147753110)],[303,319,383,447,511,815,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨31,7810943575470,0,65150150288917,[(303, -374070232452),(287, 50969348164),(63, -12170839045295)],[319,383,447,511,831,895,959,1023]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,7363551049888,0,62422197660734,[(287, 3182717027238),(95, -12170839045295)],[351,383,479,511,895,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,7356269714436,0,67959681393013,[(351, 58250683616),(319, 3637390888272),(127, -13909530337480)],[383,511,895,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,2215209159575,0,20384274961757,[(287, 39221110259429),(159, -12170839045295)],[415,447,479,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,2207927824123,0,20326024278141,[(415, 58250683616),(319, 44824126010776),(191, -13909530337480)],[447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨36,1760535298541,0,17598071649958,[(415, 3637390888272),(351, 44824126010776),(223, -13909530337480)],[479,511,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨37,1753253963089,0,17532539630890,[(479, 65532019068),(447, 4092064749306),(383, 50427141762123),(255, -15648221629665)],[511,1023]⟩] (List.replicate 303 (default : Site))) (HAppend.hAppend [⟨38,6004251007745,0,54546371535375,[(303, 12272777741623)],[815,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨39,6057689612381,0,54973880372463,[(815, -427508837088),(319, 14026031704712)],[831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨40,5603015751347,0,56030157513470,[(831, 4092064749306),(383, 15779285667801)],[895,1023]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨41,454673861034,0,4546738610340,[(831, 50427141762123),(447, 15779285667801)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨42,0,0,0,[(959, 4546738610340),(895, 56030157513470),(511, 17532539630890)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,815,831,895,959]⟩
def initial : Sparse.Cells := [(42, 1237, 10683043710337441),(41, 310, 793942269530126),(40, 327, -12968445701669936),(39, 133, -5740268431387790),(38, 37, -1577882917407604),(37, 600, -7393327112166839),(36, 94, -1409685572422017),(35, 177, -2965532716645220),(34, 33, -638938121275459),(33, 194, -10833603301493238),(32, 36, -1958294615019822),(31, 96, -5493066730660282),(30, 37, -2031975693847655),(29, 8, -421273155867597),(28, 22, -1221661758073654),(27, 11, -587320585883568),(26, 3, -152777695685466),(25, 135, -585316573873005),(24, 25, -198417013390648),(23, 48, -470908778104263),(22, 11, -146261559410998),(21, 62, -2871137624773662),(20, 11, -366231555121698),(19, 14, -636260884911274),(18, 3, -100947126440718),(17, 37, -1776388961121942),(16, 8, -287239838048748),(15, 18, -836433364782038),(14, 5, -225137397909286),(13, 5, -179004857859500),(12, 2, -71660193827416),(11, 11, -516060598999900),(10, 3, -107767234356228),(9, 8, -365104458542482),(8, 2, -71660193827416),(7, 3, -131913400179246),(6, 1, -35851940920064),(5, 3, -107490290741124),(4, 1, -35851940920064),(3, 2, -71703881840128),(2, 1, -35866503590968),(1, 1, -35866503590968),(0, 1, -35873784926420)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,42,[]⟩,⟨3,36,[]⟩]
def batchB002 : List Choice := [⟨5,32,[]⟩,⟨7,30,[]⟩,⟨9,20,[]⟩]
def batchB005 : List Choice := [⟨11,18,[]⟩,⟨13,18,[]⟩,⟨15,17,[]⟩,⟨23,26,[]⟩]
def batchB009 : List Choice := [⟨31,22,[]⟩,⟨35,8,[]⟩,⟨39,8,[]⟩,⟨43,0,[]⟩,⟨47,3,[]⟩,⟨55,6,[]⟩,⟨63,4,[]⟩,⟨87,8,[]⟩,⟨95,4,[]⟩,⟨119,1,[]⟩,⟨127,0,[]⟩,⟨159,20,[]⟩]
def batchB021 : List Choice := [⟨191,4,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨299,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨815,0,[]⟩,⟨831,0,[]⟩,⟨895,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB005 (HAppend.hAppend batchB009 batchB021)))⟩
end NOTTKernel.R04685

namespace NOTTKernel.R04685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04685

namespace NOTTKernel.R04685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04685

namespace NOTTKernel.R04685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04685

namespace NOTTKernel.R04685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04685

namespace NOTTKernel.R04685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04685

namespace NOTTKernel.R04685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04685

namespace NOTTKernel.R04685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04685

namespace NOTTKernel.R04685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB021 : batchB021.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04685

namespace NOTTKernel.R04685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB005 (Sparse.both passB009 passB021)))
end NOTTKernel.R04685

namespace NOTTKernel.R04685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,11,303],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04685
