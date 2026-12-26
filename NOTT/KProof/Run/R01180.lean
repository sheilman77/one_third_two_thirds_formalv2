import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,13],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009582191937,[],[[256937889100600000,0,7,8],[212512044155900000,4,1,2],[16354036061290000,7,6,7],[154497661974700000,4,7,8],[29679605792500000,26,5,10000,65947],[91416219181700000000,26,8,20,177],[10646879930000000,1,0],[10646879930000000,1,1],[10646879930000000,1,2],[10646879930000000,1,3],[10646879930000000,1,4],[10646879930000000,1,5],[10646879930000000,1,6],[10646879930000000,1,7],[10646879930000000,1,8]]⟩
def wire : List Int := ((([9,4,-17084160786493,35,0,0,0,2289411401638,0,0,1,1,1,2443055481791,0,1,0,-153644080153,2,1,1,8517503941,0,1,0,2280893897697,3,2,1,162161584094,0,2,2,-307288160306,1,4561787795394,5,2,1,4412402467212,0,1,1,-3938693970842,7,3,1,2131508569515] ++ [0,2,5,6842681693091,3,-5908040956263,9,2,1,2441990793798,0,1,1,2129375986,11,3,1,161096896101,0,2,9,6842681693091,3,3194063979,13,3,1,4523812077137,0,2,9,-6245463850017,5,-334228829775,15,4,1,2242918179440,0,3,13,9123575590788,11,-8327285133356,7,-445638439700,23,4]) ++ ([1,2649397745743,0,1,7,-2071556704912,31,5,1,2760807355668,0,2,23,-557048049625,15,-2589445881140,39,4,1,1833647823597,0,1,7,1191442983672,47,5,1,1945057433522,0,2,39,-557048049625,15,1489303729590,55,5,1,2351536999825,0,2,39,-2589445881140,23,1489303729590,63,6,1,2462946609750] ++ [0,3,55,-668457659550,47,-3107335057368,31,1787164475508,95,6,1,717859495243,0,1,31,12257687162550,127,7,1,419998749325,0,2,95,2085025221426,63,14300635022975,151,5,1,2626285746215,0,1,23,115559997640,159,6,1,2737695356140,0,2,151,-668457659550,31,138671997168,183,6,1,2328425000297])) ++ (([0,2,151,1787164475508,55,138671997168,191,7,1,2439834610222,0,3,183,-779867269475,159,2085025221426,63,161783996696,223,7,1,694747495715,0,2,159,14300635022975,95,161783996696,255,8,1,396886749797,0,3,223,2382885967344,191,16343582883400,127,184895996224,269,4,1,4126925327340,0,1,13,4156925890194] ++ [271,5,1,1846031429643,0,2,269,11404469488485,15,4553812639991,287,6,1,2363920605871,0,2,271,-3107335057368,31,4950699389788,303,6,1,1548170683725,0,2,271,1787164475508,47,4950699389788,319,7,1,2066059859953,0,3,303,-3625224233596,287,2085025221426,63,5347586139585,351,7,1,320972745446,0,2]) ++ ([287,14300635022975,95,5347586139585,383,8,1,23111999528,0,3,351,2382885967344,319,16343582883400,127,5744472889382,415,7,1,2340808606343,0,2,287,161783996696,159,2778207248579,447,8,1,2042947860425,0,3,415,2382885967344,319,184895996224,191,3175093998376,479,8,1,297860745918,0,3,415,16343582883400,351,184895996224] ++ [223,3175093998376,511,9,1,0,0,4,479,2680746713262,447,18386530743825,383,208007995752,255,3571980748173])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,269,271,287,303,319,351,383,415,447,479,511],35,511,-17084160786493,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2289411401638,0,9159657915247,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,269,271,287,303,319,351,383,415,447,479,511]⟩] [⟨1,2443055481791,0,11747839973250,[(0, -153644080153)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,269,271,287,303,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,8517503941,0,6878764017550,[(0, 2280893897697)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] [⟨3,162161584094,0,7186052177856,[(2, -307288160306),(1, 4561787795394)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4412402467212,0,21907186500624,[(1, -3938693970842)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,269,271,287,303,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2131508569515,0,15064504807533,[(5, 6842681693091),(3, -5908040956263)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2441990793798,0,14025539806968,[(1, 2129375986)],[9,11,13,15,31,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,161096896101,0,7182858113877,[(9, 6842681693091),(3, 3194063979)],[11,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4523812077137,0,24633718838021,[(9, -6245463850017),(5, -334228829775)],[13,15,31,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2242918179440,0,15510143247233,[(13, 9123575590788),(11, -8327285133356),(7, -445638439700)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2649397745743,0,17542541078748,[(7, -2071556704912)],[23,31,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,2760807355668,0,18099589128373,[(23, -557048049625),(15, -2589445881140)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1833647823597,0,14393128660379,[(7, 1191442983672)],[39,47,55,63,127,183,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1945057433522,0,14950176710004,[(39, -557048049625),(15, 1489303729590)],[47,63,127,191,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2351536999825,0,17389054107822,[(39, -2589445881140),(23, 1489303729590)],[55,63,127,183,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2462946609750,0,18057511767372,[(55, -668457659550),(47, -3107335057368),(31, 1787164475508)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,717859495243,0,5841901965823,[(31, 12257687162550)],[95,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,419998749325,0,3756876744397,[(95, 2085025221426),(63, 14300635022975)],[127,255,383,511]⟩] (List.replicate 23 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,2626285746215,0,19488018075063,[(23, 115559997640)],[151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,2737695356140,0,20156475734613,[(151, -668457659550),(31, 138671997168)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,2328425000297,0,19135696362098,[(151, 1787164475508),(55, 138671997168)],[183,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,2439834610222,0,19915563631573,[(183, -779867269475),(159, 2085025221426),(63, 161783996696)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,694747495715,0,5855840711638,[(159, 14300635022975),(95, 161783996696)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,396886749797,0,3571980748173,[(223, 2382885967344),(191, 16343582883400),(127, 184895996224)],[255,511]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,4126925327340,0,25188663417188,[(13, 4156925890194)],[269,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨25,1846031429643,0,13784193928703,[(269, 11404469488485),(15, 4553812639991)],[271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,2363920605871,0,16891528986071,[(271, -3107335057368),(31, 4950699389788)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨27,1548170683725,0,12926366645556,[(271, 1787164475508),(47, 4950699389788)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,2066059859953,0,16551590879152,[(303, -3625224233596),(287, 2085025221426),(63, 5347586139585)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨29,320972745446,0,2590893963096,[(287, 14300635022975),(95, 5347586139585)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,23111999528,0,208007995752,[(351, 2382885967344),(319, 16343582883400),(127, 5744472889382)],[383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨31,2340808606343,0,19024329596662,[(287, 161783996696),(159, 2778207248579)],[415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,2042947860425,0,18386530743825,[(415, 2382885967344),(319, 184895996224),(191, 3175093998376)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,297860745918,0,2680746713262,[(415, 16343582883400),(351, 184895996224),(223, 3175093998376)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,0,0,0,[(479, 2680746713262),(447, 18386530743825),(383, 208007995752),(255, 3571980748173)],[511]⟩])))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,269,271,287,303,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(34, 504, 832036485901227),(33, 92, -154883345445756),(32, 156, -2278909587615860),(31, 35, -572641420833177),(30, 141, 178313109513522),(29, 32, -60678002129044),(28, 70, -990473800315938),(27, 21, -235574364651870),(26, 21, -326938355932222),(25, 10, -122611710643428),(24, 2, -36678015227552),(23, 115, -467518097648410),(22, 25, -178883345241103),(21, 51, -974067888976641),(20, 9, -167424645862485),(19, 14, -287995430311677),(18, 3, -59804461299093),(17, 39, -214872683520402),(16, 11, -92876429214732),(15, 28, -545349312384656),(14, 6, -113813709972924),(13, 11, -185291992051190),(12, 3, -50362142226261),(11, 11, -227710988002782),(10, 3, -60151141292013),(9, 8, -145173135512774),(8, 2, -44991867007940),(7, 3, -38173177789965),(6, 1, -17235675490660),(5, 3, -53936471177277),(4, 1, -21176498837488),(3, 2, -27786572120354),(2, 1, -14803266888796),(1, 1, -17237804866646),(0, 1, -17084160786493)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,18,[]⟩,⟨2,38,[]⟩,⟨3,19,[]⟩,⟨5,0,[]⟩,⟨7,6,[]⟩,⟨9,6,[]⟩]
def batchB006 : List Choice := [⟨11,7,[]⟩,⟨13,4,[]⟩,⟨15,6,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨39,5,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,5,[4]⟩,⟨127,3,[2]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,2,[]⟩,⟨255,1,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R01180

namespace NOTTKernel.R01180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01180

namespace NOTTKernel.R01180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01180

namespace NOTTKernel.R01180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01180

namespace NOTTKernel.R01180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01180

namespace NOTTKernel.R01180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01180

namespace NOTTKernel.R01180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R01180

namespace NOTTKernel.R01180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,13],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01180
