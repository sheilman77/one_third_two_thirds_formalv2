import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,23,23,383],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019568274899,[],[[111815249775400000,4,6,7],[38058299835390000,7,7,8],[23902968604110000000,1,9],[1417489950618000000000,5,8,9],[1270187535167000,13,5,7,8],[19568274900000000,1,0],[19568274900000000,1,1],[19568274900000000,1,2],[19568274900000000,1,3],[19568274900000000,1,4],[19568274900000000,1,5],[19568274900000000,1,6],[19568274900000000,1,7],[19568274900000000,1,8]]⟩
def wire : List Int := ((([10,5,-23829721473935,41,0,0,0,2407908307819,0,0,1,1,0,2405951480329,0,1,0,1956827490,2,1,0,2405951480329,0,1,0,1956827490,3,2,0,2403994652839,0,2,2,3913654980,1,3913654980,5,2,1,2403994652839,0,1,1,3913654980,7,3,1,2402037825349] ++ [0,2,5,5870482470,3,5870482470,9,2,1,2403994652839,0,1,1,3913654980,11,3,1,2483439327186,0,2,9,-238334023041,3,-238334023041,13,3,1,2402037825349,0,2,9,5870482470,5,5870482470,15,4,1,2481482499696,0,3,13,-317778697388,11,7827309960,7,-317778697388,23,4]) ++ ([1,4844911492723,0,1,7,-9771494669496,31,5,1,4924356167070,0,2,23,-397223371735,15,-12214368336870,39,4,1,1129893462692,0,1,7,5088577450628,47,5,1,1209338137039,0,2,39,-397223371735,15,6360721813285,55,5,1,3572767130066,0,2,39,-12214368336870,23,6360721813285,63,6,1,3652211804413] ++ [0,3,55,-476668046082,47,-14657242004244,31,7632866175942,75,4,1,1281928500106,0,1,11,4806043308320,79,5,1,1279971672616,0,2,75,9784137450,15,6007554135400,95,6,1,3722845339990,0,2,79,-14657242004244,31,7209064962480,111,6,1,7827309959,0,2,79,7632866175942,47,7209064962480,127,7])) ++ (([1,2450700977333,0,3,111,-17100115671618,95,8905010538599,63,8410575789560,151,5,1,2398124170370,0,1,23,12233936611765,159,6,1,2477568844717,0,2,151,-476668046082,31,14680723934118,183,6,1,1125979807713,0,2,151,7632866175942,55,14680723934118,191,7,1,1205424482060,0,3,183,-556112720429,159,8905010538599] ++ [63,17127511256471,223,7,1,1276058017637,0,2,159,8410575789560,95,17127511256471,255,8,1,3913654980,0,3,223,10177154901256,191,9612086616640,127,19574298578824,279,5,1,5813804747536,0,1,23,-4844466274065,287,6,1,5893249421883,0,2,279,-476668046082,31,-5813359528878,311,6,1,4541660384879,0,2]) ++ ([279,7632866175942,55,-5813359528878,319,7,1,4621105059226,0,3,311,-556112720429,287,8905010538599,63,-6782252783691,351,7,1,4691738594803,0,2,287,8410575789560,95,-6782252783691,383,8,1,3419594232146,0,3,351,10177154901256,319,9612086616640,127,-7751146038504,407,6,1,3367017425183,0,2,279,14680723934118,151,-5813359528878] ++ ([415,7,1,3446462099530,0,3,407,-556112720429,287,17127511256471,159,-6782252783691,439,7,1,2094873062526,0,3,407,8905010538599,311,17127511256471,183,-6782252783691,447,8,1,2174317736873,0,4,439,-635557394776,415,10177154901256,319,19574298578824,191,-7751146038504,479,8,1,2244951272450,0,3,415,9612086616640,351,19574298578824] ++ [223,-7751146038504,511,9,1,972806909793,0,4,479,11449299263913,447,10813597443720,383,22021085901177,255,-8720039293317,895,9,1,2446787322353,0,1,383,8755262188137,1023,10,1,0,0,2,895,24467873223530,511,9728069097930]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,895,1023],41,1023,-23829721473935,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2407908307819,0,15394372718132,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,895,1023]⟩] [⟨1,2405951480329,0,15392415890642,[(0, 1956827490)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,895,1023]⟩]) (HAppend.hAppend [⟨2,2405951480329,0,15392415890642,[(0, 1956827490)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,895,1023]⟩] [⟨3,2403994652839,0,15388502235662,[(2, 3913654980),(1, 3913654980)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2403994652839,0,15388502235662,[(1, 3913654980)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2402037825349,0,15382631753192,[(5, 5870482470),(3, 5870482470)],[7,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,895,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2403994652839,0,15692572310490,[(1, 3913654980)],[9,11,13,15,31,47,63,75,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2483439327186,0,15930906333531,[(9, -238334023041),(3, -238334023041)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2402037825349,0,16734220790196,[(9, 5870482470),(5, 5870482470)],[13,15,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2481482499696,0,17051999487584,[(13, -317778697388),(11, 7827309960),(7, -317778697388)],[15,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4844911492723,0,29930806488531,[(7, -9771494669496)],[23,31,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,895,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,4924356167070,0,34205850893970,[(23, -397223371735),(15, -12214368336870)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,1129893462692,0,10294054302564,[(7, 5088577450628)],[39,47,55,63,111,127,183,191,255,311,319,383,439,447,511,895,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1209338137039,0,10691277674299,[(39, -397223371735),(15, 6360721813285)],[47,63,111,127,191,255,319,383,447,511,895,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3572767130066,0,24744727634942,[(39, -12214368336870),(23, 6360721813285)],[55,63,127,183,191,255,311,319,383,439,447,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,3652211804413,0,27747627677724,[(55, -476668046082),(47, -14657242004244),(31, 7632866175942)],[63,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 11 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,1281928500106,0,11124863025211,[(11, 4806043308320)],[75,79,95,111,127,223,255,351,383,479,511,895,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨17,1279971672616,0,11115078887761,[(75, 9784137450),(15, 6007554135400)],[79,95,111,127,223,255,351,383,479,511,895,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,3722845339990,0,28312695962340,[(79, -14657242004244),(31, 7209064962480)],[95,127,223,255,351,383,479,511,895,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,7827309959,0,3482212711819,[(79, 7632866175942),(47, 7209064962480)],[111,127,255,383,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,2450700977333,0,20582328383437,[(111, -17100115671618),(95, 8905010538599),(63, 8410575789560)],[127,255,383,511,895,1023]⟩] (List.replicate 23 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,2398124170370,0,17696869876766,[(23, 12233936611765)],[151,159,183,191,223,255,407,415,439,447,479,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,2477568844717,0,19525126959852,[(151, -476668046082),(31, 14680723934118)],[159,191,223,255,415,447,479,511,1023]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1125979807713,0,10064003700824,[(151, 7632866175942),(55, 14680723934118)],[183,191,255,439,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,1205424482060,0,10620116421253,[(183, -556112720429),(159, 8905010538599),(63, 17127511256471)],[191,255,447,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,1276058017637,0,11185184705869,[(159, 8410575789560),(95, 17127511256471)],[223,255,479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,3913654980,0,1008029804613,[(223, 10177154901256),(191, 9612086616640),(127, 19574298578824)],[255,511,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨27,5813804747536,0,43491843619591,[(23, -4844466274065)],[279,287,311,319,351,383,407,415,439,447,479,511,895,1023]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨28,5893249421883,0,47846332699377,[(279, -476668046082),(31, -5813359528878)],[287,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨29,4541660384879,0,37033620403345,[(279, 7632866175942),(55, -5813359528878)],[311,319,383,439,447,511,895,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,4621105059226,0,40115965120474,[(311, -556112720429),(287, 8905010538599),(63, -6782252783691)],[319,383,447,511,895,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,4691738594803,0,40751666940667,[(287, 8410575789560),(95, -6782252783691)],[351,383,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨32,3419594232146,0,31749154999107,[(351, 10177154901256),(319, 9612086616640),(127, -7751146038504)],[383,511,895,1023]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨33,3367017425183,0,28811119685473,[(279, 14680723934118),(151, -5813359528878)],[407,415,439,447,479,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨34,3446462099530,0,30718821442906,[(407, -556112720429),(287, 17127511256471),(159, -6782252783691)],[415,447,479,511,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨35,2094873062526,0,19906109146874,[(407, 8905010538599),(311, 17127511256471),(183, -6782252783691)],[439,447,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨36,2174317736873,0,20541666541650,[(439, -635557394776),(415, 10177154901256),(319, 19574298578824),(191, -7751146038504)],[447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨37,2244951272450,0,21177368361843,[(415, 9612086616640),(351, 19574298578824),(223, -7751146038504)],[479,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨38,972806909793,0,9728069097930,[(479, 11449299263913),(447, 10813597443720),(383, 22021085901177),(255, -8720039293317)],[511,1023]⟩] (List.replicate 383 (default : Site))) (HAppend.hAppend [⟨39,2446787322353,0,24467873223530,[(383, 8755262188137)],[895,1023]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨40,0,0,0,[(895, 24467873223530),(511, 9728069097930)],[1023]⟩])))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,895]⟩
def initial : Sparse.Cells := [(40, 743, 1732582983514153),(39, 159, -3089616995545173),(38, 584, -4749384216673064),(37, 106, -1889110420776132),(36, 160, -2845994329990812),(35, 24, -435631162488924),(34, 34, -880990667404860),(33, 6, -152766346842126),(32, 159, -4481703683458956),(31, 36, -1281624562711281),(30, 51, -1791733199065938),(29, 9, -301800957284439),(28, 14, -573195694804763),(27, 3, -115301824357668),(26, 159, -591243506066882),(25, 36, -478939627077271),(24, 51, -671389969755490),(23, 9, -127601247848973),(22, 14, -296525568054317),(21, 3, -64066615700178),(20, 72, -1706857400803305),(19, 22, -238595240175498),(18, 22, -676967367719156),(17, 11, -202520508768561),(16, 3, -57768425118558),(15, 28, -846498602089913),(14, 6, -174517574281329),(13, 11, -199335973929579),(12, 3, -56188209175101),(11, 11, -392516911491191),(10, 3, -100768425535473),(9, 8, -192841869145553),(8, 2, -47635961017990),(7, 3, -72186555043518),(6, 1, -23823850991465),(5, 3, -71453941526985),(4, 1, -23823850991465),(3, 2, -47647701982930),(2, 1, -23827764646445),(1, 1, -23827764646445),(0, 1, -23829721473935)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,60,[]⟩]
def batchB001 : List Choice := [⟨7,40,[]⟩]
def batchB002 : List Choice := [⟨9,56,[]⟩,⟨11,33,[]⟩]
def batchB004 : List Choice := [⟨13,26,[]⟩,⟨15,20,[]⟩,⟨23,4,[]⟩,⟨31,8,[]⟩,⟨39,20,[]⟩,⟨47,11,[]⟩]
def batchB010 : List Choice := [⟨55,6,[]⟩,⟨63,4,[]⟩,⟨75,19,[]⟩,⟨79,11,[]⟩,⟨95,4,[]⟩,⟨111,6,[]⟩,⟨127,2,[]⟩,⟨151,9,[]⟩,⟨159,4,[]⟩,⟨183,8,[]⟩,⟨191,4,[]⟩,⟨223,2,[]⟩,⟨255,1,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩]
def batchB026 : List Choice := [⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨895,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB004 (HAppend.hAppend batchB010 batchB026)))⟩
end NOTTKernel.R01421

namespace NOTTKernel.R01421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01421

namespace NOTTKernel.R01421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01421

namespace NOTTKernel.R01421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01421

namespace NOTTKernel.R01421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01421

namespace NOTTKernel.R01421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01421

namespace NOTTKernel.R01421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01421

namespace NOTTKernel.R01421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01421

namespace NOTTKernel.R01421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01421

namespace NOTTKernel.R01421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB026 : batchB026.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01421

namespace NOTTKernel.R01421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB004 (Sparse.both passB010 passB026)))
end NOTTKernel.R01421

namespace NOTTKernel.R01421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,23,23,383],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01421
