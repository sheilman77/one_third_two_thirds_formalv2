import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,23,127,95,607],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018961858223,[],[[106635152445600000,4,7,8],[44668242377720000,7,8,9],[35514071095300000000,1,10],[917140933535000000000,5,9,10],[17238052930000000,1,0],[17238052930000000,1,1],[17238052930000000,1,2],[17238052930000000,1,3],[17238052930000000,1,4],[17238052930000000,1,5],[17238052930000000,1,6],[17238052930000000,1,7],[17238052930000000,1,8],[17238052930000000,1,9]]⟩
def wire : List Int := ((([11,2,-42110818324235,40,0,0,0,3568645162457,0,0,1,1,0,3566921357164,0,1,0,1723805293,2,1,1,3566921357164,0,1,0,1723805293,3,2,1,3565197551871,0,2,2,3447610586,1,3447610586,5,2,1,3565197551871,0,1,1,3447610586,7,3,1,3563473746578] ++ [0,2,5,5171415879,3,5171415879,9,2,1,3565197551871,0,1,1,3447610586,11,3,1,3563473746578,0,2,9,5171415879,3,5171415879,13,3,1,3563473746578,0,2,9,5171415879,5,5171415879,15,4,1,3561749941285,0,3,13,6895221172,11,6895221172,7,6895221172,23,4]) ++ ([1,3639380332266,0,1,7,-303626342752,31,5,1,3637656526973,0,2,23,8619026465,15,-379532928440,35,3,1,3563473746578,0,1,3,5171415879,39,4,1,3561749941285,0,2,35,6895221172,7,6895221172,43,4,1,3561749941285,0,2,35,6895221172,11,6895221172,47,5,1,3560026135992] ++ [0,3,43,8619026465,39,8619026465,15,8619026465,55,5,1,3637656526973,0,2,39,-379532928440,23,8619026465,63,6,1,3635932721680,0,3,55,10342831758,47,-455439514128,31,10342831758,95,6,1,5663302819514,0,1,31,-12153877755246,127,7,1,5739209405202,0,2,95,-531346099816,63,-14722936784654])) ++ (([151,5,1,2493674611537,0,1,23,5728528603645,159,6,1,2491950806244,0,2,151,10342831758,31,6874234324374,183,6,1,2491950806244,0,2,151,10342831758,55,6874234324374,191,7,1,2490227000951,0,3,183,12066637051,159,12066637051,63,8019940045103,223,7,1,4517597098785,0,2,159,-14179524047787] ++ [95,8019940045103,255,8,1,4593503684473,0,3,223,-607252685504,191,-16826213468176,127,9165645765832,383,8,1,1149153331315,0,1,127,36720448591096,511,9,1,3447610586,0,2,383,10311351486561,255,41310504664983,607,7,1,8294121384923,0,1,95,-18415729957863,639,8,1,8370027970611,0,2,607,-607252685504]) ++ ([127,-21046548523272,735,8,1,7148415664194,0,2,607,9165645765832,223,-21046548523272,767,9,1,7224322249882,0,3,735,-683159271192,639,10311351486561,255,-23677367088681,895,9,1,3779971896724,0,2,639,41310504664983,383,-23677367088681,1023,10,1,2634266175995,0,3,895,11457057207290,767,45900560738870,511,-26308185654090,1631,8] ++ ([1,5659855208928,0,1,607,21074129407960,1663,9,1,5735761794616,0,2,1631,-683159271192,639,23708395583955,1759,9,1,4514149488199,0,2,1631,10311351486561,735,23708395583955,1791,10,1,4590056073887,0,3,1759,-759065856880,1663,11457057207290,767,26342661759950,1919,10,1,1145705720729,0,2,1663,45900560738870,895,26342661759950] ++ [2047,11,1,0,0,3,1919,12602762928019,1791,50490616812757,1023,28976927935945]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047],40,2047,-42110818324235,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3568645162457,0,32610688040122,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩] [⟨1,3566921357164,0,32608964234829,[(0, 1723805293)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩]) (HAppend.hAppend [⟨2,3566921357164,0,32608964234829,[(0, 1723805293)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩] [⟨3,3565197551871,0,32605516624243,[(2, 3447610586),(1, 3447610586)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3565197551871,0,32605516624243,[(1, 3447610586)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3563473746578,0,32600345208364,[(5, 5171415879),(3, 5171415879)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3565197551871,0,33671868148698,[(1, 3447610586)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3563473746578,0,33666696732819,[(9, 5171415879),(3, 5171415879)],[11,15,31,43,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3563473746578,0,33666696732819,[(9, 5171415879),(5, 5171415879)],[13,15,31,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3561749941285,0,33659801511647,[(13, 6895221172),(11, 6895221172),(7, 6895221172)],[15,31,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,3639380332266,0,32903971551116,[(7, -303626342752)],[23,31,55,63,95,127,151,159,183,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,3637656526973,0,34039334440087,[(23, 8619026465),(15, -379532928440)],[31,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,3563473746578,0,33666696732819,[(3, 5171415879)],[35,39,43,47,55,63,127,183,191,255,383,511,639,767,895,1023,1663,1791,1919,2047]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,3561749941285,0,33659801511647,[(35, 6895221172),(7, 6895221172)],[39,47,55,63,127,183,191,255,383,511,639,767,895,1023,1663,1791,1919,2047]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,3561749941285,0,34530785087195,[(35, 6895221172),(11, 6895221172)],[43,47,63,127,191,255,383,511,639,767,895,1023,1663,1791,1919,2047]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,3560026135992,0,34522166060730,[(43, 8619026465),(39, 8619026465),(15, 8619026465)],[47,63,127,191,255,383,511,639,767,895,1023,1663,1791,1919,2047]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3637656526973,0,34039334440087,[(39, -379532928440),(23, 8619026465)],[55,63,127,183,191,255,383,511,639,767,895,1023,1663,1791,1919,2047]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3635932721680,0,34977605574858,[(55, 10342831758),(47, -455439514128),(31, 10342831758)],[63,127,191,255,383,511,639,767,895,1023,1663,1791,1919,2047]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,5663302819514,0,49169196259696,[(31, -12153877755246)],[95,127,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,5739209405202,0,49700542359512,[(95, -531346099816),(63, -14722936784654)],[127,255,383,511,639,767,895,1023,1663,1791,1919,2047]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,2493674611537,0,27175442947471,[(23, 5728528603645)],[151,159,183,191,223,255,511,735,767,1023,1759,1791,2047]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2491950806244,0,27165100115713,[(151, 10342831758),(31, 6874234324374)],[159,191,223,255,511,735,767,1023,1759,1791,2047]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,2491950806244,0,27165100115713,[(151, 10342831758),(55, 6874234324374)],[183,191,255,511,767,1023,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,2490227000951,0,27153033478662,[(183, 12066637051),(159, 12066637051),(63, 8019940045103)],[191,255,511,767,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨24,4517597098785,0,43371994261334,[(159, -14179524047787),(95, 8019940045103)],[223,255,511,735,767,1023,1759,1791,2047]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,4593503684473,0,43979246946838,[(223, -607252685504),(191, -16826213468176),(127, 9165645765832)],[255,511,767,1023,1791,2047]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨26,1149153331315,0,12980093768416,[(127, 36720448591096)],[383,511,895,1023,1919,2047]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨27,3447610586,0,2668742281855,[(383, 10311351486561),(255, 41310504664983)],[511,1023,2047]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨28,8294121384923,0,78894293803657,[(95, -18415729957863)],[607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨29,8370027970611,0,80255929352952,[(607, -607252685504),(127, -21046548523272)],[639,767,895,1023,1663,1791,1919,2047]⟩] (List.replicate 95 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,7148415664194,0,73439946539832,[(607, 9165645765832),(223, -21046548523272)],[735,767,1023,1759,1791,2047]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨31,7224322249882,0,74877488674815,[(735, -683159271192),(639, 10311351486561),(255, -23677367088681)],[767,1023,1791,2047]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,3779971896724,0,38945424687969,[(639, 41310504664983),(383, -23677367088681)],[895,1023,1919,2047]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨33,2634266175995,0,28976927935945,[(895, 11457057207290),(767, 45900560738870),(511, -26308185654090)],[1023,2047]⟩] (HAppend.hAppend (List.replicate 607 (default : Site)) [⟨34,5659855208928,0,57820164395697,[(607, 21074129407960)],[1631,1663,1759,1791,1919,2047]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,5735761794616,0,58503323666889,[(1631, -683159271192),(639, 23708395583955)],[1663,1791,1919,2047]⟩]) (HAppend.hAppend (List.replicate 95 (default : Site)) (HAppend.hAppend [⟨36,4514149488199,0,49731550955877,[(1631, 10311351486561),(735, 23708395583955)],[1759,1791,2047]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨37,4590056073887,0,50490616812757,[(1759, -759065856880),(1663, 11457057207290),(767, 26342661759950)],[1791,2047]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨38,1145705720729,0,12602762928019,[(1663, 45900560738870),(895, 26342661759950)],[1919,2047]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨39,0,0,0,[(1919, 12602762928019),(1791, 50490616812757),(1023, 28976927935945)],[2047]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919]⟩
def initial : Sparse.Cells := [(39, 1044, 2487156484440882),(38, 177, -1895286212885562),(37, 347, -15265868098615152),(36, 47, -2045381629692898),(35, 70, -3723603721206132),(34, 11, -571421615380891),(33, 520, -15170624803035846),(32, 107, -4203386551714980),(31, 230, -16322012861741562),(30, 36, -2440887121686558),(29, 59, -4543462693295474),(28, 11, -803237038868451),(27, 183, -1613861506000964),(26, 48, -960730013396815),(25, 135, -6724994493731782),(24, 25, -1212308473160459),(23, 62, -2170918919397324),(22, 11, -394553831029503),(21, 14, -501350467655616),(20, 3, -110026719694752),(19, 48, -2723311545769423),(18, 11, -600664009331958),(17, 37, -1572054068307291),(16, 8, -339552014425017),(15, 18, -757529302407120),(14, 5, -210467901356525),(13, 5, -210467901356525),(12, 2, -84200950984954),(11, 11, -466971354024252),(10, 3, -127212305505687),(9, 8, -336748642170440),(8, 2, -84200950984954),(7, 3, -126301426477431),(6, 1, -42105646908356),(5, 3, -126301426477431),(4, 1, -42105646908356),(3, 2, -84211293816712),(2, 1, -42109094518942),(1, 1, -42109094518942),(0, 1, -42110818324235)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,59,[]⟩]
def batchB001 : List Choice := [⟨3,45,[]⟩,⟨5,39,[]⟩]
def batchB003 : List Choice := [⟨7,26,[]⟩,⟨9,18,[]⟩,⟨11,16,[]⟩,⟨13,15,[]⟩,⟨15,14,[]⟩]
def batchB008 : List Choice := [⟨23,16,[]⟩,⟨31,12,[]⟩,⟨35,14,[]⟩,⟨39,12,[]⟩,⟨43,10,[]⟩,⟨47,9,[]⟩,⟨55,10,[]⟩]
def batchB015 : List Choice := [⟨63,8,[]⟩,⟨95,8,[]⟩,⟨127,6,[]⟩,⟨151,7,[]⟩,⟨159,5,[]⟩,⟨183,4,[]⟩,⟨191,3,[]⟩,⟨223,3,[]⟩,⟨255,2,[]⟩,⟨383,4,[]⟩,⟨511,1,[]⟩,⟨607,0,[]⟩,⟨639,0,[]⟩,⟨735,0,[]⟩,⟨767,0,[]⟩,⟨895,0,[]⟩,⟨1023,0,[]⟩,⟨1631,0,[]⟩,⟨1663,0,[]⟩,⟨1759,0,[]⟩,⟨1791,0,[]⟩,⟨1919,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB008 batchB015)))⟩
end NOTTKernel.R05203

namespace NOTTKernel.R05203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05203

namespace NOTTKernel.R05203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05203

namespace NOTTKernel.R05203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05203

namespace NOTTKernel.R05203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05203

namespace NOTTKernel.R05203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05203

namespace NOTTKernel.R05203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05203

namespace NOTTKernel.R05203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05203

namespace NOTTKernel.R05203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05203

namespace NOTTKernel.R05203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB008 passB015)))
end NOTTKernel.R05203

namespace NOTTKernel.R05203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,23,127,95,607],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05203
