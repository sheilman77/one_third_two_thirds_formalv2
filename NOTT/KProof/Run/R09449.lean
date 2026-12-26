import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,15,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019519346529,[],[[535380258824700000,0,7,8],[66453417787000000,4,5,6],[13780364399850000,7,6,7],[12692697900160000,7,7,8],[133435700388200000,6,8],[21688162810000000,1,0],[21688162810000000,1,1],[21688162810000000,1,2],[21688162810000000,1,3],[21688162810000000,1,4],[21688162810000000,1,5],[21688162810000000,1,6],[21688162810000000,1,7],[21688162810000000,1,8]]⟩
def wire : List Int := ((([9,7,-15074974179269,37,0,0,0,1353876350408,0,0,1,1,0,1351707534127,0,1,0,2168816281,2,1,0,1351707534127,0,1,0,2168816281,3,2,1,1789110925516,0,2,2,-874806782778,1,-874806782778,5,2,1,1349538717846,0,1,1,4337632562,7,3,1,1786942109235] ++ [0,2,5,-1312210174167,3,6506448843,11,3,1,1786942109235,0,1,3,6506448843,15,4,1,2175662338262,0,2,11,-1554880916108,7,-1554880916108,21,3,1,1347369901565,0,1,5,6506448843,23,4,1,1784773292954,0,2,21,-1749613565556,7,8675265124,31,5,1,2221871610130,0,2]) ++ ([23,-2185491585880,15,-231046359340,47,5,1,1460581255963,0,1,15,3575405411495,63,6,1,1506790527831,0,2,47,-277255631208,31,4290486493794,95,6,1,1115311486427,0,1,31,6639360742218,127,7,1,400230404128,0,2,95,5005567576093,63,7745920865921,143,5,1,1966783165642,0,1,15,1044395863100] ++ [159,6,1,2012992437510,0,2,143,-277255631208,31,1253275035720,175,6,1,1251702083343,0,2,143,4290486493794,47,1253275035720,191,7,1,1297911355211,0,3,175,-323464903076,159,5005567576093,63,1462154208340,223,7,1,906432313807,0,2,159,7745920865921,95,1462154208340,255,8,1,191351231508,0,3])) ++ (([223,5720648658392,191,8852480989624,127,1671033380960,259,3,1,1597759694008,0,1,3,5927856282771,263,4,1,1595590877727,0,2,259,8675265124,7,6119207514279,267,4,1,1595590877727,0,2,259,8675265124,11,6119207514279,271,5,1,1984311106754,0,3,267,-1943601145135,263,-1943601145135,15,6310558745787,279,5] ++ [1,1593422061446,0,2,263,10844081405,23,6310558745787,287,6,1,2030520378622,0,3,279,-2622589903056,271,-277255631208,31,6501909977295,303,6,1,1269230024455,0,2,271,4290486493794,47,6501909977295,319,7,1,1315439296323,0,3,303,-323464903076,287,5005567576093,63,6693261208803,351,7,1,923960254919,0,2]) ++ ([287,7745920865921,95,6693261208803,383,8,1,208879172620,0,3,351,5720648658392,319,8852480989624,127,6884612440311,399,6,1,1775431934134,0,2,271,1253275035720,143,1148107389048,415,7,1,1821641206002,0,3,399,-323464903076,287,1462154208340,159,1339458620556,431,7,1,1060350851835,0,3,399,5005567576093,303,1462154208340] ++ [175,1339458620556,447,8,1,1106560123703,0,4,431,-369674174944,415,5720648658392,319,1671033380960,191,1530809852064,479,8,1,715081082299,0,3,415,8852480989624,351,1671033380960,223,1530809852064,511,9,1,0,0,4,479,6435729740691,447,9959041113327,383,1879912553580,255,1722161083572])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,259,263,267,271,279,287,303,319,351,383,399,415,431,447,479,511],37,511,-15074974179269,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1353876350408,0,11116030529093,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,259,263,267,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩] [⟨1,1351707534127,0,11113861712812,[(0, 2168816281)],[1,3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,259,263,267,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend [⟨2,1351707534127,0,11993006128152,[(0, 2168816281)],[2,3,7,11,15,23,31,47,63,95,127,143,159,175,191,223,255,259,263,267,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩] [⟨3,1789110925516,0,12867812910930,[(2, -874806782778),(1, -874806782778)],[3,7,11,15,23,31,47,63,95,127,143,159,175,191,223,255,259,263,267,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1349538717846,0,11109524080250,[(1, 4337632562)],[5,7,15,21,23,31,47,63,95,127,143,159,175,191,223,255,263,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1786942109235,0,12861306462087,[(5, -1312210174167),(3, 6506448843)],[7,15,23,31,47,63,95,127,143,159,175,191,223,255,263,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1786942109235,0,12882384194632,[(3, 6506448843)],[11,15,31,47,63,95,127,143,159,175,191,223,255,267,271,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2175662338262,0,14437265110740,[(11, -1554880916108),(7, -1554880916108)],[15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1347369901565,0,11103017631407,[(5, 6506448843)],[21,23,31,63,95,127,159,191,223,255,279,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1784773292954,0,12852631196963,[(21, -1749613565556),(7, 8675265124)],[23,31,63,95,127,159,191,223,255,279,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2221871610130,0,15038122782843,[(23, -2185491585880),(15, -231046359340)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,1460581255963,0,10861859699245,[(15, 3575405411495)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1506790527831,0,11139115330453,[(47, -277255631208),(31, 4290486493794)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,1115311486427,0,8398762040625,[(31, 6639360742218)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,400230404128,0,3393194464532,[(95, 5005567576093),(63, 7745920865921)],[127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1966783165642,0,14541663663914,[(15, 1044395863100)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,2012992437510,0,15188730607885,[(143, -277255631208),(31, 1253275035720)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,1251702083343,0,10251177170120,[(143, 4290486493794),(47, 1253275035720)],[175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,1297911355211,0,10574642073196,[(175, -323464903076),(159, 5005567576093),(63, 1462154208340)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,906432313807,0,7442809741964,[(159, 7745920865921),(95, 1462154208340)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,191351231508,0,1722161083572,[(223, 5720648658392),(191, 8852480989624),(127, 1671033380960)],[255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,1597759694008,0,12743411521366,[(3, 5927856282771)],[259,263,267,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,1595590877727,0,12734736256242,[(259, 8675265124),(7, 6119207514279)],[263,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,1595590877727,0,12755813988787,[(259, 8675265124),(11, 6119207514279)],[267,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨24,1984311106754,0,14699415133922,[(267, -1943601145135),(263, -1943601145135),(15, 6310558745787)],[271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨25,1593422061446,0,12723892174837,[(263, 10844081405),(23, 6310558745787)],[279,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨26,2030520378622,0,15346482077893,[(279, -2622589903056),(271, -277255631208),(31, 6501909977295)],[287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1269230024455,0,10408928640128,[(271, 4290486493794),(47, 6501909977295)],[303,319,383,431,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,1315439296323,0,10732393543204,[(303, -323464903076),(287, 5005567576093),(63, 6693261208803)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,923960254919,0,7600561211972,[(287, 7745920865921),(95, 6693261208803)],[351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,208879172620,0,1879912553580,[(351, 5720648658392),(319, 8852480989624),(127, 6884612440311)],[383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨31,1775431934134,0,14594934514476,[(271, 1253275035720),(143, 1148107389048)],[399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,1821641206002,0,15288210730315,[(399, -323464903076),(287, 1462154208340),(159, 1339458620556)],[415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨33,1060350851835,0,9589366938383,[(399, 5005567576093),(303, 1462154208340),(175, 1339458620556)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨34,1106560123703,0,9959041113327,[(431, -369674174944),(415, 5720648658392),(319, 1671033380960),(191, 1530809852064)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨35,715081082299,0,6435729740691,[(415, 8852480989624),(351, 1671033380960),(223, 1530809852064)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨36,0,0,0,[(479, 6435729740691),(447, 9959041113327),(383, 1879912553580),(255, 1722161083572)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,259,263,267,271,279,287,303,319,351,383,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(36, 558, 1151882347349562),(35, 129, -502115013237805),(34, 216, -1558620420262569),(33, 48, -352522167068040),(32, 65, -784102352439268),(31, 19, -222863645874484),(30, 129, 169214779805447),(29, 41, -179966834700458),(28, 65, -473824916474827),(27, 19, -140918624778238),(26, 32, -384964758205868),(25, 9, -89679410911377),(24, 14, -163452507362479),(23, 4, -39665957561030),(22, 5, -49927427951344),(21, 2, -20039511725990),(20, 84, -325129266415150),(19, 23, -217178085640471),(18, 38, -469056730819434),(17, 10, -125021196525105),(16, 14, -235669470555136),(15, 5, -82697525957325),(14, 23, -145297414466053),(13, 9, -103110895083289),(12, 14, -195679519690495),(11, 5, -70042478215350),(10, 9, -162865141763251),(9, 4, -65048438350206),(8, 1, -15061961281583),(7, 5, -87919505272825),(6, 2, -31882211393846),(5, 3, -48262889298439),(4, 1, -15068467730426),(3, 2, -31895224291532),(2, 1, -15072805362988),(1, 1, -15072805362988),(0, 1, -15074974179269)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,21,[18,19,20]⟩,⟨5,25,[10,12,13,14,21,22,23,24]⟩,⟨7,19,[16,17,18]⟩,⟨11,18,[15,16,17]⟩]
def batchB004 : List Choice := [⟨15,18,[14,15,16,17]⟩,⟨21,25,[10,12,13,14,15,20,21,22,23,24]⟩,⟨23,24,[9,11,12,13,14,19,20,21,22,23]⟩,⟨31,19,[4,6,7,8,9,14,15,16,17,18]⟩]
def batchB008 : List Choice := [⟨47,24,[3,7,8,9,10,11,12,13,17,18,19,20,21,22,23]⟩,⟨63,23,[2,6,7,8,9,10,11,12,15,16,17,18,19,20,21,22]⟩]
def batchB010 : List Choice := [⟨95,53,[1,3,5,6,7,8,9,10,13,14,15,16,17,18,19,21,22,24,25,26,27,28,29,30,31,33,34,35,36,37,38,39,40,41,44,45,46,47,48,49,50,51,52]⟩,⟨127,37,[1,2,6,7,8,9,10,11,12,13,14,16,17,18,19,20,21,22,23,24,25,27,28,29,30,31,32,33,34,35,36]⟩]
def batchB012 : List Choice := [⟨143,11,[6,7,8,9,10]⟩,⟨159,9,[4,5,6,7,8]⟩,⟨175,10,[3,4,5,6,7,8,9]⟩,⟨191,9,[2,3,4,5,6,7,8]⟩,⟨223,11,[2,3,4,5,6,7,8,9,10]⟩,⟨255,11,[1,2,3,4,5,6,7,8,9,10]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB004) (HAppend.hAppend batchB008 (HAppend.hAppend batchB010 batchB012)))⟩
end NOTTKernel.R09449

namespace NOTTKernel.R09449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09449

namespace NOTTKernel.R09449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09449

namespace NOTTKernel.R09449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09449

namespace NOTTKernel.R09449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09449

namespace NOTTKernel.R09449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09449

namespace NOTTKernel.R09449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09449

namespace NOTTKernel.R09449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09449

namespace NOTTKernel.R09449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09449

namespace NOTTKernel.R09449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB004) (Sparse.both passB008 (Sparse.both passB010 passB012)))
end NOTTKernel.R09449

namespace NOTTKernel.R09449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,15,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09449
