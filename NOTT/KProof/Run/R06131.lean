import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,2],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000546804333,[],[[545280238707700000,0,1,2],[278258521956600000,0,3,4],[58045937703600000,0,5,6],[2237084899200000,4,5,6],[3549982710130000,7,6,7],[4125445026120000,7,7,8],[39423939370400000,6,8],[607560370000000,1,0],[607560370000000,1,1],[607560370000000,1,2],[607560370000000,1,3],[607560370000000,1,4],[607560370000000,1,5],[607560370000000,1,6],[607560370000000,1,7],[607560370000000,1,8]]⟩
def wire : List Int := ((([9,2,-6899449302130,43,0,0,0,394786198033,0,0,1,1,0,394725441996,0,1,0,60756037,2,1,1,533927641735,0,1,0,-139141443702,3,2,1,533866885698,0,2,2,121512074,1,-278282887404,5,2,1,394664685959,0,1,1,5452923899151,7,3,1,535434727468] ++ [0,2,5,-422310124527,3,-4703525310,9,2,1,394664685959,0,1,1,121512074,11,3,1,533806129661,0,2,9,-417424331106,3,182268111,13,3,1,394603929922,0,2,9,5452984655188,5,182268111,15,4,1,535373971431,0,3,13,-563080166036,11,-6271367080,7,243024148,23,4]) ++ ([1,623608791692,0,1,7,2429888962670,31,5,1,625176633462,0,2,23,-7839208850,15,-449013310155,39,4,1,511374524633,0,1,7,96240811340,47,5,1,511313768596,0,2,39,303780185,15,120301014175,55,5,1,599548588857,0,2,39,2341714898446,23,120301014175,63,6,1,601116430627] ++ ([0,3,55,-9407050620,47,-538815972186,31,144361217010,95,6,1,202625037338,0,1,31,3115768953780,127,7,1,178564834503,0,2,95,168421419845,63,2957861172868,151,5,1,463463867932,0,1,23,800724618800,159,6,1,465031709702,0,2,151,-9407050620,31,960869542560,183,6,1,439403665097] ++ [0,2,151,144361217010,55,960869542560,191,7,1,440971506867,0,3,183,-10974892390,159,168421419845,63,1121014466320,223,7,1,42480113578,0,2,159,3538320549904,95,1121014466320,255,8,1,18419910743,0,3,223,192481622680,191,3380412768992,127,1281159390080,258,2,1,515507730992,0,1,2,36839821486]))) ++ (([259,3,1,515446974955,0,2,258,182268111,3,55259732229,263,4,1,517014816725,0,2,259,-6271367080,7,73679642972,267,4,1,515386218918,0,2,259,243024148,11,73679642972,271,5,1,516954060688,0,3,267,-7839208850,263,303780185,15,92099553715,279,5,1,605188880949,0,2] ++ [263,2341714898446,23,92099553715,287,6,1,606756722719,0,3,279,-9407050620,271,-538815972186,31,110519464458,295,5,1,492954613890,0,2,263,120301014175,39,92099553715,303,6,1,492893857853,0,3,295,364536222,271,144361217010,47,110519464458,311,6,1,581128678114,0,3,295,2253540834222,279,144361217010]) ++ ([55,110519464458,319,7,1,582696519884,0,4,311,-10974892390,303,-628618634217,287,168421419845,63,128939375201,351,7,1,184205126595,0,2,287,3538320549904,95,128939375201,383,8,1,160144923760,0,3,351,192481622680,319,3380412768992,127,147359285944,407,6,1,445043957189,0,2,279,960869542560,151,110519464458] ++ ([415,7,1,446611798959,0,3,407,-10974892390,287,1121014466320,159,128939375201,439,7,1,420983754354,0,3,407,168421419845,311,1121014466320,183,128939375201,447,8,1,422551596124,0,4,439,-12542734160,415,192481622680,319,1281159390080,191,147359285944,479,8,1,24060202835,0,3,415,3960872146028,351,1281159390080] ++ [223,147359285944,511,9,1,0,0,4,479,216541825515,447,3802964365116,383,1441304313840,255,165779196687]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,258,259,263,267,271,279,287,295,303,311,319,351,383,407,415,439,447,479,511],43,511,-6899449302130,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,394786198033,0,3562771371549,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,258,259,263,267,271,279,287,295,303,311,319,351,383,407,415,439,447,479,511]⟩] [⟨1,394725441996,0,3562710615512,[(0, 60756037)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,259,263,267,271,279,287,295,303,311,319,351,383,407,415,439,447,479,511]⟩]) (HAppend.hAppend [⟨2,533927641735,0,3957946365738,[(0, -139141443702)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,258,259,263,267,271,279,287,295,303,311,319,351,383,407,415,439,447,479,511]⟩] (HAppend.hAppend [⟨3,533866885698,0,3957824853664,[(2, 121512074),(1, -278282887404)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,259,263,267,271,279,287,295,303,311,319,351,383,407,415,439,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,394664685959,0,3423386903699,[(1, 5452923899151)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,263,271,279,287,295,303,311,319,351,383,407,415,439,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,535434727468,0,3962528378974,[(5, -422310124527),(3, -4703525310)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,263,271,279,287,295,303,311,319,351,383,407,415,439,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,394664685959,0,3562589103438,[(1, 121512074)],[9,11,13,15,31,47,63,95,127,159,191,223,255,267,271,287,303,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,533806129661,0,3980013434544,[(9, -417424331106),(3, 182268111)],[11,15,31,47,63,95,127,159,191,223,255,267,271,287,303,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,394603929922,0,3423204635588,[(9, 5452984655188),(5, 182268111)],[13,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,535373971431,0,3986284801624,[(13, -563080166036),(11, -6271367080),(7, 243024148)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,623608791692,0,4480302909099,[(7, 2429888962670)],[23,31,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,625176633462,0,4549160976645,[(23, -7839208850),(15, -449013310155)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,511374524633,0,3866287567634,[(7, 96240811340)],[39,47,55,63,127,183,191,255,295,303,311,319,383,439,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,511313768596,0,3865983787449,[(39, 303780185),(15, 120301014175)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,599548588857,0,4395392709015,[(39, 2341714898446),(23, 120301014175)],[55,63,127,183,191,255,311,319,383,439,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,601116430627,0,4404799759635,[(55, -9407050620),(47, -538815972186),(31, 144361217010)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,202625037338,0,1479275285687,[(31, 3115768953780)],[95,127,223,255,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,178564834503,0,1446938586767,[(95, 168421419845),(63, 2957861172868)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,463463867932,0,3679578290299,[(23, 800724618800)],[151,159,183,191,223,255,407,415,439,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,465031709702,0,3714613385524,[(151, -9407050620),(31, 960869542560)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,439403665097,0,3535217073289,[(151, 144361217010),(55, 960869542560)],[183,191,255,439,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,440971506867,0,3546191965679,[(183, -10974892390),(159, 168421419845),(63, 1121014466320)],[191,255,447,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,42480113578,0,358260819367,[(159, 3538320549904),(95, 1121014466320)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,18419910743,0,165779196687,[(223, 192481622680),(191, 3380412768992),(127, 1281159390080)],[255,511]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,515507730992,0,4307674900043,[(2, 36839821486)],[258,259,263,267,271,279,287,295,303,311,319,351,383,407,415,439,447,479,511]⟩] [⟨25,515446974955,0,4307492631932,[(258, 182268111),(3, 55259732229)],[259,263,267,271,279,287,295,303,311,319,351,383,407,415,439,447,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨26,517014816725,0,4313763999012,[(259, -6271367080),(7, 73679642972)],[263,271,279,287,295,303,311,319,351,383,407,415,439,447,479,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,515386218918,0,4329620456775,[(259, 243024148),(11, 73679642972)],[267,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨28,516954060688,0,4337459665625,[(267, -7839208850),(263, 303780185),(15, 92099553715)],[271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,605188880949,0,4919712593361,[(263, 2341714898446),(23, 92099553715)],[279,287,311,319,351,383,407,415,439,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,606756722719,0,4990138502677,[(279, -9407050620),(271, -538815972186),(31, 110519464458)],[287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨31,492954613890,0,4193462984837,[(263, 120301014175),(39, 92099553715)],[295,303,311,319,383,439,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,492893857853,0,4193098448615,[(295, 364536222),(271, 144361217010),(47, 110519464458)],[303,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨33,581128678114,0,4810742190442,[(295, 2253540834222),(279, 144361217010),(55, 110519464458)],[311,319,383,439,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨34,582696519884,0,4821717082832,[(311, -10974892390),(303, -628618634217),(287, 168421419845),(63, 128939375201)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,184205126595,0,1497701215595,[(287, 3538320549904),(95, 128939375201)],[351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨36,160144923760,0,1441304313840,[(351, 192481622680),(319, 3380412768992),(127, 147359285944)],[383,511]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨37,445043957189,0,3958843050801,[(279, 960869542560),(151, 110519464458)],[407,415,439,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨38,446611798959,0,3995445987796,[(407, -10974892390),(287, 1121014466320),(159, 128939375201)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨39,420983754354,0,3790421630956,[(407, 168421419845),(311, 1121014466320),(183, 128939375201)],[439,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨40,422551596124,0,3802964365116,[(439, -12542734160),(415, 192481622680),(319, 1281159390080),(191, 147359285944)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨41,24060202835,0,216541825515,[(415, 3960872146028),(351, 1281159390080),(223, 147359285944)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨42,0,0,0,[(479, 216541825515),(447, 3802964365116),(383, 1441304313840),(255, 165779196687)],[511]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,258,259,263,267,271,279,287,295,303,311,319,351,383,407,415,439,447,479]⟩
def initial : Sparse.Cells := [(42, 773, 106956088943015),(41, 142, -17829218425382),(40, 294, -985327631929879),(39, 45, -94507093260444),(38, 66, -247927135878052),(37, 12, -28900452538733),(36, 222, -363749829769123),(35, 51, -92454962992668),(34, 132, -665725841280910),(33, 24, -78264110571001),(32, 40, -224595637380826),(31, 9, -51806782829829),(30, 40, -215595696794463),(29, 9, -31477355070213),(28, 20, -120389193120832),(27, 6, -42417889353830),(26, 6, -36999287520700),(25, 3, -21107189859032),(24, 1, -7001750924346),(23, 115, -13991858791320),(22, 25, -7887792235190),(21, 51, -165935288643857),(20, 9, -17428388757339),(19, 14, -49945017741790),(18, 3, -6402481744934),(17, 39, -67347085910985),(16, 11, -19810421321576),(15, 28, -132209413048008),(14, 6, -17224207918795),(13, 11, -56505880705401),(12, 3, -15805600055324),(11, 11, -54083879813156),(10, 3, -8804655601334),(9, 8, -41663600104032),(8, 2, -2892564757662),(7, 3, -21532467496158),(6, 1, -6899267034019),(5, 3, -16094322489344),(4, 1, -1446464646942),(3, 2, -14216140667255),(2, 1, -7038590745832),(1, 1, -6899388546093),(0, 1, -6899449302130)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,90,[]⟩]
def batchB001 : List Choice := [⟨3,65,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩]
def batchB004 : List Choice := [⟨9,23,[]⟩,⟨11,20,[]⟩,⟨13,5,[]⟩,⟨15,10,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,2,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def batchB022 : List Choice := [⟨258,30,[]⟩,⟨259,22,[]⟩,⟨263,4,[]⟩,⟨267,10,[]⟩,⟨271,6,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨295,2,[]⟩,⟨303,1,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,2,[]⟩,⟨383,1,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 batchB022))⟩
end NOTTKernel.R06131

namespace NOTTKernel.R06131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06131

namespace NOTTKernel.R06131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06131

namespace NOTTKernel.R06131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06131

namespace NOTTKernel.R06131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06131

namespace NOTTKernel.R06131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06131

namespace NOTTKernel.R06131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06131

namespace NOTTKernel.R06131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB022 : batchB022.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06131

namespace NOTTKernel.R06131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 passB022))
end NOTTKernel.R06131

namespace NOTTKernel.R06131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,2],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06131
