import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,23,23,447],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017872423559,[],[[71822952972800000,4,5,6],[237726896921500000,4,6,7],[34522507505280000,7,7,8],[23790562115710000000,1,9],[1074981781313000000000,5,8,9],[17872423560000000,1,0],[17872423560000000,1,1],[17872423560000000,1,2],[17872423560000000,1,3],[17872423560000000,1,4],[17872423560000000,1,5],[17872423560000000,1,6],[17872423560000000,1,7],[17872423560000000,1,8]]⟩
def wire : List Int := ((([10,5,-24774423622145,41,0,0,0,2395141392772,0,0,1,1,0,2393354150416,0,1,0,1787242356,2,1,0,2393354150416,0,1,0,1787242356,3,2,0,2391566908060,0,2,2,3574484712,1,3574484712,5,2,1,2391566908060,0,1,1,3574484712,7,3,1,2442066775469] ++ [0,2,5,-151499602227,3,-151499602227,9,2,1,2391566908060,0,1,1,3574484712,11,3,1,2615131956428,0,2,9,-670695145104,3,-670695145104,13,3,1,2389779665704,0,2,9,5361727068,5,5361727068,15,4,1,2665631823837,0,3,13,-1103408632532,11,-201999469636,7,-894260193472,23,4]) ++ ([1,4546383419429,0,1,7,-8417266575840,31,5,1,4769948467797,0,2,23,-1117825241840,15,-10521583219800,39,4,1,1669762893621,0,1,7,3089215527392,47,5,1,1893327941989,0,2,39,-1117825241840,15,3861519409240,55,5,1,3774079537581,0,2,39,-10521583219800,23,3861519409240,63,6,1,3997644585949] ++ [0,3,55,-1341390290208,47,-12625899863760,31,4633823291088,75,4,1,728952983862,0,1,11,7544715890264,79,5,1,779452851271,0,2,75,-252499337045,15,9430894862830,95,6,1,2883769495231,0,2,79,-12625899863760,31,11317073835396,111,6,1,7148969423,0,2,79,4633823291088,47,11317073835396,127,7])) ++ (([1,2111465613383,0,3,111,-14730216507720,95,5406127172936,63,13203252807962,151,5,1,2438492290758,0,1,23,10539455643355,159,6,1,2662057339126,0,2,151,-1341390290208,31,12647346772026,183,6,1,1666188408910,0,2,151,4633823291088,55,12647346772026,191,7,1,1889753457278,0,3,183,-1564955338576,159,5406127172936] ++ [63,14755237900697,223,7,1,775878366560,0,2,159,13203252807962,95,14755237900697,255,8,1,3574484712,0,3,223,6178431054784,191,15089431780528,127,16863129029368,279,5,1,5846883364975,0,1,23,-6502499727730,287,6,1,6070448413343,0,2,279,-1341390290208,31,-7802999673276,311,6,1,5074579483127,0,2]) ++ ([279,4633823291088,55,-7802999673276,319,7,1,5298144531495,0,3,311,-1564955338576,287,5406127172936,63,-9103499618822,351,7,1,4184269440777,0,2,287,13203252807962,95,-9103499618822,383,8,1,3411965558929,0,3,351,6178431054784,319,15089431780528,127,-10403999564368,407,6,1,3738992236304,0,2,279,12647346772026,151,-7802999673276] ++ ([415,7,1,3962557284672,0,3,407,-1564955338576,287,14755237900697,159,-9103499618822,439,7,1,2966688354456,0,3,407,5406127172936,311,14755237900697,183,-9103499618822,447,8,1,3190253402824,0,4,439,-1788520386944,415,6178431054784,319,16863129029368,191,-10403999564368,479,8,1,2076378312106,0,3,415,15089431780528,351,16863129029368] ++ [223,-10403999564368,511,9,1,1304074430258,0,4,479,6950734936632,447,16975610753094,383,18971020158039,255,-11704499509914,959,9,1,1886178972566,0,1,447,11736669872322,1023,10,1,0,0,2,959,18861789725660,511,13040744302580]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,959,1023],41,1023,-24774423622145,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2395141392772,0,14729863740585,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,959,1023]⟩] [⟨1,2393354150416,0,14728076498229,[(0, 1787242356)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,959,1023]⟩]) (HAppend.hAppend [⟨2,2393354150416,0,14728076498229,[(0, 1787242356)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,959,1023]⟩] [⟨3,2391566908060,0,14724502013517,[(2, 3574484712),(1, 3574484712)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2391566908060,0,16435828562768,[(1, 3574484712)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2442066775469,0,16639615274760,[(5, -151499602227),(3, -151499602227)],[7,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,959,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2391566908060,0,14724502013517,[(1, 3574484712)],[9,11,13,15,31,47,63,75,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2615131956428,0,15395197158621,[(9, -670695145104),(3, -670695145104)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2389779665704,0,16430466835700,[(9, 5361727068),(5, 5361727068)],[13,15,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2665631823837,0,17533875468232,[(13, -1103408632532),(11, -201999469636),(7, -894260193472)],[15,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4546383419429,0,29915994008559,[(7, -8417266575840)],[23,31,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,959,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,4769948467797,0,33365275427438,[(23, -1117825241840),(15, -10521583219800)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,1669762893621,0,13668405907870,[(7, 3089215527392)],[39,47,55,63,111,127,183,191,255,311,319,383,439,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1893327941989,0,14786231149710,[(39, -1117825241840),(15, 3861519409240)],[47,63,111,127,191,255,319,383,447,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3774079537581,0,27508068006644,[(39, -10521583219800),(23, 3861519409240)],[55,63,127,183,191,255,311,319,383,439,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,3997644585949,0,31180914473891,[(55, -1341390290208),(47, -12625899863760),(31, 4633823291088)],[63,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 11 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,728952983862,0,7850481268357,[(11, 7544715890264)],[75,79,95,111,127,223,255,351,383,479,511,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨17,779452851271,0,8102980605402,[(75, -252499337045),(15, 9430894862830)],[79,95,111,127,223,255,351,383,479,511,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,2883769495231,0,22269913748147,[(79, -12625899863760),(31, 11317073835396)],[95,127,223,255,351,383,479,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,7148969423,0,3469157314314,[(79, 4633823291088),(47, 11317073835396)],[111,127,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,2111465613383,0,18199373822034,[(111, -14730216507720),(95, 5406127172936),(63, 13203252807962)],[127,255,383,511,1023]⟩] (List.replicate 23 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,2438492290758,0,19376538365204,[(23, 10539455643355)],[151,159,183,191,223,255,407,415,439,447,479,511,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,2662057339126,0,20717928655412,[(151, -1341390290208),(31, 12647346772026)],[159,191,223,255,415,447,479,511,959,1023]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1666188408910,0,14860721234618,[(151, 4633823291088),(55, 12647346772026)],[183,191,255,439,447,511,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,1889753457278,0,16425676573194,[(183, -1564955338576),(159, 5406127172936),(63, 14755237900697)],[191,255,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,775878366560,0,7514675847450,[(159, 13203252807962),(95, 14755237900697)],[223,255,479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,3574484712,0,1336244792666,[(223, 6178431054784),(191, 15089431780528),(127, 16863129029368)],[255,511,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨27,5846883364975,0,46163302453190,[(23, -6502499727730)],[279,287,311,319,351,383,407,415,439,447,479,511,959,1023]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨28,6070448413343,0,49836148920437,[(279, -1341390290208),(31, -7802999673276)],[287,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨29,5074579483127,0,42983072569427,[(279, 4633823291088),(55, -7802999673276)],[311,319,383,439,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,5298144531495,0,46879484085042,[(311, -1564955338576),(287, 5406127172936),(63, -9103499618822)],[319,383,447,511,959,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,4184269440777,0,36854608268580,[(287, 13203252807962),(95, -9103499618822)],[351,383,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨32,3411965558929,0,32011764460619,[(351, 6178431054784),(319, 15089431780528),(127, -10403999564368)],[383,511,1023]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨33,3738992236304,0,33515955681164,[(279, 12647346772026),(151, -7802999673276)],[407,415,439,447,479,511,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨34,3962557284672,0,35080911019740,[(407, -1564955338576),(287, 14755237900697),(159, -9103499618822)],[415,447,479,511,959,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨35,2966688354456,0,28227834668730,[(407, 5406127172936),(311, 14755237900697),(183, -9103499618822)],[439,447,511,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨36,3190253402824,0,30016355055674,[(439, -1788520386944),(415, 6178431054784),(319, 16863129029368),(191, -10403999564368)],[447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨37,2076378312106,0,19991479239212,[(415, 15089431780528),(351, 16863129029368),(223, -10403999564368)],[479,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨38,1304074430258,0,13040744302580,[(479, 6950734936632),(447, 16975610753094),(383, 18971020158039),(255, -11704499509914)],[511,1023]⟩] (List.replicate 447 (default : Site))) (HAppend.hAppend [⟨39,1886178972566,0,18861789725660,[(447, 11736669872322)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨40,0,0,0,[(959, 18861789725660),(511, 13040744302580)],[1023]⟩])))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,959]⟩
def initial : Sparse.Cells := [(40, 744, 1608663957143763),(39, 160, -2240129265211269),(38, 584, -6784887806457288),(37, 106, -1910257511656281),(36, 160, -4117996444782789),(35, 24, -592103157295905),(34, 34, -1033612235640358),(33, 6, -173383059395739),(32, 159, -4623521845190644),(31, 36, -1211593259867435),(30, 51, -2053395546740351),(29, 9, -337925225129862),(28, 14, -603021728585495),(27, 3, -119520983402622),(26, 159, -741364411657481),(25, 36, -410621357426440),(24, 51, -935443274397175),(23, 9, -164097280344795),(22, 14, -326942051573918),(21, 3, -68395117289367),(20, 72, -1601429608727514),(19, 22, -253698856933980),(18, 22, -593140078979324),(17, 11, -185099414761107),(16, 3, -53685123449751),(15, 28, -919151786071898),(14, 6, -185487713560848),(13, 11, -244059310564197),(12, 3, -65494037909736),(11, 11, -393643577906213),(10, 3, -100013484219432),(9, 8, -206103952202861),(8, 2, -49527400336018),(7, 3, -76319271120543),(6, 1, -24769061895077),(5, 3, -74761684491912),(4, 1, -24769061895077),(3, 2, -49538123790154),(2, 1, -24772636379789),(1, 1, -24772636379789),(0, 1, -24774423622145)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,67,[]⟩]
def batchB001 : List Choice := [⟨7,48,[]⟩]
def batchB002 : List Choice := [⟨9,78,[]⟩]
def batchB003 : List Choice := [⟨11,56,[]⟩]
def batchB004 : List Choice := [⟨13,39,[]⟩,⟨15,31,[]⟩,⟨23,12,[]⟩,⟨31,10,[]⟩]
def batchB008 : List Choice := [⟨39,17,[]⟩,⟨47,13,[]⟩,⟨55,6,[]⟩,⟨63,4,[]⟩]
def batchB012 : List Choice := [⟨75,54,[]⟩,⟨79,23,[]⟩,⟨95,6,[]⟩,⟨111,8,[]⟩]
def batchB016 : List Choice := [⟨127,2,[]⟩,⟨151,8,[]⟩,⟨159,6,[]⟩,⟨183,3,[]⟩,⟨191,2,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB008) (HAppend.hAppend batchB012 batchB016)))⟩
end NOTTKernel.R01425

namespace NOTTKernel.R01425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01425

namespace NOTTKernel.R01425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01425

namespace NOTTKernel.R01425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01425

namespace NOTTKernel.R01425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01425

namespace NOTTKernel.R01425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01425

namespace NOTTKernel.R01425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01425

namespace NOTTKernel.R01425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01425

namespace NOTTKernel.R01425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01425

namespace NOTTKernel.R01425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01425

namespace NOTTKernel.R01425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01425

namespace NOTTKernel.R01425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01425

namespace NOTTKernel.R01425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB008) (Sparse.both passB012 passB016)))
end NOTTKernel.R01425

namespace NOTTKernel.R01425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,23,23,447],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01425
