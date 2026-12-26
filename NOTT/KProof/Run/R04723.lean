import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,13,383],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055330831290,[],[[206102727110600000,4,6,7],[39694863644470000,7,7,8],[20665603542350000000,1,9],[1908459093341000000000,5,8,9],[55330831290000000,1,0],[55330831290000000,1,1],[55330831290000000,1,2],[55330831290000000,1,3],[55330831290000000,1,4],[55330831290000000,1,5],[55330831290000000,1,6],[55330831290000000,1,7],[55330831290000000,1,8]]⟩
def wire : List Int := ((([10,2,-21668871424421,39,0,0,0,2116358102393,0,0,1,1,0,2110825019264,0,1,0,5533083129,2,1,1,2110825019264,0,1,0,5533083129,3,2,1,2105291936135,0,2,2,11066166258,1,11066166258,5,2,1,2105291936135,0,1,1,11066166258,7,3,1,2099758853006] ++ [0,2,5,16599249387,3,16599249387,9,2,1,2105291936135,0,1,1,11066166258,11,3,1,2099758853006,0,2,9,16599249387,3,16599249387,13,3,1,4994833782231,0,2,9,-8668625538288,5,-8668625538288,15,4,1,4989300699102,0,3,13,22132332516,11,-11558167384384,7,-11558167384384,23,4]) ++ ([1,2244268555214,0,1,7,-578038808832,31,5,1,5283853186647,0,2,23,-15197923157165,15,-1472762437725,35,3,1,2099758853006,0,1,3,16599249387,39,4,1,2094225769877,0,2,35,22132332516,7,22132332516,43,4,1,2094225769877,0,2,35,22132332516,11,22132332516,47,5,1,4983767615973] ++ [0,3,43,-14447709230480,39,-14447709230480,15,27665415645,55,5,1,2238735472085,0,2,39,-722548511040,23,27665415645,63,6,1,5278320103518,0,3,55,-18237507788598,47,-1767314925270,31,33198498774,87,5,1,27665415643,0,1,23,11083015697855,95,6,1,3067250047076,0,2,87,-18237507788598,31,13299618837426])) ++ (([119,6,1,22132332514,0,2,87,33198498774,55,13299618837426,127,7,1,3061716963947,0,3,119,-21277092420031,95,38731581903,63,15516221976997,159,6,1,2233202388958,0,1,31,18303904786134,191,7,1,2227669305829,0,2,159,38731581903,63,21354555583823,223,7,1,16599249387,0,2,159,15516221976997] ++ [95,21354555583823,255,8,1,11066166258,0,3,223,44264665032,191,17732825116568,127,24405206381512,269,4,1,5141868876867,0,1,13,-588140378544,271,5,1,5136335793738,0,2,269,27665415645,15,-735175473180,287,6,1,5430888281283,0,2,271,-1767314925270,31,-882210567816,303,6,1,5130802710609,0,2]) ++ ([271,33198498774,47,-882210567816,319,7,1,5425355198154,0,3,303,-2061867412815,287,38731581903,63,-1029245662452,351,7,1,3214285141712,0,2,287,15516221976997,95,-1029245662452,383,8,1,3208752058583,0,3,351,44264665032,319,17732825116568,127,-1176280757088,415,7,1,2380237483594,0,2,287,21354555583823,159,-1029245662452] ++ ([447,8,1,2374704400465,0,3,415,44264665032,319,24405206381512,191,-1176280757088,479,8,1,163634344023,0,3,415,17732825116568,351,24405206381512,223,-1176280757088,511,9,1,158101260894,0,4,479,49797748161,447,19949428256139,383,27455857179201,255,-1323315851724,895,9,1,3050650797689,0,1,383,1422911348046,1023,10] ++ [1,0,0,2,895,30506507976890,511,1581012608940]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,895,1023],39,1023,-21668871424421,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2116358102393,0,13957184605268,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,895,1023]⟩] [⟨1,2110825019264,0,13951651522139,[(0, 5533083129)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend [⟨2,2110825019264,0,13951651522139,[(0, 5533083129)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩] [⟨3,2105291936135,0,13940585355881,[(2, 11066166258),(1, 11066166258)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2105291936135,0,13940585355881,[(1, 11066166258)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2099758853006,0,13923986106494,[(5, 16599249387),(3, 16599249387)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2105291936135,0,21107757612657,[(1, 11066166258)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2099758853006,0,21091158363270,[(9, 16599249387),(3, 16599249387)],[11,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4994833782231,0,32671458080170,[(9, -8668625538288),(5, -8668625538288)],[13,15,31,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,4989300699102,0,32649325747654,[(13, 22132332516),(11, -11558167384384),(7, -11558167384384)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,895,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2244268555214,0,14502024915326,[(7, -578038808832)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5283853186647,0,34122088185379,[(23, -15197923157165),(15, -1472762437725)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2099758853006,0,15985013377599,[(3, 16599249387)],[35,39,43,47,55,63,119,127,191,255,303,319,383,447,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2094225769877,0,15962881045083,[(35, 22132332516),(7, 22132332516)],[39,47,55,63,119,127,191,255,303,319,383,447,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,2094225769877,0,23130053301857,[(35, 22132332516),(11, 22132332516)],[43,47,63,127,191,255,303,319,383,447,511,895,1023]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4983767615973,0,37577762532337,[(43, -14447709230480),(39, -14447709230480),(15, 27665415645)],[47,63,127,191,255,303,319,383,447,511,895,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,2238735472085,0,16685429556123,[(39, -722548511040),(23, 27665415645)],[55,63,119,127,191,255,319,383,447,511,895,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,5278320103518,0,39345077457607,[(55, -18237507788598),(47, -1767314925270),(31, 33198498774)],[63,127,191,255,319,383,447,511,895,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,27665415643,0,3419009217471,[(23, 11083015697855)],[87,95,119,127,223,255,351,383,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,3067250047076,0,21656517006071,[(87, -18237507788598),(31, 13299618837426)],[95,127,223,255,351,383,479,511,895,1023]⟩] (List.replicate 23 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,22132332514,0,3385810718697,[(87, 33198498774),(55, 13299618837426)],[119,127,255,383,511,895,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,3061716963947,0,24662903138728,[(119, -21277092420031),(95, 38731581903),(63, 15516221976997)],[127,255,383,511,895,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,2233202388958,0,15818183399245,[(31, 18303904786134)],[159,191,223,255,415,447,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,2227669305829,0,17990521873784,[(159, 38731581903),(63, 21354555583823)],[191,255,447,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,16599249387,0,301961422248,[(159, 15516221976997),(95, 21354555583823)],[223,255,479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,11066166258,0,257696757216,[(223, 44264665032),(191, 17732825116568),(127, 24405206381512)],[255,511,1023]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨26,5141868876867,0,38978541547867,[(13, -588140378544)],[269,271,287,303,319,351,383,415,447,479,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,5136335793738,0,38950876132222,[(269, 27665415645),(15, -735175473180)],[271,287,303,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨28,5430888281283,0,40718191057492,[(271, -1767314925270),(31, -882210567816)],[287,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨29,5130802710609,0,43873779833776,[(271, 33198498774),(47, -882210567816)],[303,319,383,447,511,895,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨30,5425355198154,0,45935647246591,[(303, -2061867412815),(287, 38731581903),(63, -1029245662452)],[319,383,447,511,895,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨31,3214285141712,0,26036016738613,[(287, 15516221976997),(95, -1029245662452)],[351,383,479,511,895,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨32,3208752058583,0,29036869788141,[(351, 44264665032),(319, 17732825116568),(127, -1176280757088)],[383,511,895,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,2380237483594,0,19363635473669,[(287, 21354555583823),(159, -1029245662452)],[415,447,479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,2374704400465,0,21530440865079,[(415, 44264665032),(319, 24405206381512),(191, -1176280757088)],[447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨35,163634344023,0,1630810357101,[(415, 17732825116568),(351, 24405206381512),(223, -1176280757088)],[479,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨36,158101260894,0,1581012608940,[(479, 49797748161),(447, 19949428256139),(383, 27455857179201),(255, -1323315851724)],[511,1023]⟩] (List.replicate 383 (default : Site))) (HAppend.hAppend [⟨37,3050650797689,0,30506507976890,[(383, 1422911348046)],[895,1023]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨38,0,0,0,[(895, 30506507976890),(511, 1581012608940)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,895]⟩
def initial : Sparse.Cells := [(38, 759, 5001514466976990),(37, 183, -3644499363605049),(36, 576, 2152659608061729),(35, 92, 117261476751401),(34, 166, -2347651666635844),(33, 32, -483870423234631),(32, 183, -3904892140297467),(31, 35, -752714922876787),(30, 86, -3156179508717608),(29, 28, -963104274525376),(28, 21, -738559764056886),(27, 10, -327404721759680),(26, 2, -61818076183732),(25, 135, 125981231082710),(24, 25, -38378785293077),(23, 48, -751404476434437),(22, 11, -182434624151056),(21, 62, -1449640525064584),(20, 11, -105134126391499),(19, 14, -325586381062510),(18, 3, -33392088109872),(17, 37, -1359514456285765),(16, 8, -178238584477357),(15, 18, -620151747532748),(14, 5, -108067702965655),(13, 5, -108067702965655),(12, 2, -43271345851294),(11, 11, -383777576798530),(10, 3, -66641135203437),(9, 8, -259760572621798),(8, 2, -60641795426644),(7, 3, -64907018776941),(6, 1, -21652272175034),(5, 3, -64907018776941),(4, 1, -21652272175034),(3, 2, -43304544350068),(2, 1, -21663338341292),(1, 1, -21663338341292),(0, 1, -21668871424421)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,55,[]⟩]
def batchB001 : List Choice := [⟨3,43,[]⟩,⟨5,37,[]⟩]
def batchB003 : List Choice := [⟨7,27,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,14,[]⟩,⟨31,0,[]⟩,⟨35,13,[]⟩,⟨39,8,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩,⟨87,8,[]⟩,⟨95,4,[]⟩,⟨119,1,[]⟩,⟨127,0,[]⟩]
def batchB020 : List Choice := [⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,4,[]⟩,⟨255,0,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨895,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB020))⟩
end NOTTKernel.R04723

namespace NOTTKernel.R04723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04723

namespace NOTTKernel.R04723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04723

namespace NOTTKernel.R04723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04723

namespace NOTTKernel.R04723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04723

namespace NOTTKernel.R04723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04723

namespace NOTTKernel.R04723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04723

namespace NOTTKernel.R04723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04723

namespace NOTTKernel.R04723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB020))
end NOTTKernel.R04723

namespace NOTTKernel.R04723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,13,383],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04723
