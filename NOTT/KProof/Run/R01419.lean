import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01419
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,23,23,319],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023908439960,[],[[88627954472600000,4,6,7],[38242823522810000,7,7,8],[23538261394340000000,1,9],[1472847056843000000000,5,8,9],[1465155750712000,13,5,7,8],[23908439960000000,1,0],[23908439960000000,1,1],[23908439960000000,1,2],[23908439960000000,1,3],[23908439960000000,1,4],[23908439960000000,1,5],[23908439960000000,1,6],[23908439960000000,1,7],[23908439960000000,1,8]]⟩
def wire : List Int := ((([10,5,-23258231546298,43,0,0,0,2375343735395,0,0,1,1,0,2372952891399,0,1,0,2390843996,2,1,0,2372952891399,0,1,0,2390843996,3,2,0,2370562047403,0,2,2,4781687992,1,4781687992,5,2,1,2370562047403,0,1,1,4781687992,7,3,1,2368171203407] ++ [0,2,5,7172531988,3,7172531988,9,2,1,2370562047403,0,1,1,4781687992,11,3,1,2432692354264,0,2,9,-186390920583,3,-186390920583,13,3,1,2368171203407,0,2,9,7172531988,5,7172531988,15,4,1,2430301510268,0,3,13,-248521227444,11,9563375984,7,-248521227444,23,4]) ++ ([1,4853673945771,0,1,7,-9942010969456,31,5,1,4915804252632,0,2,23,-310651534305,15,-12427513711820,39,4,1,900624608699,0,1,7,5870186378832,47,5,1,962754915560,0,2,39,-310651534305,15,7337732973540,55,5,1,3386127351063,0,2,39,-12427513711820,23,7337732973540,63,6,1,3448257657924] ++ ([0,3,55,-372781841166,47,-14913016454184,31,8805279568248,75,4,1,1479500814686,0,1,11,3812766158312,79,5,1,1477109970690,0,2,75,11954219980,15,4765957697890,95,6,1,3962612713054,0,2,79,-14913016454184,31,5719149237468,111,6,1,9563375982,0,2,79,8805279568248,47,5719149237468,127,7] ++ [1,2495066118346,0,3,111,-17398519196548,95,10272826162956,63,6672340777046,151,5,1,2363389515417,0,1,23,12451422151770,159,6,1,2425519822278,0,2,151,-372781841166,31,14941706582124,183,6,1,895842920709,0,2,151,8805279568248,55,14941706582124,191,7,1,957973227570,0,3,183,-434912148027,159,10272826162956]))) ++ (([63,17431991012478,223,7,1,1472328282700,0,2,159,6672340777046,95,17431991012478,255,8,1,4781687992,0,3,223,11740372757664,191,7625532316624,127,19922275442832,279,5,1,5729871340370,0,1,23,-4380986972995,287,6,1,5792001647231,0,2,279,-372781841166,31,-5257184367594,311,6,1,4262324745662,0,2] ++ [279,8805279568248,55,-5257184367594,319,7,1,4324455052523,0,3,311,-434912148027,287,10272826162956,63,-6133381762193,351,7,1,4838810107653,0,2,287,6672340777046,95,-6133381762193,383,8,1,3371263512945,0,3,351,11740372757664,319,7625532316624,127,-7009579156792,407,6,1,3239586910016,0,2,279,14941706582124,151,-5257184367594]) ++ ([415,7,1,3301717216877,0,3,407,-434912148027,287,17431991012478,159,-6133381762193,439,7,1,1772040315308,0,3,407,10272826162956,311,17431991012478,183,-6133381762193,447,8,1,1834170622169,0,4,439,-497042454888,415,11740372757664,319,19922275442832,191,-7009579156792,479,8,1,2348525677299,0,3,415,7625532316624,351,19922275442832] ++ ([223,-7009579156792,511,9,1,880979082591,0,4,479,13207919352372,447,8578723856202,383,22412559873186,255,-7885776551391,831,8,1,3443475969932,0,1,319,7047832660728,895,9,1,2490284430354,0,2,831,8578723856202,383,7928811743319,959,9,1,953191539578,0,2,831,22412559873186,447,7928811743319,1023,10,1,0] ++ [0,3,959,9531915395780,895,24902844303540,511,8809790825910]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,831,895,959,1023],43,1023,-23258231546298,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2375343735395,0,14740799666774,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,831,895,959,1023]⟩] [⟨1,2372952891399,0,14738408822778,[(0, 2390843996)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend [⟨2,2372952891399,0,14738408822778,[(0, 2390843996)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,831,895,959,1023]⟩] (HAppend.hAppend [⟨3,2370562047403,0,14733627134786,[(2, 4781687992),(1, 4781687992)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2370562047403,0,14733627134786,[(1, 4781687992)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2368171203407,0,14726454602798,[(5, 7172531988),(3, 7172531988)],[7,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2370562047403,0,15891379546760,[(1, 4781687992)],[9,11,13,15,31,47,63,75,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2432692354264,0,16077770467343,[(9, -186390920583),(3, -186390920583)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2368171203407,0,16256131504367,[(9, 7172531988),(5, 7172531988)],[13,15,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2430301510268,0,16504652731811,[(13, -248521227444),(11, 9563375984),(7, -248521227444)],[15,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,4853673945771,0,29371336163134,[(7, -9942010969456)],[23,31,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4915804252632,0,33764079336223,[(23, -310651534305),(15, -12427513711820)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,900624608699,0,8856268223966,[(7, 5870186378832)],[39,47,55,63,111,127,183,191,255,311,319,383,439,447,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,962754915560,0,9166919758271,[(39, -310651534305),(15, 7337732973540)],[47,63,111,127,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,3386127351063,0,23056341025240,[(39, -12427513711820),(23, 7337732973540)],[55,63,127,183,191,255,311,319,383,439,447,511,831,895,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,3448257657924,0,25981537603621,[(55, -372781841166),(47, -14913016454184),(31, 8805279568248)],[63,127,191,255,319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨16,1479500814686,0,12265004309031,[(11, 3812766158312)],[75,79,95,111,127,223,255,351,383,479,511,895,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,1477109970690,0,12253050089051,[(75, 11954219980),(15, 4765957697890)],[79,95,111,127,223,255,351,383,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,3962612713054,0,30096378044661,[(79, -14913016454184),(31, 5719149237468)],[95,127,223,255,351,383,479,511,895,1023]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,9563375982,0,3447770520803,[(79, 8805279568248),(47, 5719149237468)],[111,127,255,383,511,895,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,2495066118346,0,20846289717351,[(111, -17398519196548),(95, 10272826162956),(63, 6672340777046)],[127,255,383,511,895,1023]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨21,2363389515417,0,16919914011364,[(23, 12451422151770)],[151,159,183,191,223,255,407,415,439,447,479,511,959,1023]⟩] (List.replicate 7 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,2425519822278,0,18822372754099,[(151, -372781841166),(31, 14941706582124)],[159,191,223,255,415,447,479,511,959,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨23,895842920709,0,8114634443116,[(151, 8805279568248),(55, 14941706582124)],[183,191,255,439,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,957973227570,0,8549546591143,[(183, -434912148027),(159, 10272826162956),(63, 17431991012478)],[191,255,447,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,1472328282700,0,12664387032183,[(159, 6672340777046),(95, 17431991012478)],[223,255,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨26,4781687992,0,924014274519,[(223, 11740372757664),(191, 7625532316624),(127, 19922275442832)],[255,511,1023]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,5729871340370,0,42106004972304,[(23, -4380986972995)],[279,287,311,319,351,383,407,415,439,447,479,511,831,895,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨28,5792001647231,0,46560878452254,[(279, -372781841166),(31, -5257184367594)],[287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨29,4262324745662,0,34323463239702,[(279, 8805279568248),(55, -5257184367594)],[311,319,383,439,447,511,831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,4324455052523,0,37310790124944,[(311, -434912148027),(287, 10272826162956),(63, -6133381762193)],[319,383,447,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨31,4838810107653,0,41939985621114,[(287, 6672340777046),(95, -6133381762193)],[351,383,479,511,895,1023]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,3371263512945,0,31222350699096,[(351, 11740372757664),(319, 7625532316624),(127, -7009579156792)],[383,511,895,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨33,3239586910016,0,27164298390180,[(279, 14941706582124),(151, -5257184367594)],[407,415,439,447,479,511,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨34,3301717216877,0,29128887439776,[(407, -434912148027),(287, 17431991012478),(159, -6133381762193)],[415,447,479,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨35,1772040315308,0,16891472227224,[(407, 10272826162956),(311, 17431991012478),(183, -6133381762193)],[439,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨36,1834170622169,0,17388514682112,[(439, -497042454888),(415, 11740372757664),(319, 19922275442832),(191, -7009579156792)],[447,511,959,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨37,2348525677299,0,22017710178282,[(415, 7625532316624),(351, 19922275442832),(223, -7009579156792)],[479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨38,880979082591,0,8809790825910,[(479, 13207919352372),(447, 8578723856202),(383, 22412559873186),(255, -7885776551391)],[511,1023]⟩] (HAppend.hAppend (List.replicate 319 (default : Site)) [⟨39,3443475969932,0,31944475268966,[(319, 7047832660728)],[831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨40,2490284430354,0,24902844303540,[(831, 8578723856202),(383, 7928811743319)],[895,1023]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨41,953191539578,0,9531915395780,[(831, 22412559873186),(447, 7928811743319)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨42,0,0,0,[(959, 9531915395780),(895, 24902844303540),(511, 8809790825910)],[1023]⟩])))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,831,895,959]⟩
def initial : Sparse.Cells := [(42, 1005, 2856853516390448),(41, 211, -1341595336905100),(40, 210, -4001720901095448),(39, 51, -1322591679972559),(38, 584, -4185579540193424),(37, 106, -1917091655974157),(36, 160, -2430654089396067),(35, 24, -380387610539415),(34, 34, -836201391533166),(33, 6, -145850512530753),(32, 159, -4377325204976912),(31, 36, -1298069329183801),(30, 51, -1682031145669687),(29, 9, -284776055655783),(28, 14, -559303481719717),(27, 3, -112700653274319),(26, 159, -542902406355445),(25, 36, -506946100319846),(24, 51, -577825107085103),(23, 9, -113085482583180),(22, 14, -286618453898524),(21, 3, -62203425900024),(20, 72, -1704090598258128),(19, 22, -230784397799986),(18, 22, -697244219574482),(17, 11, -208456225312240),(16, 3, -58874051329743),(15, 28, -806122275901924),(14, 6, -166948134880644),(13, 11, -182096889350622),(12, 3, -52121100310470),(11, 11, -387655454878366),(10, 3, -99557692355334),(9, 8, -187745698225557),(8, 2, -46487772964644),(7, 3, -70312349804679),(6, 1, -23251059014310),(5, 3, -69731659446966),(4, 1, -23251059014310),(3, 2, -46502118028620),(2, 1, -23255840702302),(1, 1, -23255840702302),(0, 1, -23258231546298)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,62,[]⟩]
def batchB001 : List Choice := [⟨7,42,[]⟩,⟨9,48,[]⟩]
def batchB003 : List Choice := [⟨11,31,[]⟩,⟨13,26,[]⟩,⟨15,20,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩]
def batchB008 : List Choice := [⟨39,37,[]⟩,⟨47,13,[]⟩,⟨55,11,[]⟩,⟨63,4,[]⟩,⟨75,15,[]⟩]
def batchB013 : List Choice := [⟨79,11,[]⟩,⟨95,4,[]⟩,⟨111,6,[]⟩,⟨127,2,[]⟩,⟨151,11,[]⟩,⟨159,6,[]⟩,⟨183,8,[]⟩,⟨191,4,[]⟩,⟨223,2,[]⟩,⟨255,1,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨831,0,[]⟩,⟨895,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB008 batchB013)))⟩
end NOTTKernel.R01419

namespace NOTTKernel.R01419
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01419

namespace NOTTKernel.R01419
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01419

namespace NOTTKernel.R01419
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01419

namespace NOTTKernel.R01419
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01419

namespace NOTTKernel.R01419
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01419

namespace NOTTKernel.R01419
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01419

namespace NOTTKernel.R01419
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01419

namespace NOTTKernel.R01419
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01419

namespace NOTTKernel.R01419
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB008 passB013)))
end NOTTKernel.R01419

namespace NOTTKernel.R01419
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,23,23,319],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01419
