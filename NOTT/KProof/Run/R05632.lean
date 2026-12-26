import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,5,39],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011600925408,[],[[217633638195200000,4,1,2],[67334226885300000,4,3,4],[29667899683640000,7,4,5],[60837070623400000,4,6,7],[885660381504000000000,5,5,7],[2689500293093000000,27,8688],[14501156760000000,1,0],[14501156760000000,1,1],[14501156760000000,1,2],[14501156760000000,1,3],[14501156760000000,1,4],[14501156760000000,1,5],[14501156760000000,1,6],[14501156760000000,1,7]]⟩
def wire : List Int := ((([8,6,-21101138506382,34,0,0,0,2859538507102,-16137001758558,0,1,1,0,3065544997206,-16137001758558,1,0,-206006490104,2,1,1,523314720868,0,1,0,2336223786234,3,2,1,729321210972,0,2,2,-412012980208,1,4672447572468,5,2,1,5126283362290,-16137001758558,1,1,-4121476730168,7,3,1,4462134921370] ++ [0,2,5,1992445322760,3,-11198441131194,9,2,1,2341733295505,-16137001758558,1,1,1447623403402,11,3,1,5509509271,0,2,9,7008671358702,3,2171435105103,13,3,1,4402471660589,-16137001758558,2,9,-6182215095252,5,2171435105103,15,4,1,3738323219669,0,3,13,2656593763680,11,-14931254841592,7,2895246806804,23,4]) ++ ([1,1380822142374,0,1,7,12325251115984,31,5,1,657010440673,0,2,23,3619058508505,15,15406563894980,39,4,1,5700443398464,0,1,7,-4953233908376,47,5,1,4976631696763,0,2,39,3619058508505,15,-6191542385470,55,5,1,2619130619468,0,2,39,15406563894980,23,-6191542385470,63,6,1,1895318917767] ++ [0,3,55,4342870210206,47,18487876673976,31,-7429850862564,69,3,1,4472173152967,-16137001758558,1,5,1962330627969,71,4,1,3808024712047,0,2,69,2656593763680,7,2616440837292,77,4,1,3748361451266,-16137001758558,2,69,2895246806804,13,2616440837292,79,5,1,3084213010346,0,3,77,3320742204600,71,3619058508505,15,3270551046615])) ++ (([87,5,1,726711933051,0,2,71,15406563894980,23,3270551046615,95,6,1,2900231350,0,3,87,4342870210206,79,18487876673976,31,3924661255938,103,5,1,5046333189141,0,2,71,-6191542385470,39,3270551046615,111,6,1,4322521487440,0,3,103,4342870210206,79,-7429850862564,47,3924661255938,119,6,1,1965020410145] ++ [0,3,103,18487876673976,87,-7429850862564,55,3924661255938,127,7,1,1241208708444,0,4,119,5066681911907,111,21569189452972,95,-8668159339658,63,4578771465261,167,5,1,4459234690020,0,1,39,6206043542220,175,6,1,3735422988319,0,2,167,4342870210206,47,7447252250664,183,6,1,1377921911024,0,2,167,18487876673976]) ++ ([55,7447252250664,191,7,1,654110209323,0,3,183,5066681911907,175,21569189452972,63,8688460959108,231,6,1,3805124480697,0,2,167,3924661255938,103,7447252250664,239,7,1,3081312778996,0,3,231,5066681911907,175,4578771465261,111,8688460959108,247,7,1,723811701701,0,3,231,21569189452972,183,4578771465261,119,8688460959108] ++ [255,8,1,0,0,4,247,5790493613608,239,24650502231968,191,5232881674584,127,9929669667552])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255],34,255,-21101138506382,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2859538507102,-16137001758558,9757126548349,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩] [⟨1,3065544997206,-16137001758558,12505363314791,[(0, -206006490104)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩]) (HAppend.hAppend [⟨2,523314720868,0,7420902762115,[(0, 2336223786234)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩] [⟨3,729321210972,0,7832915742323,[(2, -412012980208),(1, 4672447572468)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5126283362290,-16137001758558,23122926531081,[(1, -4121476730168)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4462134921370,0,21130481208321,[(5, 1992445322760),(3, -11198441131194)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2341733295505,-16137001758558,12670151995922,[(1, 1447623403402)],[9,11,13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5509509271,0,5661480637220,[(9, 7008671358702),(3, 2171435105103)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4402471660589,-16137001758558,23249329242492,[(9, -6182215095252),(5, 2171435105103)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3738323219669,0,20592735478812,[(13, 2656593763680),(11, -14931254841592),(7, 2895246806804)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1380822142374,0,8805230092337,[(7, 12325251115984)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,657010440673,0,5186171583832,[(23, 3619058508505),(15, 15406563894980)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,5700443398464,0,33153379732135,[(7, -4953233908376)],[39,47,55,63,103,111,119,127,167,175,183,191,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4976631696763,0,32409219307668,[(39, 3619058508505),(15, -6191542385470)],[47,63,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2619130619468,0,17746815837155,[(39, 15406563894980),(23, -6191542385470)],[55,63,119,127,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1895318917767,0,13921342633692,[(55, 4342870210206),(47, 18487876673976),(31, -7429850862564)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,4472173152967,-16137001758558,23667538196760,[(5, 1962330627969)],[69,71,77,79,87,95,103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,3808024712047,0,21010944433080,[(69, 2656593763680),(7, 2616440837292)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,3748361451266,-16137001758558,23070129206470,[(69, 2895246806804),(13, 2616440837292)],[77,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,3084213010346,0,19749387001870,[(77, 3320742204600),(71, 3619058508505),(15, 3270551046615)],[79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,726711933051,0,5604380538100,[(71, 15406563894980),(23, 3270551046615)],[87,95,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2900231350,0,1261510327894,[(87, 4342870210206),(79, 18487876673976),(31, 3924661255938)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,5046333189141,0,32966831246692,[(71, -6191542385470),(39, 3270551046615)],[103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,4322521487440,0,31498859120524,[(103, 4342870210206),(79, -7429850862564),(47, 3924661255938)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,1965020410145,0,14478954572716,[(103, 18487876673976),(87, -7429850862564),(55, 3924661255938)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1241208708444,0,9929669667552,[(119, 5066681911907),(111, 21569189452972),(95, -8668159339658),(63, 4578771465261)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨26,4459234690020,0,28787440260467,[(39, 6206043542220)],[167,175,183,191,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,3735422988319,0,26802071127556,[(167, 4342870210206),(47, 7447252250664)],[175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1377921911024,0,10299563586491,[(167, 18487876673976),(55, 7447252250664)],[183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,654110209323,0,5232881674584,[(183, 5066681911907),(175, 21569189452972),(63, 8688460959108)],[191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨30,3805124480697,0,27359683066580,[(167, 3924661255938),(103, 7447252250664)],[231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,3081312778996,0,24650502231968,[(231, 5066681911907),(175, 4578771465261),(111, 8688460959108)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨32,723811701701,0,5790493613608,[(231, 21569189452972),(183, 4578771465261),(119, 8688460959108)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨33,0,0,0,[(247, 5790493613608),(239, 24650502231968),(191, 5232881674584),(127, 9929669667552)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,167,175,183,191,231,239,247]⟩
def initial : Sparse.Cells := [(33, 261, 468733106714514),(32, 39, -167116915874981),(31, 57, -1042607382446062),(30, 10, -220045465898266),(29, 51, -248284770517465),(28, 9, -91267362793170),(27, 14, -324175467401328),(26, 3, -77886254889124),(25, 114, -1103025010104578),(24, 20, -286474144082774),(23, 33, -899875280429756),(22, 7, -206063960531604),(21, 33, -148261181870096),(20, 7, -67836080336724),(19, 15, -314697324346326),(18, 3, -113048091202858),(17, 4, -94605058613785),(16, 1, -39603292857243),(15, 28, -423687636726762),(14, 6, -113528251429958),(13, 11, -341237597900126),(12, 3, -96504385515784),(11, 11, -116617292583446),(10, 3, -44668930442704),(9, 8, -206058048826097),(8, 2, -81572926827003),(7, 3, -44319605148550),(6, 1, -35996523351642),(5, 3, -81644683790656),(4, 1, -41565623485212),(3, 2, -35811625124374),(2, 1, -18764914720148),(1, 1, -37444146755044),(0, 1, -37238140264940)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,66,[]⟩]
def batchB001 : List Choice := [⟨3,33,[]⟩,⟨5,58,[]⟩]
def batchB003 : List Choice := [⟨7,16,[]⟩,⟨9,73,[]⟩]
def batchB005 : List Choice := [⟨11,12,[]⟩,⟨13,14,[]⟩,⟨15,6,[]⟩,⟨23,16,[]⟩,⟨31,5,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,8,[]⟩,⟨71,6,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨87,4,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def batchB024 : List Choice := [⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB024)))⟩
end NOTTKernel.R05632

namespace NOTTKernel.R05632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05632

namespace NOTTKernel.R05632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05632

namespace NOTTKernel.R05632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05632

namespace NOTTKernel.R05632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05632

namespace NOTTKernel.R05632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05632

namespace NOTTKernel.R05632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05632

namespace NOTTKernel.R05632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05632

namespace NOTTKernel.R05632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB024 : batchB024.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05632

namespace NOTTKernel.R05632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB005 passB024)))
end NOTTKernel.R05632

namespace NOTTKernel.R05632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,5,39],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05632
