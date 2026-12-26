import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,23,511],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031172208260,[],[[152758143238900000,3,3,4,3],[195515253745900000,4,6,7],[31822033479490000,7,7,8],[16835579874690000000,1,9],[1501762581306000000000,5,8,9],[152859334254000,13,5,7,8],[31172208260000000,1,0],[31172208260000000,1,1],[31172208260000000,1,2],[31172208260000000,1,3],[31172208260000000,1,4],[31172208260000000,1,5],[31172208260000000,1,6],[31172208260000000,1,7],[31172208260000000,1,8]]⟩
def wire : List Int := ((([10,2,-16599966792507,39,0,0,0,1711612974899,0,0,1,1,0,1850560827286,0,1,0,-138947852387,2,1,1,1708495754073,0,1,0,3117220826,3,2,1,1847443606460,0,2,2,-277895704774,1,6234441652,5,2,1,1847443606460,0,1,1,6234441652,7,3,1,1844326385634] ++ [0,2,5,9351662478,3,9351662478,9,2,1,177797100859,0,1,1,3345527452854,11,3,1,174679880033,0,2,9,9351662478,3,5018291179281,13,3,1,174679880033,0,2,9,9351662478,5,5018291179281,15,4,1,171562659207,0,3,13,12468883304,11,12468883304,7,6691054905708,23,4]) ++ ([1,5803824925364,0,1,7,-15837994158920,31,5,1,4273396303665,0,2,23,7652143108495,15,-20509168222290,35,3,1,1691467051380,0,1,3,467929665240,39,4,1,1688349830554,0,2,35,12468883304,7,623906220320,43,4,1,18703324953,0,2,35,6691054905708,11,623906220320,47,5,1,15586104127] ++ [0,3,43,15586104130,39,8363818632135,15,779882775400,55,5,1,5647848370284,0,2,39,-19797492698650,23,779882775400,63,6,1,4117419748585,0,3,55,9182571730194,47,-24611001866748,31,935859330480,87,5,1,3703220062352,0,1,23,10503024315060,95,6,1,2172791440653,0,2,87,9182571730194,31,12603629178072])) ++ (([119,6,1,3547243507272,0,2,87,935859330480,55,12603629178072,127,7,1,2016814885573,0,3,119,10713000351893,95,1091835885560,63,14704234041084,159,6,1,2262815859744,0,1,31,12063482663526,191,7,1,2106839304664,0,2,159,1091835885560,63,14074063107447,223,7,1,162210996732,0,2,159,14704234041084] ++ [95,14074063107447,255,8,1,6234441652,0,3,223,1247812440640,191,16804838904096,127,16084643551368,279,5,1,5979385889875,0,1,23,-877804822555,287,6,1,4448957268176,0,2,279,9182571730194,31,-1053365787066,311,6,1,5823409334795,0,2,279,935859330480,55,-1053365787066,319,7,1,4292980713096,0,3]) ++ ([311,10713000351893,287,1091835885560,63,-1228926751577,343,6,1,3878781026863,0,2,279,12603629178072,87,-1053365787066,351,7,1,2348352405164,0,3,343,10713000351893,287,14704234041084,95,-1228926751577,375,7,1,3722804471783,0,3,343,1091835885560,311,14704234041084,119,-1228926751577,383,8,1,2192375850084,0,4,375,12243428973592] ++ ([351,1247812440640,319,16804838904096,127,-1404487716088,415,7,1,2438376824255,0,2,287,14074063107447,159,-1228926751577,447,8,1,2282400269175,0,3,415,1247812440640,319,16084643551368,191,-1404487716088,479,8,1,337771961243,0,3,415,16804838904096,351,16084643551368,223,-1404487716088,511,9,1,181795406163,0,4,479,1403788995720] ++ [447,18905443767108,383,18095223995289,255,-1580048680599,1023,10,1,0,0,1,511,1817954061630]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,1023],39,1023,-16599966792507,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1711612974899,0,10271204694130,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,1023]⟩] [⟨1,1850560827286,0,10410152546517,[(0, -138947852387)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,1023]⟩]) (HAppend.hAppend [⟨2,1708495754073,0,11795668905692,[(0, 3117220826)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,1023]⟩] [⟨3,1847443606460,0,12073564610466,[(2, -277895704774),(1, 6234441652)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1847443606460,0,12226423944720,[(1, 6234441652)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1844326385634,0,13886718787843,[(5, 9351662478),(3, 9351662478)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,177797100859,0,7064625093663,[(1, 3345527452854)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,174679880033,0,7055273431185,[(9, 9351662478),(3, 5018291179281)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,174679880033,0,7208132765439,[(9, 9351662478),(5, 5018291179281)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,171562659207,0,7195663882135,[(13, 12468883304),(11, 12468883304),(7, 6691054905708)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5803824925364,0,35245376974372,[(7, -15837994158920)],[23,31,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4273396303665,0,28163410107190,[(23, 7652143108495),(15, -20509168222290)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1691467051380,0,13122422116573,[(3, 467929665240)],[35,39,43,47,55,63,119,127,191,255,311,319,375,383,447,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1688349830554,0,14779599738870,[(35, 12468883304),(7, 623906220320)],[39,47,55,63,119,127,191,255,311,319,375,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,18703324953,0,6431367210865,[(35, 6691054905708),(11, 623906220320)],[43,47,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,15586104127,0,6415781106735,[(43, 15586104130),(39, 8363818632135),(15, 779882775400)],[47,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,5647848370284,0,39639178462364,[(39, -19797492698650),(23, 779882775400)],[55,63,119,127,191,255,311,319,375,383,447,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,4117419748585,0,31026782973483,[(55, 9182571730194),(47, -24611001866748),(31, 935859330480)],[63,127,191,255,319,383,447,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,3703220062352,0,24742352659312,[(23, 10503024315060)],[87,95,119,127,223,255,343,351,375,383,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,2172791440653,0,15559780929118,[(87, 9182571730194),(31, 12603629178072)],[95,127,223,255,351,383,479,511,1023]⟩] (List.replicate 23 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3547243507272,0,27035549284292,[(87, 935859330480),(55, 12603629178072)],[119,127,255,375,383,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,2016814885573,0,16322548932399,[(119, 10713000351893),(95, 1091835885560),(63, 14704234041084)],[127,255,383,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,2262815859744,0,16189951862755,[(31, 12063482663526)],[159,191,223,255,415,447,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,2106839304664,0,17042744285127,[(159, 1091835885560),(63, 14074063107447)],[191,255,447,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,162210996732,0,1485717821671,[(159, 14704234041084),(95, 14074063107447)],[223,255,479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,6234441652,0,237905381031,[(223, 1247812440640),(191, 16804838904096),(127, 16084643551368)],[255,511,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,5979385889875,0,42623016138683,[(23, -877804822555)],[279,287,311,319,343,351,375,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,4448957268176,0,34010620649802,[(279, 9182571730194),(31, -1053365787066)],[287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨28,5823409334795,0,46860841071595,[(279, 935859330480),(55, -1053365787066)],[311,319,375,383,447,511,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨29,4292980713096,0,36718016961015,[(311, 10713000351893),(287, 1091835885560),(63, -1228926751577)],[319,383,447,511,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨30,3878781026863,0,30019386960611,[(279, 12603629178072),(87, -1053365787066)],[343,351,375,383,479,511,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨31,2348352405164,0,19306386608718,[(343, 10713000351893),(287, 14704234041084),(95, -1228926751577)],[351,383,479,511,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨32,3722804471783,0,32156607030511,[(343, 1091835885560),(311, 14704234041084),(119, -1228926751577)],[375,383,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨33,2192375850084,0,19913178056919,[(375, 12243428973592),(351, 1247812440640),(319, 16804838904096),(127, -1404487716088)],[383,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,2438376824255,0,20026581961446,[(287, 14074063107447),(159, -1228926751577)],[415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨35,2282400269175,0,20723397828738,[(415, 1247812440640),(319, 16084643551368),(191, -1404487716088)],[447,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨36,337771961243,0,3221743057350,[(415, 16804838904096),(351, 16084643551368),(223, -1404487716088)],[479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨37,181795406163,0,1817954061630,[(479, 1403788995720),(447, 18905443767108),(383, 18095223995289),(255, -1580048680599)],[511,1023]⟩] (HAppend.hAppend (List.replicate 511 (default : Site)) [⟨38,0,0,0,[(511, 1817954061630)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,279,287,311,319,343,351,375,383,415,447,479,511]⟩
def initial : Sparse.Cells := [(38, 540, 2010855999001814),(37, 540, 1029160805721614),(36, 84, -95900814008820),(35, 135, -2136036131437331),(34, 25, -430627346353739),(33, 186, -2576401099847088),(32, 28, -597226984465085),(31, 34, -526166982496688),(30, 6, -132125617693997),(29, 62, -1855182684637958),(28, 11, -381639604701487),(27, 14, -415671550498255),(26, 3, -100459447639930),(25, 135, 14940575571904),(24, 25, -70993145605105),(23, 48, -811253901274226),(22, 11, -198474485092395),(21, 62, -937887856146189),(20, 11, -238241157567538),(19, 14, -231302118468892),(18, 3, -66316960227085),(17, 37, -1145529945898530),(16, 8, -275560808756469),(15, 18, -179553335626248),(14, 5, -54372616327538),(13, 5, -81086960417154),(12, 2, -32671566149217),(11, 11, -331172794391181),(10, 3, -97826033172265),(9, 8, -92229844766081),(8, 2, -25098424553523),(7, 3, -36954878650697),(6, 1, -13393387192040),(5, 3, -50312050695505),(4, 1, -16732680203242),(3, 2, -33607425479697),(2, 1, -16596849571681),(1, 1, -16738914644894),(0, 1, -16599966792507)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,70,[]⟩]
def batchB001 : List Choice := [⟨3,50,[]⟩,⟨5,31,[]⟩,⟨7,10,[]⟩]
def batchB004 : List Choice := [⟨9,89,[]⟩]
def batchB005 : List Choice := [⟨11,26,[]⟩,⟨13,19,[]⟩,⟨15,8,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,10,[]⟩,⟨39,2,[]⟩,⟨43,4,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,4,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨159,4,[]⟩,⟨191,0,[]⟩]
def batchB022 : List Choice := [⟨223,3,[]⟩,⟨255,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨375,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 (HAppend.hAppend batchB005 batchB022)))⟩
end NOTTKernel.R04797

namespace NOTTKernel.R04797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04797

namespace NOTTKernel.R04797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04797

namespace NOTTKernel.R04797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04797

namespace NOTTKernel.R04797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04797

namespace NOTTKernel.R04797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04797

namespace NOTTKernel.R04797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04797

namespace NOTTKernel.R04797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04797

namespace NOTTKernel.R04797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB022 : batchB022.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04797

namespace NOTTKernel.R04797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 (Sparse.both passB005 passB022)))
end NOTTKernel.R04797

namespace NOTTKernel.R04797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,23,511],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04797
