import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01098
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005932184752,[],[[640437680129500000,0,3,4],[102195815735500000,4,1,2],[35050768927100000,4,5,6],[10921044806720000,7,6,7],[113105287140700000,6,7],[7415230940000000,1,0],[7415230940000000,1,1],[7415230940000000,1,2],[7415230940000000,1,3],[7415230940000000,1,4],[7415230940000000,1,5],[7415230940000000,1,6],[7415230940000000,1,7]]⟩
def wire : List Int := ((([8,3,-12037580648872,38,0,0,0,1211383610010,0,0,1,1,1,1661671126484,0,1,0,-450287516474,2,1,1,114285375706,0,1,0,1097098234304,3,2,1,564572892180,0,2,2,-900575032948,1,2194196468608,5,2,1,2608489206890,0,1,1,-1893636160812,7,3,1,1536907932365] ++ [0,2,5,3214743823575,3,-2917005120555,9,2,1,1660929603390,0,1,1,1483046188,11,3,1,563831369086,0,2,9,3291294702912,3,2224569282,13,3,1,2607747683796,0,2,9,-2840454241218,5,2224569282,15,4,1,1536166409271,0,3,13,4286325098100,11,-3889340160740,7,2966092376,23,4]) ++ ([1,1561683369050,0,1,7,6305275054555,31,5,1,1560941845956,0,2,23,3707615470,15,-123877183425,39,4,1,1160141760222,0,1,7,1507064688572,47,5,1,1159400237128,0,2,39,3707615470,15,1883830860715,55,5,1,1184917196907,0,2,39,6280499617870,23,1883830860715,63,6,1,1184175673813] ++ [0,3,55,4449138564,47,-148652620110,31,2260597032858,87,5,1,522385526106,0,1,23,5196489214720,95,6,1,521644003012,0,2,87,4449138564,31,6235787057664,119,6,1,145619353963,0,2,87,2260597032858,55,6235787057664,127,7,1,144877830869,0,3,119,5190661658,95,2637363205001,63,7275084900608])) ++ (([129,2,1,1516793295615,0,1,1,289755661738,131,3,1,419695061311,0,2,129,3291294702912,3,434633492607,133,3,1,2463611376021,0,2,129,-2840454241218,5,434633492607,135,4,1,1392030101496,0,3,133,4286325098100,131,-3889340160740,7,579511323476,137,3,1,1516051772521,0,2,129,2224569282] ++ [9,434633492607,139,4,1,418953538217,0,3,137,4388392937216,131,2966092376,11,579511323476,141,4,1,2462869852927,0,3,137,-3787272321624,133,2966092376,13,579511323476,143,5,1,1391288578402,0,4,141,5357906372625,139,-4861675200925,135,3707615470,15,724389154345,151,5,1,1416805538181,0,2,135,6280499617870]) ++ ([23,724389154345,159,6,1,1416064015087,0,3,151,4449138564,143,-148652620110,31,869266985214,167,5,1,1015263929353,0,2,135,1883830860715,39,724389154345,175,6,1,1014522406259,0,3,167,4449138564,143,2260597032858,47,869266985214,183,6,1,1040039366038,0,3,167,6255724181185,151,2260597032858,55,869266985214] ++ ([191,7,1,1039297842944,0,4,183,5190661658,175,-173428056795,159,2637363205001,63,1014144816083,215,6,1,377507695237,0,2,151,6235787057664,87,869266985214,223,7,1,376766172143,0,3,215,5190661658,159,7275084900608,95,1014144816083,247,7,1,741523094,0,3,215,2637363205001,183,7275084900608,119,1014144816083] ++ [255,8,1,0,0,4,247,5932184752,223,3014129377144,191,8314382743552,127,1159022646952]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,129,131,133,135,137,139,141,143,151,159,167,175,183,191,215,223,247,255],38,255,-12037580648872,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1211383610010,0,5913009243056,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,129,131,133,135,137,139,141,143,151,159,167,175,183,191,215,223,247,255]⟩] [⟨1,1661671126484,0,7910682510308,[(0, -450287516474)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,129,131,133,135,137,139,141,143,151,159,167,175,183,191,215,223,247,255]⟩]) (HAppend.hAppend [⟨2,114285375706,0,4815911008752,[(0, 1097098234304)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,131,135,139,143,151,159,167,175,183,191,215,223,247,255]⟩] [⟨3,564572892180,0,5716486041700,[(2, -900575032948),(1, 2194196468608)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,131,135,139,143,151,159,167,175,183,191,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2608489206890,0,13010971055067,[(1, -1893636160812)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,133,135,141,143,151,159,167,175,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1536907932365,0,9796227231492,[(5, 3214743823575),(3, -2917005120555)],[7,15,23,31,39,47,55,63,87,95,119,127,135,143,151,159,167,175,183,191,215,223,247,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1660929603390,0,9149692483105,[(1, 1483046188)],[9,11,13,15,31,47,63,95,127,137,139,141,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,563831369086,0,5858397780193,[(9, 3291294702912),(3, 2224569282)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2607747683796,0,14194620824292,[(9, -2840454241218),(5, 2224569282)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,1536166409271,0,9908295726192,[(13, 4286325098100),(11, -3889340160740),(7, 2966092376)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1561683369050,0,8477163248413,[(7, 6305275054555)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1560941845956,0,10032172909617,[(23, 3707615470),(15, -123877183425)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1160141760222,0,8289162542920,[(7, 1507064688572)],[39,47,55,63,119,127,167,175,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1159400237128,0,8285454927450,[(39, 3707615470),(15, 1883830860715)],[47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,1184917196907,0,7255864058499,[(39, 6280499617870),(23, 1883830860715)],[55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1184175673813,0,8434107547560,[(55, 4449138564),(47, -148652620110),(31, 2260597032858)],[63,127,191,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨16,522385526106,0,3280674033693,[(23, 5196489214720)],[87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,521644003012,0,3796385851953,[(87, 4449138564),(31, 6235787057664)],[95,127,223,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,145619353963,0,1020077000835,[(87, 2260597032858),(55, 6235787057664)],[119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,144877830869,0,1159022646952,[(119, 5190661658),(95, 2637363205001),(63, 7275084900608)],[127,255]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,1516793295615,0,8573147252005,[(1, 289755661738)],[129,131,133,135,137,139,141,143,151,159,167,175,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,419695061311,0,5281852549093,[(129, 3291294702912),(3, 434633492607)],[131,135,139,143,151,159,167,175,183,191,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,2463611376021,0,14315559784136,[(129, -2840454241218),(5, 434633492607)],[133,135,141,143,151,159,167,175,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,1392030101496,0,10029234686036,[(133, 4286325098100),(131, -3889340160740),(7, 579511323476)],[135,143,151,159,167,175,183,191,215,223,247,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,1516051772521,0,9667279393933,[(129, 2224569282),(9, 434633492607)],[137,139,141,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨25,418953538217,0,5278886456717,[(137, 4388392937216),(131, 2966092376),(11, 579511323476)],[139,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨26,2462869852927,0,15498468030267,[(137, -3787272321624),(133, 2966092376),(13, 579511323476)],[141,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨27,1391288578402,0,10140561657642,[(141, 5357906372625),(139, -4861675200925),(135, 3707615470),(15, 724389154345)],[143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1416805538181,0,8879082447417,[(135, 6280499617870),(23, 724389154345)],[151,159,183,191,215,223,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,1416064015087,0,10289214277752,[(151, 4449138564),(143, -148652620110),(31, 869266985214)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,1015263929353,0,8145403825321,[(135, 1883830860715),(39, 724389154345)],[167,175,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,1014522406259,0,8140954686757,[(167, 4449138564),(143, 2260597032858),(47, 869266985214)],[175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨32,1040039366038,0,7281017085360,[(167, 6255724181185),(151, 2260597032858),(55, 869266985214)],[183,191,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨33,1039297842944,0,8314382743552,[(183, 5190661658),(175, -173428056795),(159, 2637363205001),(63, 1014144816083)],[191,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨34,377507695237,0,2643295389753,[(151, 6235787057664),(87, 869266985214)],[215,223,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨35,376766172143,0,3014129377144,[(215, 5190661658),(159, 7275084900608),(95, 1014144816083)],[223,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨36,741523094,0,5932184752,[(215, 2637363205001),(183, 7275084900608),(119, 1014144816083)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨37,0,0,0,[(247, 5932184752),(223, 3014129377144),(191, 8314382743552),(127, 1159022646952)],[255]⟩])))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,129,131,133,135,137,139,141,143,151,159,167,175,183,191,215,223,247]⟩
def initial : Sparse.Cells := [(37, 342, 184694077686755),(36, 51, 142177807015280),(35, 80, -223931292203950),(34, 14, -881312550115),(33, 160, -1299496051118959),(32, 28, -115918963120068),(31, 52, -530772316673378),(30, 11, -117020545215128),(29, 52, -555148858362400),(28, 11, -67452564059939),(27, 30, -368394562279420),(26, 6, -89348786068050),(25, 8, -75221071820561),(24, 2, -24247639560877),(23, 8, -99650053741652),(22, 2, -28985437578377),(21, 3, -30172279959736),(20, 1, -12198112503608),(19, 51, -64900671562360),(18, 9, 9225317253678),(17, 14, -60476232811425),(16, 3, -4630207080122),(15, 28, -254321934046573),(14, 6, -30340989110758),(13, 11, -122785997526128),(12, 3, -34614305822231),(11, 11, -124453030781299),(10, 3, -20219674724282),(9, 8, -103253461436027),(8, 2, -29706119117252),(7, 3, -31325370421936),(6, 1, -12486385119158),(5, 3, -39135499887947),(4, 1, -14381504326158),(3, 2, -22134729144254),(2, 1, -10940482414568),(1, 1, -12487868165346),(0, 1, -12037580648872)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,44,[]⟩]
def batchB001 : List Choice := [⟨2,69,[]⟩]
def batchB002 : List Choice := [⟨3,34,[]⟩,⟨5,12,[]⟩,⟨7,8,[]⟩,⟨9,21,[15]⟩,⟨11,15,[9,10]⟩]
def batchB007 : List Choice := [⟨13,10,[]⟩,⟨15,8,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨129,16,[]⟩,⟨131,8,[]⟩,⟨133,6,[]⟩,⟨135,4,[]⟩,⟨137,5,[]⟩,⟨139,3,[]⟩,⟨141,3,[]⟩,⟨143,2,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩]
def batchB029 : List Choice := [⟨167,2,[]⟩,⟨175,1,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB007 batchB029)))⟩
end NOTTKernel.R01098

namespace NOTTKernel.R01098
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01098

namespace NOTTKernel.R01098
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01098

namespace NOTTKernel.R01098
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01098

namespace NOTTKernel.R01098
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01098

namespace NOTTKernel.R01098
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01098

namespace NOTTKernel.R01098
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01098

namespace NOTTKernel.R01098
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01098

namespace NOTTKernel.R01098
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB029 : batchB029.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01098

namespace NOTTKernel.R01098
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB007 passB029)))
end NOTTKernel.R01098

namespace NOTTKernel.R01098
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01098
