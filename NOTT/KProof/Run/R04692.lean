import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,11,511],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047675447740,[],[[100682444839000000,4,6,7],[44965877758050000,7,7,8],[27593217321100000000,1,9],[1742033588469000000000,5,8,9],[47675447740000000,1,0],[47675447740000000,1,1],[47675447740000000,1,2],[47675447740000000,1,3],[47675447740000000,1,4],[47675447740000000,1,5],[47675447740000000,1,6],[47675447740000000,1,7],[47675447740000000,1,8]]⟩
def wire : List Int := ((([10,2,-29729196904193,39,0,0,0,2802229635074,0,0,1,1,0,2797462090300,0,1,0,4767544774,2,1,1,2797462090300,0,1,0,4767544774,3,2,1,2792694545526,0,2,2,9535089548,1,9535089548,5,2,1,2792694545526,0,1,1,9535089548,7,3,1,2787927000752] ++ [0,2,5,14302634322,3,14302634322,9,2,1,2792694545526,0,1,1,9535089548,11,3,1,5647587480898,0,2,9,-8564678806116,3,-8564678806116,13,3,1,2787927000752,0,2,9,14302634322,5,14302634322,15,4,1,5642819936124,0,3,13,-11419571741488,11,19070179096,7,-11419571741488,23,4]) ++ ([1,2856456275821,0,1,7,-274117100276,31,5,1,5784646031036,0,2,23,-14640948776075,15,-709130474560,35,3,1,2787927000752,0,1,3,14302634322,39,4,1,2783159455978,0,2,35,19070179096,7,19070179096,43,4,1,5642819936124,0,2,35,-11419571741488,11,19070179096,47,5,1,5638052391350] ++ [0,3,43,23837723870,39,-14274464676860,15,23837723870,55,5,1,2851688731047,0,2,39,-342646375345,23,23837723870,63,6,1,5779878486262,0,3,55,-17569138531290,47,-850956569472,31,28605268644,87,5,1,1771567462815,0,1,23,5424444065030,95,6,1,4699757218030,0,2,87,-17569138531290,31,6509332878036])) ++ (([119,6,1,1766799918041,0,2,87,28605268644,55,6509332878036,127,7,1,4694989673256,0,3,119,-20497328286505,95,33372813418,63,7594221691042,159,6,1,1099191447328,0,1,31,28112727502248,191,7,1,1094423902554,0,2,159,33372813418,63,32798182085956,223,7,1,14302634322,0,2,159,7594221691042] ++ [95,32798182085956,255,8,1,9535089548,0,3,223,38140358192,191,8679110504048,127,37483636669664,267,4,1,6655340534991,0,1,11,-4031012216372,271,5,1,6650572990217,0,2,267,23837723870,15,-5038765270465,287,6,1,6792399085129,0,2,271,-850956569472,31,-6046518324558,299,5,1,6650572990217,0,2]) ++ ([267,23837723870,43,-5038765270465,303,6,1,6645805445443,0,3,299,28605268644,271,28605268644,47,-6046518324558,319,7,1,6787631540355,0,3,303,-992782664384,287,33372813418,63,-7054271378651,351,7,1,5707510272123,0,2,287,7594221691042,95,-7054271378651,383,8,1,5702742727349,0,3,351,38140358192,319,8679110504048] ++ ([127,-8062024432744,415,7,1,2106944501421,0,2,287,32798182085956,159,-7054271378651,447,8,1,2102176956647,0,3,415,38140358192,319,37483636669664,191,-8062024432744,479,8,1,1022055688415,0,3,415,8679110504048,351,37483636669664,223,-8062024432744,511,9,1,1017288143641,0,4,479,42907902966,447,9763999317054,383,42169091253372] ++ [255,-9069777486837,1023,10,1,0,0,1,511,10172881436410]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,1023],39,1023,-29729196904193,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2802229635074,0,21549220095829,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,1023]⟩] [⟨1,2797462090300,0,21544452551055,[(0, 4767544774)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend [⟨2,2797462090300,0,21544452551055,[(0, 4767544774)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,1023]⟩] [⟨3,2792694545526,0,21534917461507,[(2, 9535089548),(1, 9535089548)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2792694545526,0,21534917461507,[(1, 9535089548)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2787927000752,0,21520614827185,[(5, 14302634322),(3, 14302634322)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2792694545526,0,24733793919329,[(1, 9535089548)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,5647587480898,0,36158133205591,[(9, -8564678806116),(3, -8564678806116)],[11,15,31,43,47,63,95,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2787927000752,0,24719491285007,[(9, 14302634322),(5, 14302634322)],[13,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,5642819936124,0,36139063026495,[(13, -11419571741488),(11, 19070179096),(7, -11419571741488)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2856456275821,0,21794731927461,[(7, -274117100276)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5784646031036,0,36848193501055,[(23, -14640948776075),(15, -709130474560)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2787927000752,0,24275169014519,[(3, 14302634322)],[35,39,43,47,55,63,119,127,191,255,299,303,319,383,447,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2783159455978,0,24256098835423,[(35, 19070179096),(7, 19070179096)],[39,47,55,63,119,127,191,255,303,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,5642819936124,0,41753277693975,[(35, -11419571741488),(11, 19070179096)],[43,47,63,127,191,255,299,303,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5638052391350,0,41729439970105,[(43, 23837723870),(39, -14274464676860),(15, 23837723870)],[47,63,127,191,255,303,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,2851688731047,0,24598745210768,[(39, -342646375345),(23, 23837723870)],[55,63,119,127,191,255,319,383,447,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,5779878486262,0,42580396539577,[(55, -17569138531290),(47, -850956569472),(31, 28605268644)],[63,127,191,255,319,383,447,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,1771567462815,0,16370287862431,[(23, 5424444065030)],[87,95,119,127,223,255,351,383,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,4699757218030,0,33939426393721,[(87, -17569138531290),(31, 6509332878036)],[95,127,223,255,351,383,479,511,1023]⟩] (List.replicate 23 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1766799918041,0,18089412332732,[(87, 28605268644),(55, 6509332878036)],[119,127,255,383,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,4694989673256,0,38586740619237,[(119, -20497328286505),(95, 33372813418),(63, 7594221691042)],[127,255,383,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,1099191447328,0,8735465998807,[(31, 28112727502248)],[159,191,223,255,415,447,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,1094423902554,0,9782214453621,[(159, 33372813418),(63, 32798182085956)],[191,255,447,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,14302634322,0,1141244307765,[(159, 7594221691042),(95, 32798182085956)],[223,255,479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,9535089548,0,1103103949573,[(223, 38140358192),(191, 8679110504048),(127, 37483636669664)],[255,511,1023]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨26,6655340534991,0,50865963083778,[(11, -4031012216372)],[267,271,287,299,303,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,6650572990217,0,50842125359908,[(267, 23837723870),(15, -5038765270465)],[271,287,303,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨28,6792399085129,0,51693081929380,[(271, -850956569472),(31, -6046518324558)],[287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 11 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨29,6650572990217,0,56456340027388,[(267, 23837723870),(43, -5038765270465)],[299,303,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨30,6645805445443,0,56427734758744,[(299, 28605268644),(271, 28605268644),(47, -6046518324558)],[303,319,383,447,511,1023]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨31,6787631540355,0,57420517423128,[(303, -992782664384),(287, 33372813418),(63, -7054271378651)],[319,383,447,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨32,5707510272123,0,47699426009040,[(287, 7594221691042),(95, -7054271378651)],[351,383,479,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,5702742727349,0,52341972689782,[(351, 38140358192),(319, 8679110504048),(127, -8062024432744)],[383,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,2106944501421,0,18894899843424,[(287, 32798182085956),(159, -7054271378651)],[415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨35,2102176956647,0,19936880753464,[(415, 38140358192),(319, 37483636669664),(191, -8062024432744)],[447,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨36,1022055688415,0,10215789339376,[(415, 8679110504048),(351, 37483636669664),(223, -8062024432744)],[479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨37,1017288143641,0,10172881436410,[(479, 42907902966),(447, 9763999317054),(383, 42169091253372),(255, -9069777486837)],[511,1023]⟩] (HAppend.hAppend (List.replicate 511 (default : Site)) [⟨38,0,0,0,[(511, 10172881436410)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511]⟩
def initial : Sparse.Cells := [(38, 600, 3399099987200779),(37, 600, -2704628874645221),(36, 94, -688036928497825),(35, 177, -2440820504461558),(34, 33, -530026574844852),(33, 194, -8041830775813908),(32, 36, -1469672068141500),(31, 96, -4594436343772249),(30, 37, -1681796625962252),(29, 8, -349075904502539),(28, 22, -1023327256187413),(27, 11, -487552690445045),(26, 3, -126931755877077),(25, 135, -222585630300465),(24, 25, -122609241434361),(23, 48, -529068165180825),(22, 11, -150662339383310),(21, 62, -2312444510353551),(20, 11, -261463767377020),(19, 14, -514657889855897),(18, 3, -73650794012385),(17, 37, -1592305663925485),(16, 8, -239973452194855),(15, 18, -736874201276860),(14, 5, -197021835444747),(13, 5, -148407607282265),(12, 2, -59401183271098),(11, 11, -459902341908038),(10, 3, -89924126207475),(9, 8, -320382325575858),(8, 2, -59401183271098),(7, 3, -114838719227961),(6, 1, -29714894269871),(5, 3, -89101774906647),(4, 1, -29714894269871),(3, 2, -59429788539742),(2, 1, -29724429359419),(1, 1, -29724429359419),(0, 1, -29729196904193)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,35,[]⟩,⟨3,27,[]⟩,⟨5,26,[]⟩]
def batchB003 : List Choice := [⟨7,20,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩,⟨23,14,[]⟩,⟨31,10,[]⟩,⟨35,4,[]⟩,⟨39,3,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,0,[]⟩,⟨87,6,[]⟩,⟨95,4,[]⟩]
def batchB018 : List Choice := [⟨119,1,[]⟩,⟨127,0,[]⟩,⟨159,12,[]⟩,⟨191,2,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨299,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB018))⟩
end NOTTKernel.R04692

namespace NOTTKernel.R04692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04692

namespace NOTTKernel.R04692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04692

namespace NOTTKernel.R04692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04692

namespace NOTTKernel.R04692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04692

namespace NOTTKernel.R04692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04692

namespace NOTTKernel.R04692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04692

namespace NOTTKernel.R04692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB018))
end NOTTKernel.R04692

namespace NOTTKernel.R04692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,11,511],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04692
