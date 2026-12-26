import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,23,23,351],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023410197540,[],[[136141358198000000,4,6,7],[38297145182660000,7,7,8],[23429119832220000000,1,9],[1489143554799000000000,5,8,9],[979157381487000,13,5,7,8],[23410197540000000,1,0],[23410197540000000,1,1],[23410197540000000,1,2],[23410197540000000,1,3],[23410197540000000,1,4],[23410197540000000,1,5],[23410197540000000,1,6],[23410197540000000,1,7],[23410197540000000,1,8]]⟩
def wire : List Int := ((([10,5,-23607998813575,43,0,0,0,2363981161005,0,0,1,1,0,2361640141251,0,1,0,2341019754,2,1,0,2361640141251,0,1,0,2341019754,3,2,0,2359299121497,0,2,2,4682039508,1,4682039508,5,2,1,2359299121497,0,1,1,4682039508,7,3,1,2356958101743] ++ [0,2,5,7023059262,3,7023059262,9,2,1,2359299121497,0,1,1,4682039508,11,3,1,2456069010512,0,2,9,-290309667045,3,-290309667045,13,3,1,2356958101743,0,2,9,7023059262,5,7023059262,15,4,1,2453727990758,0,3,13,-387079556060,11,9364079016,7,-387079556060,23,4]) ++ ([1,4894747089073,0,1,7,-10151155949320,31,5,1,4991516978088,0,2,23,-483849445075,15,-12688944936650,39,4,1,1375459700502,0,1,7,3925993604964,47,5,1,1472229589517,0,2,39,-483849445075,15,4907492006205,55,5,1,3913248687832,0,2,39,-12688944936650,23,4907492006205,63,6,1,4010018576847] ++ ([0,3,55,-580619334090,47,-15226733923980,31,5888990407446,75,4,1,993203500010,0,1,11,5851462042008,79,5,1,990862480256,0,2,75,11705098770,15,7314327552510,95,6,1,3528651467586,0,2,79,-15226733923980,31,8777193063012,111,6,1,9364079015,0,2,79,5888990407446,47,8777193063012,127,7] ++ [1,2547153066345,0,3,111,-17764522911310,95,6870488808687,63,10240058573514,151,5,1,2352276062237,0,1,23,12712355134180,159,6,1,2449045951252,0,2,151,-580619334090,31,15254826161016,183,6,1,1370777660996,0,2,151,5888990407446,55,15254826161016,191,7,1,1467547550011,0,3,183,-677389223105,159,6870488808687]))) ++ (([63,17797297187852,223,7,1,986180440750,0,2,159,10240058573514,95,17797297187852,255,8,1,4682039509,0,3,223,7851987209928,191,11702924084016,127,20339768214688,279,5,1,5743833477987,0,1,23,-4245431944570,287,6,1,5840603367002,0,2,279,-580619334090,31,-5094518333484,311,6,1,4762335076746,0,2] ++ [279,5888990407446,55,-5094518333484,319,7,1,4859104965761,0,3,311,-677389223105,287,6870488808687,63,-5943604722398,351,7,1,4377737856500,0,2,287,10240058573514,95,-5943604722398,383,8,1,3396239455259,0,3,351,7851987209928,319,11702924084016,127,-6792691111312,407,6,1,3201362451151,0,2,279,15254826161016,151,-5094518333484]) ++ ([415,7,1,3298132340166,0,3,407,-677389223105,287,17797297187852,159,-5943604722398,439,7,1,2219864049910,0,3,407,6870488808687,311,17797297187852,183,-5943604722398,447,8,1,2316633938925,0,4,439,-774159112120,415,7851987209928,319,20339768214688,191,-6792691111312,479,8,1,1835266829664,0,3,415,11702924084016,351,20339768214688] ++ ([223,-6792691111312,511,9,1,853768428423,0,4,479,8833485611169,447,13165789594518,383,22882239241524,255,-7641777500226,863,8,1,3523969428077,0,1,351,6830147427384,895,9,1,2542471026836,0,2,863,8833485611169,383,7683915855807,991,9,1,981498401241,0,2,863,22882239241524,479,7683915855807,1023,10,1,0] ++ [0,3,991,9814984012410,895,25424710268360,511,8537684284230]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,863,895,991,1023],43,1023,-23607998813575,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2363981161005,0,14940023027823,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,863,895,991,1023]⟩] [⟨1,2361640141251,0,14937682008069,[(0, 2341019754)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,863,895,991,1023]⟩]) (HAppend.hAppend [⟨2,2361640141251,0,14937682008069,[(0, 2341019754)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,863,895,991,1023]⟩] (HAppend.hAppend [⟨3,2359299121497,0,14932999968561,[(2, 4682039508),(1, 4682039508)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,863,895,991,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2359299121497,0,15697512369545,[(1, 4682039508)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,863,895,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2356958101743,0,15690489310283,[(5, 7023059262),(3, 7023059262)],[7,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,863,895,991,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2359299121497,0,14932999968561,[(1, 4682039508)],[9,11,13,15,31,47,63,75,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2456069010512,0,15223309635606,[(9, -290309667045),(3, -290309667045)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2356958101743,0,16287390491278,[(9, 7023059262),(5, 7023059262)],[13,15,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2453727990758,0,16674470047338,[(13, -387079556060),(11, 9364079016),(7, -387079556060)],[15,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,4894747089073,0,30522787186541,[(7, -10151155949320)],[23,31,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,863,895,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4991516978088,0,34242778728462,[(23, -483849445075),(15, -12688944936650)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1375459700502,0,11764495705319,[(7, 3925993604964)],[39,47,55,63,111,127,183,191,255,311,319,383,439,447,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,1472229589517,0,12248345150394,[(39, -483849445075),(15, 4907492006205)],[47,63,111,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,3913248687832,0,27176267805931,[(39, -12688944936650),(23, 4907492006205)],[55,63,127,183,191,255,311,319,383,439,447,511,895,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4010018576847,0,30396128055872,[(55, -580619334090),(47, -15226733923980),(31, 5888990407446)],[63,127,191,255,319,383,447,511,895,1023]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨16,993203500010,0,9371847593598,[(11, 5851462042008)],[75,79,95,111,127,223,255,351,383,479,511,863,895,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,990862480256,0,9360142494828,[(75, 11705098770),(15, 7314327552510)],[79,95,111,127,223,255,351,383,479,511,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,3528651467586,0,26545191181784,[(79, -15226733923980),(31, 8777193063012)],[95,127,223,255,351,383,479,511,863,895,991,1023]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,9364079015,0,3471152087382,[(79, 5888990407446),(47, 8777193063012)],[111,127,255,383,511,895,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,2547153066345,0,21235674998692,[(111, -17764522911310),(95, 6870488808687),(63, 10240058573514)],[127,255,383,511,895,1023]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨21,2352276062237,0,17810432052361,[(23, 12712355134180)],[151,159,183,191,223,255,407,415,439,447,479,511,991,1023]⟩] (List.replicate 7 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,2449045951252,0,18987952567446,[(151, -580619334090),(31, 15254826161016)],[159,191,223,255,415,447,479,511,991,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨23,1370777660996,0,11921441644915,[(151, 5888990407446),(55, 15254826161016)],[183,191,255,439,447,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,1467547550011,0,12598830868020,[(183, -677389223105),(159, 6870488808687),(63, 17797297187852)],[191,255,447,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,986180440750,0,8747893993932,[(159, 10240058573514),(95, 17797297187852)],[223,255,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨26,4682039509,0,895906784004,[(223, 7851987209928),(191, 11702924084016),(127, 20339768214688)],[255,511,1023]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,5743833477987,0,43054629736331,[(23, -4245431944570)],[279,287,311,319,351,383,407,415,439,447,479,511,863,895,991,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨28,5840603367002,0,46871391167267,[(279, -580619334090),(31, -5094518333484)],[287,319,351,383,415,447,479,511,863,895,991,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨29,4762335076746,0,38726611954480,[(279, 5888990407446),(55, -5094518333484)],[311,319,383,439,447,511,895,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,4859104965761,0,42043242093436,[(311, -677389223105),(287, 6870488808687),(63, -5943604722398)],[319,383,447,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨31,4377737856500,0,37710938110087,[(287, 10240058573514),(95, -5943604722398)],[351,383,479,511,863,895,991,1023]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,3396239455259,0,31419923525754,[(351, 7851987209928),(319, 11702924084016),(127, -6792691111312)],[383,511,895,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨33,3201362451151,0,27799803575315,[(279, 15254826161016),(151, -5094518333484)],[407,415,439,447,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨34,3298132340166,0,29074093979415,[(407, -677389223105),(287, 17797297187852),(159, -5943604722398)],[415,447,479,511,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨35,2219864049910,0,20929314766628,[(407, 6870488808687),(311, 17797297187852),(183, -5943604722398)],[439,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨36,2316633938925,0,21703473878748,[(439, -774159112120),(415, 7851987209928),(319, 20339768214688),(191, -6792691111312)],[447,511,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨37,1835266829664,0,17371169895399,[(415, 11702924084016),(351, 20339768214688),(223, -6792691111312)],[479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨38,853768428423,0,8537684284230,[(479, 8833485611169),(447, 13165789594518),(383, 22882239241524),(255, -7641777500226)],[511,1023]⟩] (HAppend.hAppend (List.replicate 351 (default : Site)) [⟨39,3523969428077,0,32697223253934,[(351, 6830147427384)],[863,895,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨40,2542471026836,0,25424710268360,[(863, 8833485611169),(383, 7683915855807)],[895,1023]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨41,981498401241,0,9814984012410,[(863, 22882239241524),(479, 7683915855807)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨42,0,0,0,[(991, 9814984012410),(895, 25424710268360),(511, 8537684284230)],[1023]⟩])))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,863,895,991]⟩
def initial : Sparse.Cells := [(42, 921, 2571090940736010),(41, 142, -904387319541148),(40, 195, -3837497717687622),(39, 36, -962830685178280),(38, 584, -4024577876117960),(37, 106, -1579812327773274),(36, 160, -2945028400487634),(35, 24, -446624010650538),(34, 34, -844990529924396),(33, 6, -146588958814800),(32, 159, -4414415135584739),(31, 36, -1208715992564104),(30, 51, -1852566685498774),(29, 9, -310455322540098),(28, 14, -567502540481536),(27, 3, -113971621766823),(26, 159, -551431239045489),(25, 36, -411699999862854),(24, 51, -740135853132774),(23, 9, -137485894336848),(22, 14, -292786389805786),(21, 3, -63098260530573),(20, 72, -1743579365349621),(19, 22, -238539056367630),(18, 22, -653814968219008),(17, 11, -187120659704241),(16, 3, -54119470138050),(15, 28, -898278230563669),(14, 6, -183583561994709),(13, 11, -212746414838427),(12, 3, -59003877270261),(11, 11, -395749359044119),(10, 3, -101235325933113),(9, 8, -191550925282581),(8, 2, -47187905390102),(7, 3, -71673856264074),(6, 1, -23600975754313),(5, 3, -70781858085153),(4, 1, -23600975754313),(3, 2, -47201951508626),(2, 1, -23605657793821),(1, 1, -23605657793821),(0, 1, -23607998813575)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,54,[]⟩,⟨7,35,[]⟩]
def batchB002 : List Choice := [⟨9,58,[]⟩]
def batchB003 : List Choice := [⟨11,38,[]⟩,⟨13,26,[]⟩,⟨15,20,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩]
def batchB008 : List Choice := [⟨39,17,[]⟩,⟨47,11,[]⟩,⟨55,6,[]⟩,⟨63,4,[]⟩,⟨75,30,[]⟩,⟨79,17,[]⟩,⟨95,4,[]⟩]
def batchB015 : List Choice := [⟨111,6,[]⟩,⟨127,2,[]⟩,⟨151,8,[]⟩,⟨159,6,[]⟩,⟨183,3,[]⟩,⟨191,2,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨863,0,[]⟩,⟨895,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 (HAppend.hAppend batchB008 batchB015)))⟩
end NOTTKernel.R01420

namespace NOTTKernel.R01420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01420

namespace NOTTKernel.R01420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01420

namespace NOTTKernel.R01420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01420

namespace NOTTKernel.R01420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01420

namespace NOTTKernel.R01420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01420

namespace NOTTKernel.R01420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01420

namespace NOTTKernel.R01420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01420

namespace NOTTKernel.R01420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01420

namespace NOTTKernel.R01420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 (Sparse.both passB008 passB015)))
end NOTTKernel.R01420

namespace NOTTKernel.R01420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,23,23,351],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01420
