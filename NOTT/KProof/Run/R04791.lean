import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,23,351],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036779873121,[],[[70602386581900000,4,6,7],[37965294561490000,7,7,8],[22167762704110000000,1,9],[1583431173050000000000,5,8,9],[1700917221884000,13,5,7,8],[36779873120000000,1,0],[36779873120000000,1,1],[36779873120000000,1,2],[36779873120000000,1,3],[36779873120000000,1,4],[36779873120000000,1,5],[36779873120000000,1,6],[36779873120000000,1,7],[36779873120000000,1,8]]⟩
def wire : List Int := ((([10,2,-21532648324929,42,0,0,0,2249878156217,0,0,1,1,0,2246200168905,0,1,0,3677987312,2,1,1,2246200168905,0,1,0,3677987312,3,2,1,2242522181593,0,2,2,7355974624,1,7355974624,5,2,1,2242522181593,0,1,1,7355974624,7,3,1,2238844194281] ++ [0,2,5,11033961936,3,11033961936,9,2,1,2242522181593,0,1,1,7355974624,11,3,1,2238844194281,0,2,9,11033961936,3,11033961936,13,3,1,2238844194281,0,2,9,11033961936,5,11033961936,15,4,1,2235166206969,0,3,13,14711949248,11,14711949248,7,14711949248,23,4]) ++ ([1,4813623313777,0,1,7,-10299116477984,31,5,1,4861343863897,0,2,23,-238602750600,15,-13130888284640,35,3,1,537926972397,0,1,3,5113785627588,39,4,1,534248985085,0,2,35,14711949248,7,6818380836784,43,4,1,534248985085,0,2,35,14711949248,11,6818380836784,47,5,1,530570997773] ++ [0,3,43,18389936560,39,18389936560,15,8522976045980,55,5,1,3109028104581,0,2,39,-12873895597480,23,8522976045980,63,6,1,3156748654701,0,3,55,-286323300720,47,-15757065941568,31,10227571255176,87,5,1,4052522923215,0,1,23,3805501952810,95,6,1,4100243473335,0,2,87,-286323300720,31,4566602343372])) ++ (([119,6,1,2347927714019,0,2,87,10227571255176,55,4566602343372,127,7,1,2395648264139,0,3,119,-334043850840,95,11932166464372,63,5327702733934,159,6,1,2473051574382,0,1,31,14329753737090,191,7,1,768456365186,0,2,159,11932166464372,63,16718046026605,223,7,1,1711951183820,0,2,159,5327702733934] ++ [95,16718046026605,255,8,1,7355974624,0,3,223,13636761673568,191,6088803124496,127,19106338316120,279,5,1,5439612436514,0,1,23,-3129945613685,287,6,1,5487332986634,0,2,279,-286323300720,31,-3755934736422,311,6,1,3735017227318,0,2,279,10227571255176,55,-3755934736422,319,7,1,3782737777438,0,3]) ++ ([311,-334043850840,287,11932166464372,63,-4381923859159,343,6,1,4678512045952,0,2,279,4566602343372,87,-3755934736422,351,7,1,4726232596072,0,3,343,-334043850840,287,5327702733934,95,-4381923859159,375,7,1,2973916836756,0,3,343,11932166464372,311,5327702733934,119,-4381923859159,383,8,1,3021637386876,0,4,375,-381764400960] ++ ([351,13636761673568,319,6088803124496,127,-5007912981896,415,7,1,3099040697119,0,2,287,16718046026605,159,-4381923859159,447,8,1,1394445487923,0,3,415,13636761673568,319,19106338316120,191,-5007912981896,479,8,1,2337940306557,0,3,415,6088803124496,351,19106338316120,223,-5007912981896,511,9,1,633345097361,0,4,479,15341356882764] ++ [447,6849903515058,383,21494630605635,255,-5633902104633,863,8,1,4092887498711,0,1,351,5066760778888,895,9,1,2388292289515,0,2,863,15341356882764,383,5700105876249,991,9,1,1704595209196,0,2,863,21494630605635,479,5700105876249,1023,10,1,0,0,3,991,17045952091960,895,23882922895150,511,6333450973610]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,863,895,991,1023],42,1023,-21532648324929,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2249878156217,0,12907253553842,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,863,895,991,1023]⟩] [⟨1,2246200168905,0,12903575566530,[(0, 3677987312)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,863,895,991,1023]⟩]) (HAppend.hAppend [⟨2,2246200168905,0,12903575566530,[(0, 3677987312)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,863,895,991,1023]⟩] (HAppend.hAppend [⟨3,2242522181593,0,12896219591906,[(2, 7355974624),(1, 7355974624)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,863,895,991,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2242522181593,0,14597136813790,[(1, 7355974624)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,863,895,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2238844194281,0,14586102851854,[(5, 11033961936),(3, 11033961936)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,863,895,991,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2242522181593,0,14597136813790,[(1, 7355974624)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2238844194281,0,14586102851854,[(9, 11033961936),(3, 11033961936)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2238844194281,0,16287020073738,[(9, 11033961936),(5, 11033961936)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2235166206969,0,16272308124490,[(13, 14711949248),(11, 14711949248),(7, 14711949248)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,4813623313777,0,31743050765338,[(7, -10299116477984)],[23,31,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,863,895,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4861343863897,0,33050272194935,[(23, -238602750600),(15, -13130888284640)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,863,895,991,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,537926972397,0,7782433964318,[(3, 5113785627588)],[35,39,43,47,55,63,119,127,191,255,311,319,375,383,447,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,534248985085,0,7767722015070,[(35, 14711949248),(7, 6818380836784)],[39,47,55,63,119,127,191,255,311,319,375,383,447,511,895,1023]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,534248985085,0,7767722015070,[(35, 14711949248),(11, 6818380836784)],[43,47,63,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,530570997773,0,7749332078510,[(43, 18389936560),(39, 18389936560),(15, 8522976045980)],[47,63,127,191,255,319,383,447,511,895,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3109028104581,0,23220074719358,[(39, -12873895597480),(23, 8522976045980)],[55,63,119,127,191,255,311,319,375,383,447,511,895,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3156748654701,0,23506398020078,[(55, -286323300720),(47, -15757065941568),(31, 10227571255176)],[63,127,191,255,319,383,447,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,4052522923215,0,29699414589433,[(23, 3805501952810)],[87,95,119,127,223,255,343,351,375,383,479,511,863,895,991,1023]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4100243473335,0,31054356569150,[(87, -286323300720),(31, 4566602343372)],[95,127,223,255,351,383,479,511,863,895,991,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,2347927714019,0,19471843334257,[(87, 10227571255176),(55, 4566602343372)],[119,127,255,375,383,511,895,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2395648264139,0,19805887185097,[(119, -334043850840),(95, 11932166464372),(63, 5327702733934)],[127,255,383,511,895,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2473051574382,0,18720518457845,[(31, 14329753737090)],[159,191,223,255,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,768456365186,0,6788351993473,[(159, 11932166464372),(63, 16718046026605)],[191,255,447,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1711951183820,0,14336310542545,[(159, 5327702733934),(95, 16718046026605)],[223,255,479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,7355974624,0,699548868977,[(223, 13636761673568),(191, 6088803124496),(127, 19106338316120)],[255,511,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,5439612436514,0,42183220209124,[(23, -3129945613685)],[279,287,311,319,343,351,375,383,415,447,479,511,863,895,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,5487332986634,0,43538162188841,[(279, -286323300720),(31, -3755934736422)],[287,319,351,383,415,447,479,511,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨28,3735017227318,0,31955648953948,[(279, 10227571255176),(55, -3755934736422)],[311,319,375,383,447,511,895,1023]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨29,3782737777438,0,32289692804788,[(311, -334043850840),(287, 11932166464372),(63, -4381923859159)],[319,383,447,511,895,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨30,4678512045952,0,39378483642657,[(279, 4566602343372),(87, -3755934736422)],[343,351,375,383,479,511,863,895,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,4726232596072,0,40781146172494,[(343, -334043850840),(287, 5327702733934),(95, -4381923859159)],[351,383,479,511,863,895,991,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨32,2973916836756,0,27446317178285,[(343, 11932166464372),(311, 5327702733934),(119, -4381923859159)],[375,383,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨33,3021637386876,0,27828081579245,[(375, -381764400960),(351, 13636761673568),(319, 6088803124496),(127, -5007912981896)],[383,511,895,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨34,3099040697119,0,26820116162236,[(287, 16718046026605),(159, -4381923859159)],[415,447,479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨35,1394445487923,0,13183354488668,[(415, 13636761673568),(319, 19106338316120),(191, -5007912981896)],[447,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨36,2337940306557,0,21674807856374,[(415, 6088803124496),(351, 19106338316120),(223, -5007912981896)],[479,511,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨37,633345097361,0,6333450973610,[(479, 15341356882764),(447, 6849903515058),(383, 21494630605635),(255, -5633902104633)],[511,1023]⟩]) (HAppend.hAppend (List.replicate 351 (default : Site)) (HAppend.hAppend [⟨38,4092887498711,0,38540582697595,[(351, 5066760778888)],[863,895,991,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨39,2388292289515,0,23882922895150,[(863, 15341356882764),(383, 5700105876249)],[895,1023]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨40,1704595209196,0,17045952091960,[(863, 21494630605635),(479, 5700105876249)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨41,0,0,0,[(991, 17045952091960),(895, 23882922895150),(511, 6333450973610)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,863,895,991]⟩
def initial : Sparse.Cells := [(41, 878, 3833904526175110),(40, 118, -1028196288411542),(39, 220, -3719074848536722),(38, 34, -930843015757790),(37, 540, -2104553246410306),(36, 84, -1306979606850258),(35, 135, -1594575515530021),(34, 25, -549832312012299),(33, 186, -4370057659775222),(32, 28, -647568632400911),(31, 34, -1103112882239982),(30, 6, -186399509436021),(29, 62, -1849174450754729),(28, 11, -315276164355742),(27, 14, -520152132261495),(26, 3, -104818927478178),(25, 135, -283775925462466),(24, 25, -330672168911057),(23, 48, -480700947070625),(22, 11, -215531661672525),(21, 62, -1290177376895232),(20, 11, -227889525017905),(19, 14, -407797881684276),(18, 3, -84012584778693),(17, 37, -1014990819490577),(16, 8, -211092472751716),(15, 18, -257324904411298),(14, 5, -76862832265133),(13, 5, -76862832265133),(12, 2, -32815657470810),(11, 11, -373158952780515),(10, 3, -95429090637123),(9, 8, -171966947614472),(8, 2, -43021160802114),(7, 3, -64531741203171),(6, 1, -21521614362993),(5, 3, -64531741203171),(4, 1, -21521614362993),(3, 2, -43043228725986),(2, 1, -21528970337617),(1, 1, -21528970337617),(0, 1, -21532648324929)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,65,[]⟩]
def batchB001 : List Choice := [⟨3,51,[]⟩,⟨5,24,[]⟩,⟨7,16,[]⟩]
def batchB004 : List Choice := [⟨9,24,[]⟩,⟨11,16,[]⟩,⟨13,9,[]⟩,⟨15,8,[]⟩,⟨23,0,[]⟩,⟨31,4,[]⟩]
def batchB010 : List Choice := [⟨35,57,[]⟩,⟨39,18,[]⟩,⟨43,17,[]⟩]
def batchB013 : List Choice := [⟨47,7,[]⟩,⟨55,8,[]⟩,⟨63,6,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,3,[]⟩,⟨127,2,[]⟩,⟨159,6,[]⟩,⟨191,4,[]⟩,⟨223,2,[]⟩,⟨255,1,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨375,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨863,0,[]⟩,⟨895,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 (HAppend.hAppend batchB010 batchB013)))⟩
end NOTTKernel.R04791

namespace NOTTKernel.R04791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04791

namespace NOTTKernel.R04791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04791

namespace NOTTKernel.R04791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04791

namespace NOTTKernel.R04791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04791

namespace NOTTKernel.R04791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04791

namespace NOTTKernel.R04791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04791

namespace NOTTKernel.R04791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04791

namespace NOTTKernel.R04791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04791

namespace NOTTKernel.R04791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 (Sparse.both passB010 passB013)))
end NOTTKernel.R04791

namespace NOTTKernel.R04791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,23,351],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04791
