import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01181
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,15],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009096849261,[],[[190480926480200000,0,7,8],[43287731646700000,4,5,6],[24642211010570000,7,6,7],[251924296213300000,4,7,8],[133942467777050000000,26,8,20,177],[10107610290000000,1,0],[10107610290000000,1,1],[10107610290000000,1,2],[10107610290000000,1,3],[10107610290000000,1,4],[10107610290000000,1,5],[10107610290000000,1,6],[10107610290000000,1,7],[10107610290000000,1,8]]⟩
def wire : List Int := ((([9,4,-22432272783347,34,0,0,0,2687946204799,0,0,1,1,1,2686935443770,0,1,0,1010761029,2,1,1,2686935443770,0,1,0,1010761029,3,2,1,2685924682741,0,2,2,2021522058,1,2021522058,5,2,1,2685924682741,0,1,1,2021522058,7,3,1,2716427390351] ++ [0,2,5,-91508122830,3,-91508122830,9,2,1,2685924682741,0,1,1,2021522058,11,3,1,2684913921712,0,2,9,3032283087,3,3032283087,13,3,1,2684913921712,0,2,9,3032283087,5,3032283087,15,4,1,2898817516966,0,3,13,-855614381016,11,-855614381016,7,-729560506460,23,4]) ++ ([1,3511299671633,0,1,7,-3179489125128,31,5,1,3725203266887,0,2,23,-1069517976270,15,-4131928749605,39,4,1,2251025844217,0,1,7,1861606184536,47,5,1,2433415970832,0,2,39,-911950633075,15,2327007730670,55,5,1,3045898125499,0,2,39,-3974361406410,23,2327007730670,63,6,1,3259801720753] ++ [0,3,55,-1283421571524,47,-4958314499526,31,2792409276804,95,6,1,1048853097962,0,1,31,16058101013550,127,7,1,583451551828,0,2,95,3257810822938,63,18734451182475,151,5,1,3271866161885,0,1,23,1197167548740,159,6,1,3485769757139,0,2,151,-1283421571524,31,1436601058488,183,6,1,2806464615751])) ++ (([0,2,151,2792409276804,55,1436601058488,191,7,1,3020368211005,0,3,183,-1497325166778,159,3257810822938,63,1676034568236,223,7,1,809419588214,0,2,159,18734451182475,95,1676034568236,255,8,1,344018042080,0,3,223,3723212369072,191,21410801351400,127,1915468077984,271,5,1,2554799474886,0,1,15,3624899475202] ++ [287,6,1,3381185224807,0,2,271,-4958314499526,31,3968917517282,303,6,1,2089397928752,0,2,271,2792409276804,47,3968917517282,319,7,1,2915783678673,0,3,303,-5784700249447,287,3257810822938,63,4312935559362,351,7,1,704835055882,0,2,287,18734451182475,95,4312935559362,383,8,1,239433509748,0,3]) ++ ([351,3723212369072,319,21410801351400,127,4656953601442,415,7,1,3141751715059,0,2,287,1676034568236,159,2408126294560,447,8,1,2676350168925,0,3,415,3723212369072,319,1915468077984,191,2752144336640,479,8,1,465401546134,0,3,415,21410801351400,351,1915468077984,223,2752144336640,511,9,1,0,0,4,479,4188613915206] ++ [447,24087151520325,383,2154901587732,255,3096162378720])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511],34,511,-22432272783347,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2687946204799,0,19346063728745,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] [⟨1,2686935443770,0,19345052967716,[(0, 1010761029)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,2686935443770,0,19345052967716,[(0, 1010761029)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] [⟨3,2685924682741,0,19343031445658,[(2, 2021522058),(1, 2021522058)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2685924682741,0,19343031445658,[(1, 2021522058)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2716427390351,0,19466053037127,[(5, -91508122830),(3, -91508122830)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2685924682741,0,19343031445658,[(1, 2021522058)],[9,11,13,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2684913921712,0,19339999162571,[(9, 3032283087),(3, 3032283087)],[11,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2684913921712,0,19339999162571,[(9, 3032283087),(5, 3032283087)],[13,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2898817516966,0,20195613543587,[(13, -855614381016),(11, -855614381016),(7, -729560506460)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3511299671633,0,23258024316922,[(7, -3179489125128)],[23,31,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3725203266887,0,24327542293192,[(23, -1069517976270),(15, -4131928749605)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2251025844217,0,17875816506578,[(7, 1861606184536)],[39,47,55,63,127,183,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2433415970832,0,18787767139653,[(39, -911950633075),(15, 2327007730670)],[47,63,127,191,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3045898125499,0,22462660067655,[(39, -3974361406410),(23, 2327007730670)],[55,63,127,183,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3259801720753,0,23746081639179,[(55, -1283421571524),(47, -4958314499526),(31, 2792409276804)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,1048853097962,0,8269441279642,[(31, 16058101013550)],[95,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,583451551828,0,5011630456704,[(95, 3257810822938),(63, 18734451182475)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,3271866161885,0,24270404358743,[(23, 1197167548740)],[151,159,183,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,3485769757139,0,25553825930267,[(151, -1283421571524),(31, 1436601058488)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,2806464615751,0,23009638563342,[(151, 2792409276804),(55, 1436601058488)],[183,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3020368211005,0,24506963730120,[(183, -1497325166778),(159, 3257810822938),(63, 1676034568236)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,809419588214,0,6819374747792,[(159, 18734451182475),(95, 1676034568236)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,344018042080,0,3096162378720,[(223, 3723212369072),(191, 21410801351400),(127, 1915468077984)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,2554799474886,0,19654250639753,[(15, 3624899475202)],[271,287,303,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,3381185224807,0,24612565139279,[(271, -4958314499526),(31, 3968917517282)],[287,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,2089397928752,0,17781002689685,[(271, 2792409276804),(47, 3968917517282)],[303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,2915783678673,0,23565702939132,[(303, -5784700249447),(287, 3257810822938),(63, 4312935559362)],[319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,704835055882,0,5878113956804,[(287, 18734451182475),(95, 4312935559362)],[351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,239433509748,0,2154901587732,[(351, 3723212369072),(319, 21410801351400),(127, 4656953601442)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,3141751715059,0,25599415266606,[(287, 1676034568236),(159, 2408126294560)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,2676350168925,0,24087151520325,[(415, 3723212369072),(319, 1915468077984),(191, 2752144336640)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,465401546134,0,4188613915206,[(415, 21410801351400),(351, 1915468077984),(223, 2752144336640)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,0,0,0,[(479, 4188613915206),(447, 24087151520325),(383, 2154901587732),(255, 3096162378720)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(33, 488, 829212708458876),(32, 88, -290824385411443),(31, 150, -2959141517361038),(30, 33, -748217181733197),(29, 135, -146256203562631),(28, 30, -172182768214826),(27, 66, -1410691128063729),(26, 19, -323420735422567),(25, 19, -452694005433984),(24, 8, -157160844577979),(23, 115, -403206325689510),(22, 25, -203248530815140),(21, 51, -1189879470059072),(20, 9, -200532578004630),(19, 14, -361081601219537),(18, 3, -73509210598434),(17, 39, -269812758004874),(16, 11, -122885626400849),(15, 28, -707327683765643),(14, 6, -144020201587536),(13, 11, -232257257749122),(12, 3, -61977427315662),(11, 11, -299524737549899),(10, 3, -77100713244654),(9, 8, -186160040379595),(8, 2, -44852416434346),(7, 3, -67278624651519),(6, 1, -22429240500260),(5, 3, -67562245869270),(4, 1, -22429240500260),(3, 2, -44858481000520),(2, 1, -22431262022318),(1, 1, -22431262022318),(0, 1, -22432272783347)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,12,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨39,2,[]⟩,⟨47,3,[]⟩,⟨55,0,[]⟩,⟨63,2,[]⟩,⟨95,5,[4]⟩]
def batchB016 : List Choice := [⟨127,3,[2]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,2,[]⟩,⟨255,1,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB016)⟩
end NOTTKernel.R01181

namespace NOTTKernel.R01181
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01181

namespace NOTTKernel.R01181
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01181

namespace NOTTKernel.R01181
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01181

namespace NOTTKernel.R01181
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01181

namespace NOTTKernel.R01181
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01181

namespace NOTTKernel.R01181
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB016)
end NOTTKernel.R01181

namespace NOTTKernel.R01181
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,15],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01181
